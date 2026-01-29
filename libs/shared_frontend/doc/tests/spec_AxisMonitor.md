# Especificação de Testes - AxisMonitor

> **Classe:** `package:shared_frontend/atoms/axis_monitor.dart`
> **Arquivo de teste:** `test/atoms/axis_monitor_test.dart`
> **Data:** 29/01/2026

---

## 📋 Resumo do Plano de Testes

### **Funcionalidade da Classe:**
Uma barra de progresso (monitor) para visualização em tempo real de eixos analógicos (ADC), com suporte a gradientes e brilho.

### **Prioridade** da implementação de testes: **ALTA**
Crucial para telemetria de pedais e eixos do volante.

---

## 🧪 Casos de Teste Detalhados

### Grupo 1: Visualização Matemática
#### CT01 - Cálculo de porcentagem correto
**Dado que** `min: 0`, `max: 100` e `value: 50`
**Then** o `FractionallySizedBox` deve ter o `widthFactor` exatamente em `0.5`

#### CT02 - Limites de valor (Clamp)
**Dado que** `min: 0`, `max: 1000`
**Quando** o `value` for `2000` (overflow)
**Then** o `widthFactor` deve ser limitado a `1.0` (100%)
**E** se o `value` for `-500`, deve ser limitado a `0.0` (0%)

### Grupo 2: UI
#### CT03 - Exibição de valores numéricos
**Dado que** `value: 12345` e `showValue: true`
**Then** deve conter um widget `Text` com o conteúdo "12345"
**E** deve usar fonte monoespaçada

#### CT04 - Suffix
**Dado que** `suffix: 'ms'` e `showValue: true`
**Then** o texto exibido deve ser "12345ms"

---

## 🎯 Dependências e Estratégias de Mock
- **Widget Testing**: Usar `find.byType(FractionallySizedBox)` e extrair as propriedades do widget para validar a lógica de cálculo.
