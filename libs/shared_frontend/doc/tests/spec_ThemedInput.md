# Especificação de Testes - ThemedInput

> **Classe:** `package:shared_frontend/atoms/themed_input.dart`
> **Arquivo de teste:** `test/atoms/themed_input_test.dart`
> **Data:** 29/01/2026

---

## 📋 Resumo do Plano de Testes

### **Funcionalidade da Classe:**
Campo de entrada de texto estilizado com suporte a labels, placeholders e tipos numéricos.

### **Prioridade** da implementação de testes: **ALTA**
Essencial para entrada de dados de firmware e seriais.

---

## 🧪 Casos de Teste Detalhados

### Grupo 1: Entrada de Dados
#### CT01 - Fluxo de digitação básico
**Dado que** o valor inicial é vazio
**Quando** digitar "FFBeast" no campo
**Then** deve disparar `onChanged` a cada caractere digitado

#### CT02 - Sincronização de valor externo
**Dado que** o widget já está construído com valor "A"
**Quando** a propriedade `value` do widget mudar para "B" externamente
**Then** o `TextEditingController` interno deve ser atualizado para refletir "B"

#### CT03 - Submissão do formulário
**Dado que** tenho um callback `onSubmitted`
**Quando** pressionar a tecla Enter no teclado virtual/físico
**Then** deve disparar o callback `onSubmitted`

### Grupo 2: Tipagem
#### CT04 - Modo numérico
**Dado que** `isNumeric: true`
**Then** o `keyboardType` deve ser definido como `TextInputType.number`

---

## 🎯 Dependências e Estratégias de Mock
- **Flutter Framework (TextField)**: Validar comportamento de foco e persistência de dados no controlador.
