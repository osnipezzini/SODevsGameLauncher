# Especificação de Testes - AppTheme

> **Classe:** `package:shared_frontend/theme/app_theme.dart`
> **Arquivo de teste:** `test/theme/app_theme_test.dart`
> **Data:** 29/01/2026

---

## 📋 Resumo do Plano de Testes

### **Funcionalidade da Classe:**
A classe `AppTheme` é responsável por gerar o `ThemeData` da aplicação, integrando as cores personalizadas (`AppColors`) e as fontes (Google Fonts).

### **Prioridade** da implementação de testes: **ALTA**
Garantir que o tema seja construído corretamente é fundamental para a consistência visual de toda a aplicação.

---

## 🧪 Casos de Teste Detalhados

### Grupo 1: Construção do Tema
#### CT01 - Construção com cor de destaque personalizada
**Dado que** tenho uma cor `Colors.red`
**Quando** chamar `AppTheme.create(accentColor: Colors.red)`
**Then** deve retornar um `ThemeData` com brilho escuro
**E** a extensão `AppColors` deve ter o `accent` como vermelho

#### CT02 - Construção com fonte personalizada
**Dado que** tenho a fonte 'JetBrains Mono'
**Quando** chamar `AppTheme.create(accentColor: Colors.blue, fontFamily: 'JetBrains Mono')`
**Then** o `textTheme` deve utilizar a configuração correspondente ao JetBrains Mono

#### CT03 - Tema escuro padrão
**Dado que** não informo parâmetros específicos
**Quando** acessar `AppTheme.dark`
**Then** deve retornar o tema configurado com a cor de destaque padrão (Cyan)

### Grupo 2: Extensões de Contexto
#### CT04 - Acesso às cores via BuildContext
**Dado que** o app está envolvido por um `MaterialApp` com `AppTheme.dark`
**Quando** acessar `context.colors` dentro de um widget
**Then** deve retornar a instância de `AppColors` configurada no tema

---

## 🎯 Dependências e Estratégias de Mock
- **Flutter Framework**: Não mockar (usar `flutter_test`).
- **GoogleFonts**: Pode ser necessário mockar o carregamento de fontes em testes de widget ou usar `GoogleFonts.config.allowRuntimeFetching = false`.

---

## 📊 Métricas de Cobertura Esperadas
- **Branches**: 100% (fontFamily selection).
- **Lógica**: 100% de integração com `AppColors`.
