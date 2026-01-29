# Especificação de Testes - ThemedSwitch

> **Classe:** `package:shared_frontend/atoms/themed_switch.dart`
> **Arquivo de teste:** `test/atoms/themed_switch_test.dart`
> **Data:** 29/01/2026

---

## 📋 Resumo do Plano de Testes

### **Funcionalidade da Classe:**
Um switch (alternador) estilizado com suporte a labels e tooltips.

### **Prioridade** da implementação de testes: **BAIXA**
Componente simples.

---

## 🧪 Casos de Teste Detalhados

### Grupo 1: Toggle
#### CT01 - Alteração de estado
**Dado que** o valor inicial é `false`
**Quando** clicar no switch
**Then** deve disparar `onChanged(true)`

#### CT02 - Renderização de Label
**Dado que** informo `label: 'Enable'`
**Then** o texto "ENABLE" deve estar visível ao lado do switch

---

## 🎯 Dependências e Estratégias de Mock
- **Flutter Material Switch**: Validar se as cores `activeThumbColor` estão mapeadas corretamente para o `accent` do tema.
