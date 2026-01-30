#include "flutter_window.h"

#include <optional>

#include <desktop_multi_window/desktop_multi_window_plugin.h>
#include <flutter/method_channel.h>
#include <flutter/plugin_registrar_windows.h>
#include <flutter/standard_method_codec.h>

#include "flutter/generated_plugin_registrant.h"

#include <variant> // Added for std::get_if

void RegisterCustomPlugins(flutter::PluginRegistry *registry) {
  auto registrar_ref = registry->GetRegistrarForPlugin("WindowUtils");

  // Use PluginRegistrarManager to get a correctly typed, managed wrapper for
  // the registrar
  auto *registrar =
      flutter::PluginRegistrarManager::GetInstance()
          ->GetRegistrar<flutter::PluginRegistrarWindows>(registrar_ref);

  auto channel =
      std::make_unique<flutter::MethodChannel<flutter::EncodableValue>>(
          registrar->messenger(), "com.sodevs.ffbeast/window_utils",
          &flutter::StandardMethodCodec::GetInstance());

  channel->SetMethodCallHandler(
      [registrar](
          const flutter::MethodCall<flutter::EncodableValue> &call,
          std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>>
              result) {
        // Safe to access registrar here because PluginRegistrarManager keeps it
        // alive
        HWND view_hwnd = registrar->GetView()->GetNativeWindow();
        HWND hwnd = GetAncestor(view_hwnd, GA_ROOT);

        if (call.method_name() == "setAlwaysOnTop") {
          const auto *alwaysOnTop = std::get_if<bool>(call.arguments());
          if (alwaysOnTop) {
            SetWindowPos(hwnd, *alwaysOnTop ? HWND_TOPMOST : HWND_NOTOPMOST, 0,
                         0, 0, 0, SWP_NOMOVE | SWP_NOSIZE);
            result->Success();
          } else {
            result->Error("INVALID_ARGUMENT", "Argument must be boolean");
          }
        } else if (call.method_name() == "setTitle") {
          const auto *title = std::get_if<std::string>(call.arguments());
          if (title) {
            SetWindowTextA(hwnd, title->c_str());
            result->Success();
          } else {
            result->Error("INVALID_ARGUMENT", "Argument must be string");
          }
        } else if (call.method_name() == "close") {
          PostMessage(hwnd, WM_CLOSE, 0, 0);
          result->Success();
        } else {
          result->NotImplemented();
        }
      });
}

FlutterWindow::FlutterWindow(const flutter::DartProject &project)
    : project_(project) {}

FlutterWindow::~FlutterWindow() {}

bool FlutterWindow::OnCreate() {
  if (!Win32Window::OnCreate()) {
    return false;
  }

  RECT frame = GetClientArea();

  // The size here must match the window dimensions to avoid unnecessary surface
  // creation / destruction in the startup path.
  flutter_controller_ = std::make_unique<flutter::FlutterViewController>(
      frame.right - frame.left, frame.bottom - frame.top, project_);
  // Ensure that basic setup of the controller was successful.
  if (!flutter_controller_->engine() || !flutter_controller_->view()) {
    return false;
  }
  RegisterPlugins(flutter_controller_->engine());
  RegisterCustomPlugins(flutter_controller_->engine());
  DesktopMultiWindowSetWindowCreatedCallback([](void *controller) {
    auto *flutter_controller =
        reinterpret_cast<flutter::FlutterViewController *>(controller);
    RegisterCustomPlugins(flutter_controller->engine());
  });
  SetChildContent(flutter_controller_->view()->GetNativeWindow());

  flutter_controller_->engine()->SetNextFrameCallback([&]() { this->Show(); });

  // Flutter can complete the first frame before the "show window" callback is
  // registered. The following call ensures a frame is pending to ensure the
  // window is shown. It is a no-op if the first frame hasn't completed yet.
  flutter_controller_->ForceRedraw();

  return true;
}

void FlutterWindow::OnDestroy() {
  if (flutter_controller_) {
    flutter_controller_ = nullptr;
  }

  Win32Window::OnDestroy();
}

LRESULT
FlutterWindow::MessageHandler(HWND hwnd, UINT const message,
                              WPARAM const wparam,
                              LPARAM const lparam) noexcept {
  // Give Flutter, including plugins, an opportunity to handle window messages.
  if (flutter_controller_) {
    std::optional<LRESULT> result =
        flutter_controller_->HandleTopLevelWindowProc(hwnd, message, wparam,
                                                      lparam);
    if (result) {
      return *result;
    }
  }

  switch (message) {
  case WM_FONTCHANGE:
    flutter_controller_->engine()->ReloadSystemFonts();
    break;
  }

  return Win32Window::MessageHandler(hwnd, message, wparam, lparam);
}
