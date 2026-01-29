# Especificação de Testes - AppColors

> **Classe:** `package:shared_frontend/theme/app_colors.dart`
> **Arquivo de teste:** `test/theme/app_colors_test.dart`
> **Data:** 29/01/2026

---

## 📋 Resumo do Plano de Testes

### **Funcionalidade da Classe:**
`AppColors` é uma `ThemeExtension` que define a paleta de cores semântica da aplicação FFBeast.

### **Prioridade** da implementação de testes: **MÉDIA**
Importante para garantir que interpolações (lerp) e derivações de cores funcionem corretamente.

---

## 🧪 Casos de Teste Detalhados

### Grupo 1: Instanciação e Derivação
#### CT01 - Criação a partir de cor de destaque
**Dado que** tenho a cor `Colors.orange`
**Quando** chamar `AppColors.fromAccent(Colors.orange)`
**Then** as cores `accent`, `accentGlow`, `accentMuted` e `info` devem ser baseadas em laranja
**E** as transparências (alpha) devem seguir o padrão definido (0.4 e 0.15)

#### CT02 - Imutabilidade com copyWith
**Dado que** tenho a instância `AppColors.dark`
**Quando** chamar `copyWith(danger: Colors.purple)`
**Then** o resultado deve ter `danger` roxo mas manter `bgMain` original

### Grupo 2: Animações de Tema
#### CT03 - Interpolação (lerp)
**Dado que** tenho o tema `dark` e um tema com `accent` vermelho
**Quando** chamar `lerp` com `t: 0.5`
**Then** as cores resultantes devem ser a média aritmética das duas instâncias

---

## 🎯 Dependências e Estratégias de Mock
- Nenhuma dependência externa crítica além do Flutter.

---

## 📊 Métricas de Cobertura Esperadas
- **Métodos**: 100% (`copyWith`, `lerp`, `fromAccent`).
- **Branches**: 100% (null-checks no `copyWith`).
