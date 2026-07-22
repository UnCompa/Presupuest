
# Plan de Implementación - **Presupuest**

Control de gastos universitario simple, rápido y 100% offline.

## Objetivo General
Crear una aplicación móvil (Flutter) enfocada en estudiantes que permita registrar gastos en menos de 3 segundos, con énfasis en **acciones rápidas** y **gastos recurrentes**.

---

## Fases del Proyecto

### **Fase 0: Preparación (1-2 días)**

- [x] Elegir nombre definitivo (**Presupuest**)
- [x] Crear repositorio en GitHub (público)
- [x] Configurar proyecto Flutter (versión estable actual)
- [ ] Definir paleta de colores y tipografía
- [x] Crear estructura inicial de carpetas
- [ ] Configurar Isar como base de datos local
- [ ] Configurar Riverpod para manejo de estado
- [ ] Añadir paquetes base (`fl_chart`, `intl`, `path_provider`, etc.)

**Entregable:** Proyecto base corriendo con pantalla de onboarding simple.

---

### **Fase 1: MVP Core - Acciones Rápidas (3-5 días)**

- [ ] Modelo de datos (`Transaction`, `QuickAction`, `Budget`)
- [ ] Pantalla principal (Dashboard) con saldo grande
- [ ] Sistema de **Acciones Rápidas** (botones personalizables)
- [ ] Registro de gasto con un toque
- [ ] Registro manual básico (monto + categoría)
- [ ] Historial de gastos reciente
- [ ] Persistencia con Isar

**Entregable:** Usuario puede registrar gastos rápidamente y ver saldo actual.

---

### **Fase 2: Presupuestos y Recurrentes (4-6 días)**

- [ ] Gestión de presupuesto mensual (crear/editar/reinicio automático)
- [ ] Sistema de **Gastos Recurrentes** (diario, semanal, mensual)
- [ ] Alertas locales (70% y 90% del presupuesto)
- [ ] Filtros básicos en lista de gastos
- [ ] Editar / Eliminar transacciones

**Entregable:** MVP funcional completo.

---

### **Fase 3: Reportes y Pulido (3-5 días)**

- [ ] Gráfico circular de gastos por categoría (`fl_chart`)
- [ ] Reportes semanal y mensual
- [ ] Exportar a CSV
- [ ] Modo oscuro
- [ ] Mejoras de UI/UX (animaciones suaves, feedback táctil)
- [ ] Onboarding inicial para nuevo usuario

**Entregable:** App lista para beta testing.

---

### **Fase 4: IA Ligera Offline (Opcional - 1.1)**

- [ ] Integrar `llama_cpp_flutter` o `onnx_flutter`
- [ ] Modelo ligero (Phi-3 3.8B 4-bit o Gemma 2B)
- [ ] Auto-categorización de gastos por descripción
- [ ] Sugerencias inteligentes de quick actions
- [ ] Resumen mensual con IA (opcional)

---

### **Fase 5: Distribución y Marketing**

- [ ] Generar builds (APK, AAB, Desktop)
- [ ] Documentación completa (README)
- [ ] Capturas de pantalla y video demo
- [ ] Publicación en GitHub + comunidades (Reddit, grupos de Flutter Ecuador, LinkedIn)
- [ ] Landing page simple (Vercel)

---

## Roadmap Post-MVP (Futuro)

- Versión Desktop (Windows/Mac/Linux)
- Sincronización opcional con backend (Supabase)
- Soporte multi-moneda y multi-cuenta
- Importar movimientos desde bancos (PDF/CSV)
- Modo familia o roommates
- Estadísticas avanzadas + predicciones

---

## Tecnologías

- **Flutter** (Mobile + Desktop)
- **Isar** → Base de datos local
- **Riverpod** → Estado
- **fl_chart** → Gráficos
