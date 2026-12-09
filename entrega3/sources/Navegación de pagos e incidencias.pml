@startuml
title Navegación de pagos e incidencias

state "UI-02 Dashboard" as UI02
state "UI-09 Pagos y conciliación" as UI09
state "Conciliar pago" as DCONC
state "UI-08 Detalle de factura" as UI08
state "UI-10 Incidencias y comentarios" as UI10
state "UI-11 Notificaciones" as UI11
state "UI-04 Detalle de empresa" as UI04

UI02 --> UI09 : Menú
UI09 --> UI09 : Ver cola de correos\n(enviados, pendientes, fallidos)
UI09 --> DCONC : Conciliar pago\n[el estado no coincide]
DCONC --> UI09 : Confirmar / Cancelar
UI09 --> UI08 : Abrir factura asociada

UI02 --> UI10 : Menú
UI11 --> UI10 : Abrir mención\no incidencia
UI10 --> UI10 : Crear o responder\n[texto vacío] / mostrar error
UI10 --> UI04 : Ir a la empresa
UI10 --> UI08 : Ir a la factura

note right of UI10 : Con @nombre se menciona a otro\n empleado y le llega una notificación
note left of DCONC : Los estados de pago llegan\n de plataformas externas
@enduml
