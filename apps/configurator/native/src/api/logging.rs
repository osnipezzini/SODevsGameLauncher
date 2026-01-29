use crate::frb_generated::StreamSink;
use once_cell::sync::OnceCell;
use std::sync::Mutex;
use tracing_subscriber::prelude::*;
use anyhow::Result;

static LOG_SINK: OnceCell<Mutex<Option<StreamSink<String>>>> = OnceCell::new();

pub fn create_log_stream(sink: StreamSink<String>) -> Result<()> {
    // Initialize the global sink storage
    let _ = LOG_SINK.get_or_init(|| Mutex::new(None));
    
    // Update the sink
    if let Some(mutex) = LOG_SINK.get() {
        let mut guard = mutex.lock().unwrap();
        *guard = Some(sink);
    }

    // Initialize the tracing subscriber (only once)
    static INIT: OnceCell<()> = OnceCell::new();
    INIT.get_or_init(|| {
        let layer = DartLogLayer;
        tracing_subscriber::registry().with(layer).init();
    });

    Ok(())
}

struct DartLogLayer;

impl<S> tracing_subscriber::Layer<S> for DartLogLayer
where
    S: tracing::Subscriber,
{
    fn on_event(
        &self,
        event: &tracing::Event<'_>,
        _ctx: tracing_subscriber::layer::Context<'_, S>,
    ) {
        if let Some(mutex) = LOG_SINK.get() {
            // Try to acquire lock, if configured. 
            // Don't panic individually if lock fails (e.g. poisoning).
            if let Ok(guard) = mutex.lock() {
                if let Some(sink) = guard.as_ref() {
                    let mut visitor = StringVisitor::default();
                    event.record(&mut visitor);
                    // Include metadata like level
                    let level = event.metadata().level();
                    let msg = format!("[{}] {}", level, visitor.message);
                    let _ = sink.add(msg); // Ignore error if stream closed
                }
            }
        }
    }
}

#[derive(Default)]
pub struct StringVisitor {
    pub message: String,
}

impl tracing::field::Visit for StringVisitor {
    fn record_debug(&mut self, field: &tracing::field::Field, value: &dyn std::fmt::Debug) {
        if field.name() == "message" {
             self.message = format!("{:?}", value);
        }
    }
    
    fn record_str(&mut self, field: &tracing::field::Field, value: &str) {
        if field.name() == "message" {
            self.message = value.to_owned();
        }
    }
}
