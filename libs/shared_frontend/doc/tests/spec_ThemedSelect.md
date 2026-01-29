# Especificação de Testes - ThemedSelect

> **Classe:** `package:shared_frontend/atoms/themed_select.dart`
> **Arquivo de teste:** `test/atoms/themed_select_test.dart`
> **Data:** 29/01/2026

---

## 📋 Resumo do Plano de Testes

### **Funcionalidade da Classe:**
Um componente de seleção (dropdown) estilizado de acordo com o tema FFBeast, suportando opções genéricas.

### **Prioridade** da implementação de testes: **MÉDIA**
Componente padrão de formulário.

---

## 🧪 Casos de Teste Detalhados

### Grupo 1: Renderização e Seleção
#### CT01 - Exibição do valor selecionado
**Dado que** o valor inicial é `1` e as opções são `[{'A', 1}, {'B', 2}]`
**Quando** renderizar o widget
**Then** deve exibir o texto "A" no botão do dropdown

#### CT02 - Mudança de valor
**Dado que** o widget está renderizado
**Quando** clicar no dropdown e selecionar a opção "B"
**Then** deve disparar `onChanged(2)`

#### CT03 - Exibição de Label
**Dado que** informo `label: 'Mode'`
**Then** o texto "MODE" deve estar visível acima do seletor

---

## 🎯 Dependências e Estratégias de Mock
- **Flutter Material**: O dropdown padrão do Flutter é utilizado internamente.

---

## 📊 Métricas de Cobertura Esperadas
- **Lógica**: 100% de cobertura no callback `onChanged`.
- **UI**: Verificação de cor de fundo e ícone conforme o tema.
