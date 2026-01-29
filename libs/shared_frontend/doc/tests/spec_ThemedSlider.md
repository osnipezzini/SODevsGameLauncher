# Especificação de Testes - ThemedSlider

> **Classe:** `package:shared_frontend/atoms/themed_slider.dart`
> **Arquivo de teste:** `test/atoms/themed_slider_test.dart`
> **Data:** 29/01/2026

---

## 📋 Resumo do Plano de Testes

### **Funcionalidade da Classe:**
Um slider customizado que inclui um campo de entrada numérica para ajuste fino, suporte a tooltips e labels.

### **Prioridade** da implementação de testes: **ALTA**
Componente de interação crítica para configuração de parâmetros de força e hardware.

---

## 🧪 Casos de Teste Detalhados

### Grupo 1: Interação Visual (Slider)
#### CT01 - Arrastar slider
**Dado que** o valor inicial é 50 e o range é 0-100
**Quando** arrastar o thumb para o final direito
**Then** deve disparar `onChanged` com valor próximo a 100
**E** ao soltar, deve disparar `onChangeEnd`

#### CT02 - Tap no track
**Dado que** o slider está renderizado
**Quando** clicar na metade do track
**Then** deve disparar `onChanged` com valor aproximado de 50 (se min=0, max=100)

### Grupo 2: Entrada Manual (TextField)
#### CT03 - Digitação de valor válido
**Dado que** o valor é 50
**Quando** digitar "75" no campo de texto e pressionar Enter
**Then** deve disparar `onChanged(75.0)` e `onChangeEnd(75.0)`

#### CT04 - Limite de valores (Clamping)
**Dado que** o range é 0-100
**Quando** digitar "150" no campo de texto
**Then** o valor deve ser limitado a 100.0 ao perder o foco ou dar submit

#### CT05 - Entrada inválida
**Dado que** o valor é 50
**Quando** digitar "abc" no campo de texto
**Then** o campo deve reverter para "50" ao perder o foco e não disparar `onChanged`

### Grupo 3: UI e Label
#### CT06 - Exibição de Label e Suffix
**Dado que** informo `label: 'Force'` e `suffix: 'Nm'`
**Then** os textos "FORCE" e "Nm" devem estar visíveis na tela

---

## 🎯 Dependências e Estratégias de Mock
- **Widget Testing**: Usar `tester.drag`, `tester.enterText`.
- **Custom Painter**: Verificar se o `CustomPaint` existe no widget tree.

---

## 📊 Métricas de Cobertura Esperadas
- **Eventos**: 100% de cobertura nos métodos de callback.
- **Lógica de Clamping**: 100% de sucesso nos testes de borda.
