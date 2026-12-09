@startuml
title Navegación de administración del sistema

state "UI-02 Dashboard" as UI02

state "UI-14 Administración del sistema" as UI14 {
 state "Permisos de empleados" as PPERM
 state "Tabla de precios" as PPREC
 state "Historial y copias" as PHIST
 state "Salud del sistema" as PSAL
 state "Confirmar nueva tabla" as DPREC
 state "Revertir acción" as DREV

 PPERM --> PPERM : Guardar [error]\n/ se revierte el cambio
 PPERM --> PPREC : Pestaña\n[Superadministrador]
 PPERM --> PHIST : Pestaña\n[Superadministrador]
 PPERM --> PSAL : Pestaña\n[Superadministrador]

 PPREC --> PPREC : Guardar [rangos solapados]\n/ mostrar error
 PPREC --> DPREC : Guardar [rangos correctos]
 DPREC --> PPREC : Confirmar / Cancelar

 PHIST --> PHIST : Filtrar [filtros erróneos]\n/ mostrar error
 PHIST --> DREV : Revertir
 DREV --> PHIST : Confirmar / Cancelar
 DREV --> PHIST : Confirmar [no se puede revertir]\n/ mostrar error

 note right of PPERM : Al entrar se abre esta pestaña.\n El Administrador solo ve esta,\n el Superadministrador las cuatro
}

UI02 --> UI14 : Menú\n[Administrador o superior]
@enduml
