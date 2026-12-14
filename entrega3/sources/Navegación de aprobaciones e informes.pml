@startuml
title Navegación de aprobaciones e informes

state "UI-02 Dashboard" as UI02
state "UI-12 Aprobaciones pendientes" as UI12
state "Revisar solicitud" as DREV
state "UI-13 Informes financieros" as UI13
state "Cerrar periodo económico" as DCIERRE
state "Exportar paquete\npara la gestoría" as DGEST

UI02 --> UI12 : Menú
UI12 --> DREV : Abrir solicitud\n[Superadministrador]
DREV --> UI12 : Validar / Rechazar / Volver

UI02 --> UI13 : Menú\n[Administrador o superior]
UI13 --> UI13 : Filtrar por periodo, país,\nresponsable o estado
UI13 --> DCIERRE : Cerrar periodo
DCIERRE --> UI13 : Confirmar [facturas sin resolver]\n/ no se deja cerrar
DCIERRE --> DGEST : Confirmar [todo resuelto]
DCIERRE --> UI13 : Cancelar
DGEST --> UI13 : Exportar / No exportar

note left of UI12 : Cambios de facturación grandes\n y cambios excepcionales en\n periodos ya cerrados
@enduml
