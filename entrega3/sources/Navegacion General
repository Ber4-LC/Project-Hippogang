@startuml
title Navegación general

state "UI-01 Login" as UI01
state "UI-01 Acceso bloqueado" as UI01B
state "UI-11 Notificaciones" as UI11

state "Sistema Turbine (sesión iniciada)" as SESION {
 state "UI-02 Dashboard" as UI02
 state "UI-03 Listado de empresas" as UI03
 state "UI-06 Facturación" as UI06
 state "UI-09 Pagos y conciliación" as UI09
 state "UI-10 Incidencias y comentarios" as UI10
 state "UI-12 Aprobaciones pendientes" as UI12
 state "UI-13 Informes financieros" as UI13
 state "UI-14 Administración del sistema" as UI14

 UI02 --> UI03 : Menú
 UI02 --> UI06 : Menú o tarjeta\nde impagos
 UI02 --> UI09 : Menú
 UI02 --> UI10 : Menú
 UI02 --> UI12 : Menú
 UI02 --> UI13 : Menú\n[Administrador o superior]
 UI02 --> UI14 : Menú\n[Administrador o superior]

 note top of UI02 : Desde cualquier pantalla se puede volver al\n Dashboard o ir a otra opción del menú.\n Cada módulo se detalla en su propio diagrama.
}

UI01 --> UI01 : Iniciar sesión [correo no @turbineh.com\no contraseña incorrecta] / mostrar error
UI01 --> UI01B : 5 intentos fallidos
UI01B --> UI01 : Fin de la espera
UI01 --> UI02 : Iniciar sesión [datos correctos]\n/ menú según el rol

SESION --> UI01 : Cerrar sesión
SESION --> UI11 : Pulsar campana
UI11 --> UI11 : Marcar como leída
UI11 --> SESION : Cerrar panel

note right of UI11 : Al pulsar una alerta o una\n mención se abre la pantalla\n relacionada
@enduml
