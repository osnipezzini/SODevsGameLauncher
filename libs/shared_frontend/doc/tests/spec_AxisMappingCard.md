# Especificação de Testes - AxisMappingCard

> **Classe:** `package:shared_frontend/molecules/axis_mapping_card.dart`
> **Arquivo de teste:** `test/molecules/axis_mapping_card_test.dart`
> **Data:** 29/01/2026

---

## 📋 Resumo do Plano de Testes

### **Funcionalidade da Classe:**
Um card complexo que agrupa o monitoramento de um eixo, sua nomeação, badges de mapeamento e controles de calibração (Sliders e Switches).

### **Prioridade** da implementação de testes: **CRÍTICA**
É o componente central da tela de configuração de pedais e eixos analógicos.

---

## 🧪 Casos de Teste Detalhados

### Grupo 1: Estado do Card
#### CT01 - Modo Compacto vs Expandido
**Dado que** `showCalibration: false` e `index >= 3`
**Then** não deve renderizar o `GridView` com os controles de calibração
**E** se `helpText` estiver presente, deve exibir o texto de ajuda em itálico
**Quando** mudar `showCalibration: true` ou `index < 3`
**Then** deve exibir os sliders de MIN, MAX, SMOOTHING, etc.

#### CT02 - Exibição de Badges
**Dado que** informo `mappedKey: 'X'` e `mappedButton: '3'`
**Then** deve exibir um badge com "X" e outro com "BTN 3" (ou o formato normalizado)

### Grupo 2: Interação
#### CT03 - Renomeação do eixo (Persistência do Controller)
**Dado que** o card está renderizado
**Quando** o widget sofrer um rebuild por alteração no `liveValue`
**Then** o cursor e o texto no `TextField` de renomeação não devem ser perdidos (validação do `StatefulWidget`)

#### CT04 - Botão de Edição
**Dado que** o card está renderizado
**Quando** clicar no botão "EDIT"
**Then** deve disparar o callback `onEdit`

### Grupo 3: Layout Responsivo
#### CT05 - Grid de Calibração
**Dado que** `showCalibration: true`
**Quando** a largura disponível for > 400px
**Then** deve usar `crossAxisCount: 2` no `GridView`
**Senão** deve usar `crossAxisCount: 1`

---

## 🎯 Dependências e Estratégias de Mock
- **Atomic Components**: Este componente depende de `AxisMonitor`, `ThemedSlider`, `ThemedSwitch`, `ThemedBadge`.
- **TextEditingController**: Validar que o `_nameController` é descartado corretamente em `dispose`.

---

## 📊 Métricas de Cobertura Esperadas
- **Widgets**: Garantir que todos os 6 controles de calibração são criados quando expandido.
- **Callbacks**: 100% de cobertura nos métodos de alteração de parâmetros.
