# Diseño de la interfaz gráfica

**Equipo:** Hipos · **Versión:** 1.0

## 1. Contexto de uso

Nuestra aplicación busca facilitar la gestión económica de la empresa a medida que aumenta su número de clientes. El objetivo de la interfaz gráfica es permitir a los empleados de TurbineH gestionar de forma cómoda y sencilla las empresas clientes, sus suscripciones, facturas, cobros e incidencias. Es importante considerar que nuestra aplicación está diseñada únicamente para el uso interno de TurbineH, por lo que las empresas clientes no tendrán acceso a esta.

Dentro de la aplicación distinguimos los siguientes actores:

| Actor                | Objetivo                                                                                                |
| -------------------- | ------------------------------------------------------------------------------------------------------- |
| Empleado/Responsable | Consultar y gestionar los datos, facturas e incidencias de las empresas clientes que tiene asignadas.   |
| Administrador        | Gestionar empresas clientes, asignar permisos a los empleados y supervisar la facturación.              |
| Superadministrador   | Supervisar procesos, gestionar configuraciones sensibles y consultar historiales y copias de seguridad. |

Al igual que en la especificación de los casos de uso, se entiende que los usuarios con un rol superior también pueden realizar las operaciones correspondientes a los roles inferiores.

En cuanto al sistema de pagos, este no dispone de una interfaz gráfica propia dentro de nuestra aplicación, puesto que se trata de un sistema externo que proporciona información sobre los pagos de los clientes.

La aplicación será utilizada por los empleados mediante un navegador web. Teniendo en cuenta los requisitos no funcionales, la interfaz deberá adaptarse a diferentes dispositivos y navegadores.

Con el diseño de la interfaz buscamos que los empleados puedan realizar sus tareas habituales de forma sencilla, sin tener que navegar por una gran cantidad de pantallas para llevar a cabo una operación.

Para el diseño de las interfaces nos basamos en los siguientes documentos:

- [Requisitos](../entrega2_updated/Requisitos.pdf).
- [Especificación de los casos de uso](../entrega2_updated/casos-de-uso-especificacion.pdf).
- [Diagrama de clases](../entrega2_updated/diagrama_clases.pdf)
- [Diagramas de secuencia](../entrega2_updated/Diagramas_de_secuencia.pdf)

## 2. Catálogo de pantallas

En la siguiente tabla se recogen las pantallas de nuestra aplicación, los actores que pueden acceder a ellas y los casos de uso que permiten llevar a cabo.

No es necesario disponer de una pantalla diferente para cada caso de uso, puesto que desde una misma pantalla se pueden realizar varias operaciones relacionadas entre sí.

| ID    | Pantalla                   | Actor                                                    | Caso(s) de uso                                   | Objetivo                                                                                                      | Boceto                     |
| ----- | -------------------------- | -------------------------------------------------------- | ------------------------------------------------ | ------------------------------------------------------------------------------------------------------------- | -------------------------- |
| UI-01 | Inicio de sesión           | Empleado/Responsable, Administrador y Superadministrador | CU-01                                            | Permitir al empleado acceder a la aplicación con sus credenciales corporativas.                               | [Inicio de sesión](../prototipos/UI-01.png) |
| UI-02 | Panel de control           | Usuarios autenticados                                    | CU-21, CU-19 (parcial), CU-14, CU-15, CU-16      | Consultar el estado económico, el progreso del objetivo, avisos, incidencias pendientes y facturas recientes. | [Panel de control](../prototipos/UI-02.png) |
| UI-03 | Empresas clientes          | Usuarios autenticados (según permisos)                   | CU-11, CU-04 (acceso), CU-05 (acceso)            | Consultar, buscar y filtrar el directorio de empresas clientes, favoritas y recientes.                        | [Empresas clientes](../prototipos/UI-03.png) |
| UI-04 | Ficha de empresa cliente   | Usuarios autenticados (según permisos)                   | CU-06, CU-07, CU-08, CU-09, CU-10, CU-11, CU-18, CU-22 | Gestionar datos fiscales, contactos, parámetros de facturación, promociones, plantilla de email, incidencias y baja. | [Ficha de empresa cliente](../prototipos/UI-04.png) |
| UI-05 | Alta de empresa            | Administrador y Superadministrador                       | CU-04, CU-05                                     | Dar de alta nuevas empresas manualmente (con prorrateo inicial) o importarlas desde un archivo CSV.           | [Alta de empresa](../prototipos/UI-05.png) |
| UI-06 | Facturación                | Usuarios autenticados (según permisos)                   | CU-13, CU-14, CU-15, CU-16                       | Consultar y filtrar el listado completo de facturas recurrentes y adicionales.                                | [Facturación](../prototipos/UI-06.png) |
| UI-07 | Detalle de factura         | Usuarios autenticados (según permisos)                   | CU-13, CU-15, CU-16                              | Ver el desglose de una factura, descargar el PDF, pausar/reanudar recordatorios o condonar la deuda.          | [Detalle de factura](../prototipos/UI-07.png) |
| UI-08 | Nueva factura adicional    | Usuarios autenticados                                    | CU-12                                            | Crear y emitir una factura puntual al margen de la recurrencia o programarla para el mes próximo.             | [Nueva factura adicional](../prototipos/UI-08.png) |
| UI-09 | Pagos / Conciliación       | Usuarios autenticados (según permisos)                   | CU-20                                            | Consultar los pagos sincronizados desde la pasarela externa y revisar discrepancias o pagos sin identificar.  | [Pagos y conciliación](../prototipos/UI-09.png) |
| UI-10 | Incidencias                | Usuarios autenticados (según permisos)                   | CU-21, CU-22                                     | Consultar, filtrar, actualizar el estado y comentar incidencias con menciones y notas administrativas.        | [Incidencias](../prototipos/UI-10.png) |
| UI-11 | Notificaciones internas    | Usuarios autenticados                                    | CU-23                                            | Consultar avisos internos y menciones desde el panel desplegable de la barra superior y resolverlos.          | [Notificaciones internas](../prototipos/UI-11.png) |
| UI-12 | Aprobaciones               | Usuarios autenticados (validación solo Superadmin)       | CU-09                                            | Consultar el estado de solicitudes de cambios de tarifa de gran tamaño y acceder a su revisión.               | [Aprobaciones](../prototipos/UI-12.png) |
| UI-13 | Informes financieros       | Administrador y Superadministrador                       | CU-24, CU-19, CU-17                              | Filtrar informes financieros con conversión de moneda, configurar objetivos de recaudación y cerrar periodos. | [Informes financieros](../prototipos/UI-13.png) |
| UI-14 | Administración del sistema | Administrador (permisos) y Superadministrador (completo) | CU-02, CU-25, CU-26, CU-27, CU-28                | Gestionar permisos, historial y copias de seguridad, reversión de acciones, tabla de precios y salud técnica. | [Administración del sistema](../prototipos/UI-14.png) |

Es importante anotar que el CU-03, correspondiente a la consulta de información mediante la API, no necesita una pantalla propia. De igual manera, los procesos automáticos no necesitan una pantalla desde la cual ejecutarse, aunque sus resultados sí podrán consultarse desde la aplicación (por ejemplo, en `UI-09` o en el historial de `UI-14`).



## 3. Modelo de navegación

Mediante el modelo de navegación representamos cómo se relacionan las pantallas de la aplicación y qué acciones tiene que hacer el usuario para pasar de una a otra. Para que se lea bien, lo hemos dividido en siete diagramas de estados: cada estado es una pantalla (UI-XX) o un diálogo, y en cada flecha se indica la acción del usuario y, entre corchetes, la condición o el rol necesario. También se recogen las cancelaciones y los errores más importantes.

### 3.1 Navegación general

![Navegación general](../sources/Navegacion%20General.png)

Fuente PlantUML: [Navegacion General.pml](../sources/Navegacion%20General.pml)

### 3.2 Listado de empresas

![Navegación del listado de empresas](../sources/Navegacion%20del%20listado%20de%20empresas.png)

Fuente PlantUML: [Navegación del listado de empresas](../sources/Navegaci%C3%B3n%20del%20listado%20de%20empresas)

### 3.3 Detalle de empresa

![Navegación del detalle de empresa](../sources/Navegaci%C3%B3n%20del%20detalle%20de%20empresa.png)

Fuente PlantUML: [Navegación del detalle de empresa.pml](../sources/Navegaci%C3%B3n%20del%20detalle%20de%20empresa.pml)

### 3.4 Facturación

![Navegación de facturación](../sources/Navegaci%C3%B3n%20de%20facturaci%C3%B3n.png)

Fuente PlantUML: [Navegación de facturación](../sources/Navegaci%C3%B3n%20de%20facturaci%C3%B3n)

### 3.5 Pagos e incidencias

![Navegación de pagos e incidencias](../sources/Navegaci%C3%B3n%20de%20pagos%20e%20incidencias.png)

Fuente PlantUML: [Navegación de pagos e incidencias.pml](../sources/Navegaci%C3%B3n%20de%20pagos%20e%20incidencias.pml)

### 3.6 Aprobaciones e informes

![Navegación de aprobaciones e informes](../sources/Navegaci%C3%B3n%20de%20aprobaciones%20e%20informes.png)

Fuente PlantUML: [Navegación de aprobaciones e informes.pml](../sources/Navegaci%C3%B3n%20de%20aprobaciones%20e%20informes.pml)

### 3.7 Administración del sistema

![Navegación de administración del sistema](../sources/Navegaci%C3%B3ndeadministraci%C3%B3n.png)

Fuente PlantUML: [Navegación de administración del sistema.pml](../sources/Navegaci%C3%B3n%20de%20administraci%C3%B3n%20del%20sistema.pml)

## 4. Especificación de pantallas

### UI-01 — Inicio de sesión

- **Actor(es):** Empleado/Responsable, Administrador y Superadministrador.
- **Requisitos y casos de uso:** FR-14, NFR-17, NFR-18 y CU-01.
- **Acceso:** El usuario accede a la aplicación sin haber iniciado sesión o tras cerrar sesión / expirar por inactividad.
- **Objetivo:** Autenticar al empleado y habilitarle las funcionalidades correspondientes a su rol.

**Boceto:** [Inicio de sesión](../prototipos/UI-01.png).

<!--
![Inicio de sesión](capturas/UI-01.png)
-->

| Elemento de interfaz        | Datos mostrados/introducidos | Acción o comportamiento                     | Validación / feedback                                |
| --------------------------- | ---------------------------- | ------------------------------------------- | ---------------------------------------------------- |
| Campo de correo electrónico | Correo corporativo           | El usuario introduce su correo electrónico. | Se comprueba que pertenece al dominio `@turbineh.com`. |
| Campo de contraseña         | Contraseña                   | El usuario introduce su contraseña.         | Se comprueba la validez de las credenciales.         |
| Botón de inicio de sesión   | Credenciales introducidas    | Se solicita el inicio de sesión.            | Se permite o deniega el acceso; se deshabilita durante el bloqueo. |
| Accesos rápidos (demo)      | Cuentas de ejemplo por rol   | Rellena credenciales e inicia sesión.       | Permite probar las vistas de los tres roles.         |
| Mensaje de error            | Motivo del fallo e intentos  | Se informa al usuario del error producido.  | Muestra contador de intentos fallidos (`x/5`).       |

| Situación                            | Respuesta de la interfaz                                       | Destino o recuperación                            |
| ------------------------------------ | -------------------------------------------------------------- | ------------------------------------------------- |
| Inicio de sesión correcto            | Se muestra la vista correspondiente al rol del usuario.        | UI-02                                             |
| Credenciales incorrectas             | Se informa al usuario de que las credenciales no son válidas.  | UI-01                                             |
| Correo no corporativo                | Se indica que el correo no pertenece al dominio de la empresa. | El usuario debe corregir el correo.               |
| Cinco intentos fallidos consecutivos | Se bloquea el acceso temporalmente durante 30 s (NFR-18).      | El usuario espera la cuenta atrás para reintentar.|
| Sesión finalizada por inactividad    | Se cierra la sesión tras 15 min y se muestra aviso (NFR-17).   | UI-01                                             |

### UI-02 — Panel de control

- **Actor(es):** Usuarios que han iniciado sesión, según su rol y permisos.
- **Requisitos y casos de uso:** FR-36, FR-43, NFR-13, NFR-27, NFR-28, CU-21, CU-19 (parcial), CU-14, CU-15 y CU-16.
- **Acceso:** El usuario ha iniciado sesión correctamente (`UI-01`) o pulsa «Panel de control» en el menú lateral.
- **Objetivo:** Permitir al usuario consultar información general sobre el estado económico de la empresa, avisos, incidencias pendientes y facturas recientes.

**Boceto:** [Panel de control](../prototipos/UI-02.png).

<!--
![Panel de control](capturas/UI-02.png)
-->

| Elemento de interfaz                 | Datos mostrados/introducidos       | Acción o comportamiento                                                          | Validación / feedback                                                |
| ------------------------------------ | ---------------------------------- | -------------------------------------------------------------------------------- | -------------------------------------------------------------------- |
| Menú lateral                         | Secciones según rol                | El usuario navega entre las pantallas permitidas.                                | Oculta secciones de gestión a roles sin permiso.                     |
| Progreso del objetivo de recaudación | Objetivo e importe recaudado       | Muestra barra de progreso y acceso a configuración en `UI-13` (si es Admin).     | Excluye facturas condonadas del cómputo de ingresos cobrados.        |
| Indicadores económicos (KPIs)        | Facturado, Cobrado, Impagado, Aprobaciones | Consulta rápida y acceso directo a `UI-06` (impagadas) y `UI-12`.        | Cifras convertidas a EUR según empresas accesibles.                  |
| Incidencias pendientes y Avisos      | Incidencias abiertas y alertas FR-36 | Enlaces directos a `UI-10`, `UI-09` y `UI-12`.                                 | Indica contadores visuales por prioridad y urgencia.                 |
| Tabla de facturas recientes          | Facturas y estados                 | Filtrado rápido (Todas, Impagadas, Pagadas, Pausadas, Condonadas) y acciones.    | Permite pausar avisos (CU-15), condonar (CU-16, Superadmin) o abrir `UI-07`. |
| Panel de notificaciones y cierre     | Campanita (`UI-11`) y botón salir  | Abre avisos o cierra la sesión del usuario.                                      | Devuelve a `UI-01` al cerrar sesión.                                 |

| Situación                                              | Respuesta de la interfaz                                  | Destino o recuperación |
| ------------------------------------------------------ | --------------------------------------------------------- | ---------------------- |
| Acceso correcto                                        | Se muestra el panel de control adaptado al rol.           | UI-02                  |
| Cierre de sesión                                       | Se finaliza la sesión y se muestra confirmación.          | UI-01                  |
| Acceso a una pantalla sin los permisos necesarios      | Se muestra un aviso de error indicando falta de permisos. | UI-02                  |

### UI-03 — Empresas clientes

- **Actor(es):** Empleado/Responsable (solo asignadas), Administrador y Superadministrador (todas).
- **Requisitos y casos de uso:** CU-11, CU-04 (acceso), CU-05 (acceso).
- **Acceso:** Desde el menú lateral («Empresas clientes») o desde el botón de acceso rápido en `UI-02`.
- **Objetivo:** Consultar, buscar y filtrar el directorio de empresas clientes.

**Boceto:** [Empresas clientes](../prototipos/UI-03.png).

| Elemento de interfaz        | Datos mostrados/introducidos       | Acción o comportamiento                                 | Validación / feedback                                    |
| --------------------------- | ---------------------------------- | ------------------------------------------------------- | -------------------------------------------------------- |
| Buscador de texto           | Nombre, razón social o NIF         | Filtra la tabla en tiempo real.                         | Muestra mensaje si no hay coincidencias.                 |
| Pestañas de vista           | Todas, Favoritas, Recientes        | Acota el listado a favoritas o últimas visitadas.       | Actualiza el listado inmediatamente.                     |
| Checkbox «Mostrar dadas de baja» | Empresas inactivas            | Incluye o excluye empresas en estado Inactiva.          | Por defecto oculta las empresas dadas de baja.           |
| Botones «Importar CSV» / «+ Registrar empresa» | Acceso a `UI-05` | Abre el alta manual o la importación CSV.               | Visibles únicamente para Administrador y Superadmin.     |
| Tabla de empresas           | Estrella favorita, datos, etiqueta, impagos | Marca favorita o abre la ficha completa (`UI-04`). | Resalta el número de facturas impagadas en rojo.         |

| Situación                          | Respuesta de la interfaz                                    | Destino o recuperación |
| ---------------------------------- | ----------------------------------------------------------- | ---------------------- |
| Selección de una empresa           | Se abre la ficha completa de la empresa cliente.            | UI-04                  |
| Búsqueda sin resultados            | Se muestra mensaje informativo en la tabla vacía.           | UI-03                  |
| Intento de acceso a empresa no asignada | Se muestra aviso de falta de acceso.                   | UI-03                  |

### UI-04 — Ficha de empresa cliente

- **Actor(es):** Empleado/Responsable (empresas asignadas), Administrador y Superadministrador.
- **Requisitos y casos de uso:** FR-09, FR-21, FR-24, FR-45, FR-46, CU-06, CU-07, CU-08, CU-09, CU-10, CU-11, CU-18 y CU-22.
- **Acceso:** Al seleccionar una empresa en `UI-03`, desde enlaces en `UI-07`/`UI-10`, o pulsando «Revisar» en `UI-12`.
- **Objetivo:** Centralizar la consulta y gestión completa de una empresa cliente.

**Boceto:** [Ficha de empresa cliente](../prototipos/UI-04.png).

| Elemento de interfaz           | Datos mostrados/introducidos              | Acción o comportamiento                                           | Validación / feedback                                                   |
| ------------------------------ | ----------------------------------------- | ----------------------------------------------------------------- | ----------------------------------------------------------------------- |
| Banner de revisión (CU-09)     | Cambio de importe propuesto y variación % | Permite al Superadmin aplicar o rechazar el cambio de plan.       | Solo visible al entrar desde `UI-12` con rol Superadministrador.        |
| Botones de cabecera            | Favorita, «+ Nueva factura», «Dar de baja»| Marca favorita, navega a `UI-08` o inicia baja (CU-10, Admin).    | Bloquea la baja si existen facturas impagadas; conserva el histórico.   |
| Datos generales (CU-11)        | Razón social, NIF, domicilio, país, etiqueta | Edición en línea de datos fiscales y etiqueta de estado (FR-45).| Valida campos obligatorios, formato NIF y unicidad.                     |
| Personas de contacto (CU-06)   | Nombre, email y rol                       | Añadir, editar o eliminar contactos mediante modal.               | Impide eliminar el último contacto; valida formato de email.            |
| Parámetros de facturación (CU-07) | Importe recurrente, adicional y frecuencia | Edición mediante modal (solo Administrador/Superadmin).       | Valida importes positivos y datos fiscales (FR-46); si varía > 30 % crea solicitud en `UI-12` (FR-09). |
| Promoción (CU-08)              | Descuento (%) o prueba gratuita y fecha   | Aplicar, cambiar o retirar promoción.                             | Valida porcentaje entero (1–100) y fecha posterior a hoy.               |
| Plantilla de email (CU-18)     | Idioma (es/en), asunto y cuerpo           | Personaliza los correos de facturación con variables (FR-21).     | Confirma el guardado para futuros envíos.                               |
| Incidencias y Facturas         | Listado y formulario de nueva incidencia  | Abre `UI-10` o `UI-07`; crea incidencias con `@menciones` (FR-24).| Genera notificación automática en `UI-11` al mencionar empleados.       |

| Situación                                     | Respuesta de la interfaz                                          | Destino o recuperación |
| --------------------------------------------- | ----------------------------------------------------------------- | ---------------------- |
| Guardado de datos / contacto / promoción      | Se actualizan los datos y se muestra notificación de éxito.       | UI-04                  |
| Cambio de importe recurrente superior al 30 % | Se crea una solicitud pendiente de validación (FR-09).            | UI-04 (aviso a UI-12)  |
| Intento de baja con facturas impagadas        | Se muestra modal indicando las facturas que impiden la baja.      | UI-04                  |
| Confirmación de baja sin impagos              | La empresa pasa a Inactiva conservando sus facturas.              | UI-03                  |

### UI-05 — Alta de empresa

- **Actor(es):** Administrador y Superadministrador.
- **Requisitos y casos de uso:** FR-06, FR-10, FR-65, CU-04 y CU-05.
- **Acceso:** Desde los botones «+ Registrar empresa» o «Importar CSV» en `UI-03`.
- **Objetivo:** Registrar manualmente una empresa generando su factura inicial prorrateada, o importar múltiples clientes mediante CSV.

**Boceto:** [Alta de empresa](../prototipos/UI-05.png).

| Elemento de interfaz      | Datos mostrados/introducidos                  | Acción o comportamiento                                       | Validación / feedback                                                |
| ------------------------- | --------------------------------------------- | ------------------------------------------------------------- | -------------------------------------------------------------------- |
| Pestaña Alta manual (CU-04)| Datos fiscales, moneda, cuota, contacto, responsable | Registra la empresa y genera factura prorrateada (FR-65).| Marca en rojo campos vacíos o inválidos; detecta NIF duplicado.      |
| Modal de reactivación     | Empresa previamente dada de baja              | Ofrece reactivar el registro si el NIF ya existía inactivo.   | Evita duplicar empresas históricas (CU-04 alt. 3a).                  |
| Pestaña Importar CSV (CU-05)| Selector de archivo `.csv` y botón de ejemplo | Analiza las filas y muestra tabla de vista previa (FR-10).  | Rechaza archivos que no tengan extensión `.csv` (CU-05 E1).          |
| Tabla de vista previa CSV | Filas con estado (correcta, aviso, error)     | Permite seleccionar filas válidas o con avisos menores.       | Bloquea filas con errores graves (rojo); importa con etiqueta «Prospecto importado». |

| Situación                          | Respuesta de la interfaz                                          | Destino o recuperación |
| ---------------------------------- | ----------------------------------------------------------------- | ---------------------- |
| Alta manual correcta               | Se crea la empresa y su primera factura prorrateada (FR-65).      | UI-04                  |
| NIF perteneciente a empresa activa | Se muestra error y se resalta el campo NIF (CU-04 3b).            | UI-05                  |
| NIF de empresa dada de baja        | Se abre modal ofreciendo reactivar el registro (CU-04 alt. 3a).   | UI-04 (si reactiva)    |
| Importación CSV confirmada         | Se crean las empresas seleccionadas y se notifica el resultado.   | UI-03                  |

### UI-06 — Facturación

- **Actor(es):** Usuarios autenticados (según empresas asignadas).
- **Requisitos y casos de uso:** CU-13, CU-14, CU-15 y CU-16.
- **Acceso:** Desde el menú lateral («Facturación») o desde el KPI de impagadas en `UI-02`.
- **Objetivo:** Consultar, filtrar y gestionar el listado completo de facturas recurrentes y adicionales.

**Boceto:** [UI-06 — Facturación](../prototipos/UI-06.png).

| Elemento de interfaz   | Datos mostrados/introducidos                     | Acción o comportamiento                                 | Validación / feedback                                      |
| ---------------------- | ------------------------------------------------ | ------------------------------------------------------- | ---------------------------------------------------------- |
| Botón «+ Factura adicional» | Acceso a `UI-08`                            | Abre el formulario de creación de factura puntual.      | Disponible para usuarios autenticados.                     |
| Barra de filtros (CU-14)| Búsqueda, Estado, Tipo, Fechas desde/hasta, Pausadas | Filtra el listado dinámicamente.                   | Valida que la fecha «desde» no sea posterior a «hasta».    |
| Resumen de resultados  | Número de facturas y total convertido a EUR      | Actualiza el sumatorio según los filtros activos.       | Permite comprobar el volumen filtrado al instante.         |
| Tabla de facturas      | ID, empresa, importe, vencimiento, estado y acciones | Abre `UI-07`, pausa/reanuda avisos o condona deuda. | Condonar solo visible para Superadministrador.             |

| Situación                       | Respuesta de la interfaz                                    | Destino o recuperación |
| ------------------------------- | ----------------------------------------------------------- | ---------------------- |
| Selección de factura            | Se abre el detalle completo de la factura.                  | UI-07                  |
| Rango de fechas incoherente     | Se muestra mensaje de error en lugar de la tabla.           | UI-06                  |
| Filtros sin coincidencias       | Se informa de que no hay facturas con esos criterios.       | UI-06                  |

### UI-07 — Detalle de factura

- **Actor(es):** Usuarios autenticados (según empresas asignadas).
- **Requisitos y casos de uso:** FR-03, FR-38, CU-13, CU-15 y CU-16.
- **Acceso:** Al seleccionar una factura en `UI-02`, `UI-04`, `UI-06`, `UI-09`, `UI-13` o tras emitir una en `UI-08`.
- **Objetivo:** Consultar el desglose y estado de una factura, descargar su PDF y ejecutar acciones de seguimiento o condonación.

**Boceto:** [Detalle de factura](../prototipos/UI-07.png).

| Elemento de interfaz       | Datos mostrados/introducidos          | Acción o comportamiento                                      | Validación / feedback                                             |
| -------------------------- | ------------------------------------- | ------------------------------------------------------------ | ----------------------------------------------------------------- |
| Cabecera y acciones        | ID, estado, empresa, PDF, Pausar, Condonar | Descarga PDF (CU-13), pausa avisos (CU-15) o condona (CU-16).| En caso de fallo de PDF muestra código de incidencia `ERR-PDF-XXXX` (FR-38). |
| Modal de condonación (CU-16)| Justificación obligatoria            | Cambia el estado a «Condonada» sin marcarla como «Pagada» (FR-03). | Exclusivo de Superadmin; exige justificación para auditoría.  |
| Tabla de conceptos         | Descripción e importe por línea       | Muestra el desglose y el importe total en su moneda.         | Solo lectura.                                                     |
| Pagos recibidos e Información | Pagos asociados, fechas, adjuntos, nota | Muestra trazabilidad de cobros y estado de recordatorios. | Diferencia claramente el estado de la factura del estado de avisos. |

| Situación                          | Respuesta de la interfaz                                        | Destino o recuperación |
| ---------------------------------- | --------------------------------------------------------------- | ---------------------- |
| Descarga de PDF correcta           | Se inicia la descarga y se registra en el historial.            | UI-07                  |
| Error al generar el PDF            | Se muestra aviso de error con código de incidencia (FR-38).     | UI-07                  |
| Condonación confirmada             | La factura pasa a estado «Condonada» y se detienen avisos.      | UI-07                  |

### UI-08 — Nueva factura adicional

- **Actor(es):** Usuarios autenticados.
- **Requisitos y casos de uso:** FR-62 y CU-12.
- **Acceso:** Desde `UI-02`, `UI-04` (preseleccionando la empresa) o `UI-06`.
- **Objetivo:** Emitir una factura puntual adicional o programarla para el siguiente ciclo mensual.

**Boceto:** [Nueva factura adicional](../prototipos/UI-08.png).

| Elemento de interfaz        | Datos mostrados/introducidos       | Acción o comportamiento                                  | Validación / feedback                                           |
| --------------------------- | ---------------------------------- | -------------------------------------------------------- | --------------------------------------------------------------- |
| Aviso de borrador (FR-62)   | Borrador recuperado                | Conserva los datos introducidos si se salió sin terminar.| Muestra banner informativo al recuperar el borrador.            |
| Selector de empresa cliente | Empresas activas asignadas         | Selecciona el destinatario y actualiza la moneda.        | Campo obligatorio.                                              |
| Líneas de conceptos         | Descripción e importe              | Permite añadir o quitar conceptos y calcula el total.    | Exige descripción e importe mayor que 0 en cada línea.          |
| Archivos adjuntos           | Ficheros adjuntos                  | Asocia documentos justificativos a la factura.           | Muestra los nombres de los archivos seleccionados.              |
| Botones de emisión          | Cancelar, Mes próximo, Emitir ahora| Descarta borrador, guarda como programada o emite ya.    | Muestra error si faltan datos obligatorios.                     |

| Situación                          | Respuesta de la interfaz                                        | Destino o recuperación |
| ---------------------------------- | --------------------------------------------------------------- | ---------------------- |
| Emitir y enviar ahora              | Crea la factura como «Impagada» y notifica el envío.            | UI-07                  |
| Emitir con la factura del mes próximo | Guarda la factura en estado programado/borrador.             | UI-06                  |
| Cancelación                        | Descarta el borrador y vuelve al listado.                       | UI-06                  |

### UI-09 — Pagos / Conciliación

- **Actor(es):** Usuarios autenticados (los pagos sin factura identificada solo son visibles para Administrador y Superadministrador).
- **Requisitos y casos de uso:** FR-64 y CU-20.
- **Acceso:** Desde el menú lateral («Pagos / Conciliación»), desde `UI-02` (Avisos) o desde `UI-11`.
- **Objetivo:** Consultar el resultado de la sincronización automática con el sistema de pagos externo y detectar pagos con discrepancias.

**Boceto:** [Pagos y conciliación](../prototipos/UI-09.png).

| Elemento de interfaz     | Datos mostrados/introducidos                        | Acción o comportamiento                              | Validación / feedback                                   |
| ------------------------ | --------------------------------------------------- | ---------------------------------------------------- | ------------------------------------------------------- |
| Banner de sincronización | Hora de última sincronización y pagos por revisar   | Informa del estado de la conciliación automática.    | Resalta el número de pagos pendientes de revisión.      |
| Filtros de estado        | Todos, Confirmado, Requiere conciliación, No identificada | Filtra la tabla de pagos recibidos.             | Actualiza el listado al instante.                       |
| Tabla de pagos           | ID pago, fecha, referencia, recibido, facturado, estado, detalle | Permite abrir la factura asociada (`UI-07`). | Diferencia visualmente pagos confirmados y discrepancias (FR-64). |

| Situación                     | Respuesta de la interfaz                                 | Destino o recuperación |
| ----------------------------- | -------------------------------------------------------- | ---------------------- |
| Selección de pago asociado    | Se abre el detalle de la factura vinculada.              | UI-07                  |
| Filtro sin resultados         | Se muestra mensaje de tabla vacía.                       | UI-09                  |

### UI-10 — Incidencias

- **Actor(es):** Usuarios autenticados (según empresas asignadas).
- **Requisitos y casos de uso:** FR-23, FR-24, CU-21 y CU-22.
- **Acceso:** Desde el menú lateral («Incidencias»), desde `UI-02`, `UI-04` o `UI-11`.
- **Objetivo:** Hacer seguimiento de incidencias y comentarios, actualizar su estado y comunicarse internamente.

**Boceto:** [Incidencias](../prototipos/UI-10.png).

| Elemento de interfaz       | Datos mostrados/introducidos                  | Acción o comportamiento                                   | Validación / feedback                                           |
| -------------------------- | --------------------------------------------- | --------------------------------------------------------- | --------------------------------------------------------------- |
| Panel izquierdo (maestro)  | Filtros (Pendientes, Abierta, En proceso, Solucionada, Todas) | Selecciona la incidencia a mostrar en el detalle. | Muestra estado, empresa y prioridad de cada elemento.           |
| Selector de estado (FR-23) | Abierta, En proceso, Solucionada              | Actualiza el estado de la incidencia y lo registra.       | Confirmación inmediata y registro en historial.                 |
| Hilo de comentarios        | Autor, fecha, texto y etiqueta de nota        | Muestra comentarios y resalta `@menciones` (FR-24).       | Las notas administrativas solo se muestran a Admin/Superadmin.  |
| Formulario de comentario   | Texto y checkbox «Nota administrativa»        | Añade un comentario y notifica a los usuarios mencionados.| Valida que el comentario no esté vacío.                         |

| Situación                    | Respuesta de la interfaz                                      | Destino o recuperación |
| ---------------------------- | ------------------------------------------------------------- | ---------------------- |
| Nuevo comentario con mención | Se añade al hilo y se genera una notificación en `UI-11`.     | UI-10                  |
| Envío de comentario vacío    | Se muestra mensaje de error solicitando texto.                | UI-10                  |

### UI-11 — Notificaciones internas

- **Actor(es):** Usuarios autenticados.
- **Requisitos y casos de uso:** FR-19 y CU-23.
- **Acceso:** Panel desplegable accesible desde el icono de campana en la barra superior de cualquier pantalla.
- **Objetivo:** Consultar avisos internos (menciones, rebotes, aprobaciones, pagos erróneos) y marcarlos como leídos o resueltos.

**Boceto:** [Notificaciones internas](../prototipos/UI-11.png).

| Elemento de interfaz   | Datos mostrados/introducidos             | Acción o comportamiento                                | Validación / feedback                                    |
| ---------------------- | ---------------------------------------- | ------------------------------------------------------ | -------------------------------------------------------- |
| Botón campana          | Contador de notificaciones pendientes    | Abre o cierra el panel desplegable.                    | Oculta el contador si no quedan pendientes.              |
| Filtros y «Marcar todas»| Pendientes, Leídas, Resueltas, Todas    | Filtra los avisos o marca todas las pendientes como leídas. | Actualiza el contador al instante.                  |
| Acciones por aviso     | Abrir, Marcar leída, Resolver            | Navega a la pantalla asociada o cambia el estado.      | Al abrir, pasa automáticamente de Pendiente a Leída.     |

| Situación                    | Respuesta de la interfaz                              | Destino o recuperación        |
| ---------------------------- | ----------------------------------------------------- | ----------------------------- |
| Pulsar «Abrir» en un aviso   | Marca como leída y navega al contexto del aviso.      | UI-09, UI-10 o UI-12          |
| Sin avisos en el filtro      | Muestra mensaje informativo en el desplegable.        | UI-11                         |

### UI-12 — Aprobaciones

- **Actor(es):** Usuarios autenticados (Responsable y Administrador ven sus propias solicitudes; Superadministrador ve todas y puede revisarlas).
- **Requisitos y casos de uso:** FR-09, FR-47 y CU-09.
- **Acceso:** Desde el menú lateral («Aprobaciones»), desde `UI-02` o desde `UI-11`.
- **Objetivo:** Gestionar las solicitudes de cambios de facturación de gran tamaño (> 30 %).

**Boceto:** [Aprobaciones](../prototipos/UI-12.png).

| Elemento de interfaz  | Datos mostrados/introducidos                     | Acción o comportamiento                               | Validación / feedback                                     |
| --------------------- | ------------------------------------------------ | ----------------------------------------------------- | --------------------------------------------------------- |
| Aviso de permisos     | Mensaje informativo para roles no Superadmin     | Explica que solo el Superadmin puede aprobar/rechazar.| Visible para Responsable y Administrador.                 |
| Tabla de solicitudes  | ID, empresa, cambio actual/propuesto, %, solicitante, estado | Muestra el historial y comentarios de resolución. | Botón «Revisar» visible solo para Superadmin en pendientes. |

| Situación                          | Respuesta de la interfaz                                   | Destino o recuperación |
| ---------------------------------- | ---------------------------------------------------------- | ---------------------- |
| Superadmin pulsa «Revisar»         | Abre la ficha de la empresa con el banner de aprobación.   | UI-04                  |
| Sin solicitudes visibles           | Muestra mensaje informativo en la tabla.                   | UI-12                  |

### UI-13 — Informes financieros

- **Actor(es):** Administrador y Superadministrador (cierre de periodo exclusivo de Superadministrador).
- **Requisitos y casos de uso:** FR-11, FR-43, FR-51, FR-58, CU-24, CU-19 y CU-17.
- **Acceso:** Desde el menú lateral («Informes financieros») o desde el enlace del objetivo en `UI-02`.
- **Objetivo:** Obtener informes financieros filtrables con conversión de moneda, configurar objetivos de recaudación y cerrar periodos económicos.

**Boceto:** [Informes financieros](../prototipos/UI-13.png).

| Elemento de interfaz         | Datos mostrados/introducidos                     | Acción o comportamiento                                      | Validación / feedback                                                |
| ---------------------------- | ------------------------------------------------ | ------------------------------------------------------------ | -------------------------------------------------------------------- |
| Botón «Configurar objetivo»  | Modal con tipo (Mensual/Anual) e importe EUR     | Actualiza el objetivo y guarda el anterior en historial (FR-43). | Valida importe mayor que 0.                                      |
| Botón «Cerrar periodo»       | Modal con periodo abierto y formato (PDF/CSV/XLSX) | Cierra el periodo (FR-51) y genera paquete para gestoría. | Solo Superadmin; impide cerrar si hay facturas impagadas en el periodo. |
| Panel de filtros (FR-11)     | Periodo, Cliente, Responsable, País, Estado, Tipo, Moneda | Recalcula totales y filtra la tabla de detalle.    | Muestra los tipos de cambio aplicados.                               |
| Tarjetas y tabla de detalle  | Facturado, Cobrado, Impagado, Condonado          | Muestra importe original y convertido por separado (FR-58).  | Permite abrir cualquier factura en `UI-07`.                          |
| Bloques Objetivo y Periodos  | Historial de objetivos y estado de periodos      | Consulta rápida de periodos Abiertos y Cerrados.             | Indica la restricción de cierre a roles no Superadmin.               |

| Situación                                  | Respuesta de la interfaz                                      | Destino o recuperación |
| ------------------------------------------ | ------------------------------------------------------------- | ---------------------- |
| Cierre de periodo sin facturas pendientes  | Cierra el periodo, genera el paquete y ofrece enviarlo.       | UI-13                  |
| Intento de cierre con facturas impagadas   | Muestra error detallando las facturas pendientes.             | UI-13 (modal)          |

### UI-14 — Administración del sistema

- **Actor(es):** Administrador (solo pestaña de Permisos) y Superadministrador (todas las pestañas).
- **Requisitos y casos de uso:** FR-01, FR-02, FR-04, FR-07, FR-34, FR-63, CU-02, CU-25, CU-26, CU-27 y CU-28.
- **Acceso:** Desde el menú lateral («Administración»).
- **Objetivo:** Centralizar la gestión de permisos, auditoría, copias de seguridad, tabla de precios y salud del sistema.

**Boceto:** [Administración del sistema](../prototipos/UI-14.png).

| Elemento de interfaz         | Datos mostrados/introducidos                    | Acción o comportamiento                                        | Validación / feedback                                                |
| ---------------------------- | ----------------------------------------------- | -------------------------------------------------------------- | -------------------------------------------------------------------- |
| Pestaña Permisos (CU-02)     | Empleado Responsable y checkboxes de empresas   | Asigna o retira acceso a empresas clientes (FR-07).            | Registra el cambio en el historial; permite cancelar sin guardar.    |
| Pestaña Historial y copias (CU-25/28) | Filtros, tabla de auditoría y copias (FR-34) | Filtra registros, genera/descarga copias y revierte acciones. | Valida rango de fechas (CU-25 E2); impide revertir acciones bloqueadas legalmente (FR-63). |
| Pestaña Tabla de precios (CU-26) | Rangos de consultas y precio mensual (€)    | Añade, edita o elimina rangos de tarifas (FR-04).              | Valida formato numérico y ausencia de solapamientos (CU-26 E3); pide confirmación. |
| Pestaña Estado del sistema (CU-27) | CPU, memoria, latencia, cola, uptime, última copia | Consulta métricas técnicas y botón «Actualizar métricas». | Resalta en rojo las métricas que superan el umbral de advertencia.   |

| Situación                                     | Respuesta de la interfaz                                        | Destino o recuperación |
| --------------------------------------------- | --------------------------------------------------------------- | ---------------------- |
| Reversión de acción permitida                 | Restaura el estado anterior y registra la reversión.            | UI-14                  |
| Reversión bloqueada por motivos legales       | Muestra error en el modal explicando la restricción (FR-63).    | UI-14 (modal)          |
| Solapamiento en tabla de precios              | Muestra error indicando los rangos en conflicto (CU-26 E3).     | UI-14                  |

## 5. Decisiones de usabilidad y accesibilidad

Teniendo en cuenta que el objetivo de nuestra aplicación es facilitar el trabajo a los empleados de TurbineH, el diseño se ha orientado a minimizar pasos, prevenir errores y mantener claridad visual en todas las pantallas (`UI-01` a `UI-14`), alineándose con los requisitos NFR-09, NFR-11, NFR-13, NFR-21, NFR-27 y NFR-28.

| Principio                         | Decisión concreta                                                                                                                                      | Pantalla(s)       |
| --------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------ | ----------------- |
| Consistencia y estándares         | Uso uniforme de paleta (índigo/pizarra y colores semánticos para estados), tipografía Inter, cabecera fija y patrones comunes de tablas y modales.     | Todas             |
| Visibilidad del estado y feedback | Etiquetas diferenciadas por estado (Pagada, Impagada, Condonada, Avisos pausados), avisos emergentes (*toasts*) y contadores en menú y notificaciones. | Todas             |
| Prevención de errores             | Validación de dominio `@turbineh.com`, bloqueo tras 5 intentos, confirmación en bajas/condonaciones/precios y bloqueo de baja con facturas impagadas.  | UI-01, UI-04, UI-05, UI-07, UI-13, UI-14 |
| Recuperación ante interrupciones  | Conservación automática de borrador en la creación de facturas adicionales (FR-62) y reversión de acciones permitidas desde auditoría (CU-28).         | UI-08, UI-14      |
| Eficiencia y simplicidad          | Menú lateral con máximo 2 niveles (NFR-28), filtros en tiempo real, empresas favoritas/recientes y acceso directo desde avisos y notificaciones.       | UI-02 a UI-14     |
| Accesibilidad y diseño adaptativo | Contraste claro, atributos `aria-label` y `role="alert"`, diseño responsivo con menú lateral plegable en pantallas pequeñas y tablas con scroll horizontal. | Todas          |

## 6. Coherencia con el diseño del sistema

Para el diseño de las interfaces nos basamos en los casos de uso y diagramas realizados anteriormente, asegurando que cada acción disponible en el prototipo se corresponde con operaciones y requisitos del sistema.

| Caso de uso | Pantalla y acción                              | Componente / operación del diseño                  | Requisito       |
| ----------- | ---------------------------------------------- | -------------------------------------------------- | --------------- |
| CU-01       | UI-01 / Iniciar sesión y validar dominio       | `AutenticacionManager.iniciarSesion()` / `validarDominioCorporativo()` | FR-14, NFR-18 |
| CU-01       | UI-02 / Cerrar sesión (o por inactividad)      | `AutenticacionManager.cerrarSesion()`              | FR-14, NFR-17   |
| CU-02       | UI-14 / Asignar empresas a empleados           | `GestorPermisos.actualizarPermisos()`              | FR-07           |
| CU-04       | UI-05 / Alta manual y factura prorrateada      | `GestorClientes.registrarEmpresa()` / `Facturador.generarProrrateo()` | FR-06, FR-65 |
| CU-05       | UI-05 / Importar empresas desde CSV            | `ImportadorCSV.validarEImportar()`                 | FR-10           |
| CU-06       | UI-04 / Gestionar personas de contacto         | `EmpresaCliente.gestionarContactos()`              | FR-06           |
| CU-07       | UI-04 / Editar parámetros de facturación       | `Suscripcion.actualizarParametros()`               | FR-09, FR-46    |
| CU-08       | UI-04 / Aplicar descuento o prueba gratuita    | `Suscripcion.aplicarPromocion()`                   | FR-09           |
| CU-09       | UI-12 y UI-04 / Validar cambio de gran tamaño  | `GestorAprobaciones.resolverSolicitud()`           | FR-09, FR-47    |
| CU-10       | UI-04 / Dar de baja una empresa cliente        | `GestorClientes.darDeBaja()`                       | FR-08           |
| CU-11       | UI-03 y UI-04 / Consultar y editar empresas    | `GestorClientes.editarDatosFiscales()`             | FR-45           |
| CU-12       | UI-08 / Crear factura adicional                | `Facturador.crearFacturaAdicional()`               | FR-62           |
| CU-13       | UI-06 y UI-07 / Consultar y descargar factura  | `Facturador.generarPDF()`                          | FR-38           |
| CU-14       | UI-02 y UI-06 / Filtrar facturas               | `Facturador.filtrarFacturas()`                     | FR-16           |
| CU-15       | UI-02, UI-06 y UI-07 / Pausar/reanudar avisos  | `GestorRecordatorios.alternarPausa()`              | FR-29           |
| CU-16       | UI-02, UI-06 y UI-07 / Condonar deuda          | `Factura.condonarDeuda()`                          | FR-03           |
| CU-17       | UI-13 / Cerrar periodo y exportar paquete      | `PeriodoEconomico.cerrarYExportar()`               | FR-51           |
| CU-18       | UI-04 / Configurar plantilla de email          | `EmpresaCliente.actualizarPlantillaEmail()`        | FR-21           |
| CU-19       | UI-02 y UI-13 / Configurar y ver objetivo      | `PeriodoEconomico.calcularProgresoObjetivo()`      | FR-43           |
| CU-20       | UI-09 / Consultar conciliación de pagos        | `ConciliadorPagos.consultarSincronizacion()`       | FR-64           |
| CU-21       | UI-02 y UI-10 / Consultar panel e incidencias  | `PeriodoEconomico.calcularTotales()` / `GestorIncidencias.listar()` | FR-36, NFR-13 |
| CU-22       | UI-04 y UI-10 / Crear y comentar incidencias   | `GestorIncidencias.crearYComentar()`               | FR-23, FR-24    |
| CU-23       | UI-11 / Gestionar notificaciones internas      | `GestorNotificaciones.actualizarEstado()`          | FR-19           |
| CU-24       | UI-13 / Consultar y filtrar informes           | `GeneradorInformes.generarInforme()`               | FR-11, FR-58    |
| CU-25       | UI-14 / Consultar historial y copias           | `Auditor.consultarHistorial()` / `GestorBackups.generar()` | FR-01, FR-02, FR-34 |
| CU-26       | UI-14 / Editar tabla de precios recurrentes    | `Tarifario.actualizarRangos()`                     | FR-04           |
| CU-27       | UI-14 / Consultar estado del sistema           | `MonitorSistema.obtenerMetricas()`                 | NFR-27          |
| CU-28       | UI-14 / Revertir acciones previas              | `Auditor.revertirAccion()`                         | FR-63           |

Es importante considerar que estas operaciones pertenecen al diseño del sistema y que el prototipo únicamente simula la interacción del usuario en el navegador, por lo que no implica que exista persistencia real en servidor.

## 7. Revisión del diseño

Durante la elaboración del diseño surgieron varias dificultades que obligaron a tomar decisiones sobre la organización de las pantallas y la navegación. No se trata de una evaluación con usuarios. Se recogen a continuación:

| ID | Problema detectado | Afecta a | Cambio realizado | Estado |
| --- | --- | --- | --- | --- |
| R-01 | Teníamos 28 casos de uso y hacer una pantalla para cada uno obligaba al usuario a navegar demasiado. | Todas las pantallas | Se agruparon las operaciones relacionadas en 14 pantallas, usando pestañas y ventanas emergentes. | Resuelto |
| R-02 | Un único diagrama de navegación con todas las pantallas resultaba difícil de leer. | Sección 3 | Se dividió en siete diagramas: uno general y seis por módulos. | Resuelto |
| R-03 | Las pantallas debían servir para tres roles con permisos distintos. | Todas las pantallas | Se mantuvieron pantallas comunes, mostrando u ocultando secciones y acciones según el rol. | Resuelto |
| R-04 | El CU-15 describe la pausa como un estado de la factura, pero una factura pausada sigue estando impagada. | UI-02, UI-06, UI-07 | Se separaron ambos conceptos: la factura mantiene su estado y se añade la etiqueta «Avisos pausados». | Resuelto |
| R-05 | La validación de cambios grandes necesitaba una bandeja de solicitudes (FR-47) y también el contexto de la empresa (CU-09). | UI-04, UI-12 | Se creó la bandeja en `UI-12` y la revisión se realiza en la ficha de la empresa (`UI-04`). | Resuelto |
| R-06 | Las incidencias se crean desde una empresa, pero también hay que hacer seguimiento de todas ellas. | UI-04, UI-10 | La creación se hace en `UI-04` y el seguimiento en `UI-10`. | Resuelto |
| R-07 | Las notificaciones debían poder consultarse sin abandonar la tarea en curso. | UI-11 | En lugar de una página aparte, se usó un panel desplegable en la barra superior. | Resuelto |
| R-08 | La sincronización de pagos (CU-20) es automática y la realiza un sistema externo. | UI-09 | La pantalla se limita a mostrar los resultados y destacar los pagos que requieren revisión. | Resuelto |

**Limitaciones conocidas del prototipo:** los datos se guardan solo en memoria y se reinician al recargar la página; el inicio de sesión, la descarga de PDF, la exportación de paquetes y el envío de correos son simulados.
