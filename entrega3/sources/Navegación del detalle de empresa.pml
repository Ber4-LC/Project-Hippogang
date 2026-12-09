@startuml
title Navegación del detalle de empresa

state "UI-03 Listado de empresas" as UI03
state "UI-04 Detalle de empresa" as UI04
state "UI-05 Edición de empresa" as UI05
state "Aplicar descuento" as DDESC
state "Confirmar baja" as DBAJA
state "UI-07 Crear factura adicional" as UI07
state "UI-08 Detalle de factura" as UI08
state "UI-10 Incidencias y comentarios" as UI10

UI03 --> UI04 : Seleccionar empresa
UI04 --> UI03 : Volver

UI04 --> UI04 : Eliminar el último contacto\n/ mostrar error

UI04 --> UI05 : Editar datos o suscripción
UI05 --> UI05 : Guardar [datos no válidos]\n/ mostrar error
UI05 --> UI04 : Guardar / Cancelar

UI04 --> DDESC : Aplicar descuento
DDESC --> DDESC : Guardar [porcentaje o fecha\nno válidos] / mostrar error
DDESC --> UI04 : Guardar / Cancelar

UI04 --> UI08 : Abrir factura
UI04 --> UI07 : Nueva factura adicional
UI04 --> UI10 : Abrir incidencia

UI04 --> DBAJA : Dar de baja\n[Administrador]
DBAJA --> UI03 : Confirmar
DBAJA --> UI04 : Cancelar

note left of UI04 : Se puede cambiar libremente entre\n las pestañas: Datos fiscales, Contactos,\n Suscripción y descuentos, Facturas\n e Incidencias
note right of UI05 : Si el cambio de suscripción es muy\n grande, se manda a Aprobaciones (UI-12)
note right of DBAJA : La empresa deja de facturarse\n pero sus deudas pendientes\n se mantienen
@enduml
