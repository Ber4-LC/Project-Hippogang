# Diseño de la interfaz gráfica

**Equipo:** Hippogang · **Versión:** 0.2

## 1. Contexto de uso

TurbineH es una empresa que ofrece servicios de su inteligencia artificial "Brain" mediante suscripciones. Nuestra aplicación busca facilitar la gestión económica de la empresa a medida que aumenta su número de clientes.

Por tanto, el objetivo de la interfaz gráfica es permitir a los empleados de TurbineH gestionar de forma cómoda y sencilla las empresas clientes, sus suscripciones, facturas, cobros e incidencias.

Es importante considerar que nuestra aplicación está diseñada únicamente para el uso interno de TurbineH, por lo que las empresas clientes no tendrán acceso a esta.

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

- [Requisitos](../Requisitos.md).
- [Especificación de los casos de uso](../casos-uso-especificación.md).
- [Diagrama de clases](../diagrama-de-clases.pu).
- [Diagramas de secuencia](../Diagramas%20de%20Secuencia/).

## 2. Catálogo de pantallas

En la siguiente tabla se recogen las pantallas de nuestra aplicación, los actores que pueden acceder a ellas y los casos de uso que permiten llevar a cabo.

No es necesario disponer de una pantalla diferente para cada caso de uso, puesto que desde una misma pantalla se pueden realizar varias operaciones relacionadas entre sí.

| ID    | Pantalla                   | Actor                              | Caso(s) de uso                           | Objetivo                                                                  | Boceto                     |
| ----- | -------------------------- | ---------------------------------- | ---------------------------------------- | ------------------------------------------------------------------------- | -------------------------- |
| UI-01 | Inicio de sesión           | Todos                              | CU-01                                    | Permitir al empleado acceder a la aplicación con sus credenciales.        | [Prototipo](TurbineH.html) |
| UI-02 | Panel de control           | Todos                              | CU-19, CU-21                             | Consultar información general sobre facturas, cobros y objetivos.         | [Prototipo](TurbineH.html) |
| UI-03 | Listado de empresas        | Todos                              | CU-04, CU-05, CU-11                      | Consultar y buscar empresas clientes y acceder a su ficha o registro.     | [Prototipo](TurbineH.html) |
| UI-04 | Detalle de empresa         | Todos                              | CU-06, CU-07, CU-08, CU-10, CU-11, CU-18 | Consultar y gestionar los datos de una empresa cliente.                   | [Prototipo](TurbineH.html) |
| UI-05 | Alta de empresa            | Administrador y Superadministrador | CU-04, CU-05                             | Registrar empresas manualmente o mediante CSV.                            | [Prototipo](TurbineH.html) |
| UI-06 | Facturación                | Todos                              | CU-13, CU-14                             | Consultar, filtrar y descargar facturas.                                  | [Prototipo](TurbineH.html) |
| UI-07 | Detalle de factura         | Todos                              | CU-13, CU-15, CU-16                      | Consultar una factura y gestionar recordatorios o condonación.            | [Prototipo](TurbineH.html) |
| UI-08 | Crear factura adicional    | Todos                              | CU-12                                    | Crear cargos adicionales a la facturación recurrente.                     | [Prototipo](TurbineH.html) |
| UI-09 | Pagos y conciliación       | Todos                              | CU-20                                    | Consultar pagos y discrepancias de facturación.                           | [Prototipo](TurbineH.html) |
| UI-10 | Incidencias y comentarios  | Todos                              | CU-22                                    | Registrar y seguir incidencias y comentarios internos.                    | [Prototipo](TurbineH.html) |
| UI-11 | Notificaciones             | Todos                              | CU-23                                    | Consultar y gestionar avisos internos.                                    | [Prototipo](TurbineH.html) |
| UI-12 | Aprobaciones pendientes    | Todos                              | CU-09                                    | Consultar solicitudes y resolverlas según permisos.                       | [Prototipo](TurbineH.html) |
| UI-13 | Informes financieros       | Administrador y Superadministrador | CU-17, CU-19, CU-24                      | Consultar informes, objetivos y periodos económicos.                      | [Prototipo](TurbineH.html) |
| UI-14 | Administración del sistema | Administrador y Superadministrador | CU-02, CU-25, CU-26, CU-27, CU-28        | Gestionar permisos y consultar o modificar la configuración según el rol. | [Prototipo](TurbineH.html) |

«Todos» comprende los tres roles, siempre teniendo en cuenta los permisos de cada usuario.

Es importante anotar que el CU-03, correspondiente a la consulta de información mediante la API, no necesita una pantalla propia. De igual manera, los procesos automáticos no necesitan una pantalla desde la cual ejecutarse, aunque sus resultados sí podrán consultarse desde la aplicación.

## 3. Modelo de navegación

Mediante el diagrama de navegación queremos representar cómo se relacionan las distintas pantallas de nuestra aplicación y qué acciones debe realizar el usuario para acceder a ellas.

Tendremos en cuenta el rol del usuario, puesto que no todos los empleados podrán acceder a las mismas pantallas ni realizar las mismas operaciones.

También se tendrán en cuenta los flujos alternativos y de excepción definidos en los casos de uso, como pueden ser la cancelación de una operación o la introducción de datos incorrectos.

Tras iniciar sesión (UI-01), el usuario accede al panel de control (UI-02). Desde el menú lateral puede acceder a empresas, facturación, pagos, incidencias y aprobaciones. Los administradores también disponen de informes y administración. Desde el listado de empresas se accede a la ficha y al alta, y desde facturación al detalle y a la creación de facturas adicionales. Las notificaciones se consultan desde la barra superior. Al cerrar sesión se vuelve a UI-01.

**Pendiente:** exportar el diagrama de navegación e incluir los retornos y excepciones.

<!--
![Diagrama de navegación](diagrama-navegacion.svg)
[Fuente del diagrama de navegación](diagrama-navegacion.pu)
-->

## 4. Especificación de pantallas

### UI-01 — Inicio de sesión

- **Actor(es):** Empleado/Responsable, Administrador y Superadministrador.
- **Requisitos y casos de uso:** FR-14, NFR-17, NFR-18 y CU-01.
- **Acceso:** El usuario accede a la aplicación sin haber iniciado sesión.
- **Objetivo:** Autenticar al empleado y habilitarle las funcionalidades correspondientes a su rol.

**Boceto:** [Prototipo HTML](TurbineH.html).

<!--
![Inicio de sesión](capturas/UI-01.png)
-->

| Elemento de interfaz        | Datos mostrados/introducidos | Acción o comportamiento                     | Validación / feedback                                |
| --------------------------- | ---------------------------- | ------------------------------------------- | ---------------------------------------------------- |
| Campo de correo electrónico | Correo corporativo           | El usuario introduce su correo electrónico. | Se comprueba que pertenece al dominio @turbineh.com. |
| Campo de contraseña         | Contraseña                   | El usuario introduce su contraseña.         | Se comprueba la validez de las credenciales.         |
| Botón de inicio de sesión   | Credenciales introducidas    | Se solicita el inicio de sesión.            | Se permite o deniega el acceso.                      |
| Mensaje de error            | Motivo del fallo             | Se informa al usuario del error producido.  | El usuario puede corregir los datos introducidos.    |

| Situación                            | Respuesta de la interfaz                                       | Destino o recuperación                            |
| ------------------------------------ | -------------------------------------------------------------- | ------------------------------------------------- |
| Inicio de sesión correcto            | Se muestra la vista correspondiente al rol del usuario.        | UI-02                                             |
| Credenciales incorrectas             | Se informa al usuario de que las credenciales no son válidas.  | UI-01                                             |
| Correo no corporativo                | Se indica que el correo no pertenece al dominio de la empresa. | El usuario debe corregir el correo.               |
| Cinco intentos fallidos consecutivos | Se impide temporalmente realizar nuevos intentos.              | El usuario debe esperar para volver a intentarlo. |
| Sesión finalizada por inactividad    | Se solicita al usuario que vuelva a iniciar sesión.            | UI-01                                             |

Cabe destacar que el inicio de sesión del prototipo es simulado, puesto que este no está conectado al sistema de autenticación de la aplicación.

### UI-02 — Panel de control

- **Actor(es):** Usuarios que han iniciado sesión, según su rol y permisos.
- **Requisitos y casos de uso:** FR-36, FR-43, NFR-13, NFR-27, NFR-28, CU-21 y CU-19.
- **Acceso:** El usuario ha iniciado sesión correctamente (UI-01).
- **Objetivo:** Permitir al usuario consultar información general sobre el estado económico de la empresa y las operaciones pendientes.

**Boceto:** [Prototipo HTML](TurbineH.html).

<!--
![Panel de control](capturas/UI-02.png)
-->

| Elemento de interfaz                 | Datos mostrados/introducidos       | Acción o comportamiento                                                          | Validación / feedback                                                |
| ------------------------------------ | ---------------------------------- | -------------------------------------------------------------------------------- | -------------------------------------------------------------------- |
| Menú lateral                         | Secciones de la aplicación         | El usuario selecciona la sección a la que quiere acceder.                        | Pendiente de completar la navegación según los permisos del usuario. |
| Indicadores económicos               | Datos de facturación y recaudación | El usuario consulta el estado económico.                                         | Se deberá poder consultar el origen de las cifras mostradas.         |
| Progreso del objetivo de recaudación | Objetivo e importe recaudado       | El usuario consulta cuánto se ha recaudado con respecto al objetivo establecido. | Se muestra según los permisos del usuario.                           |
| Tabla de facturas                    | Datos y estados de las facturas    | El usuario consulta y filtra las facturas.                                       | Solo deberá poder consultar aquellas a las que tenga acceso.         |
| Panel de notificaciones              | Notificaciones internas            | El usuario consulta los avisos recibidos.                                        | Consulta de notificaciones internas (CU-23).                         |
| Opción de cierre de sesión           | Sesión del usuario                 | El usuario cierra su sesión.                                                     | Se vuelve a la pantalla de inicio de sesión.                         |

| Situación                                              | Respuesta de la interfaz           | Destino o recuperación |
| ------------------------------------------------------ | ---------------------------------- | ---------------------- |
| Acceso correcto                                        | Se muestra el panel de control.    | UI-02                  |
| Cierre de sesión                                       | Se finaliza la sesión del usuario. | UI-01                  |
| Error al obtener información                           | Pendiente de definir.              | Pendiente de definir.  |
| Acceso a una funcionalidad sin los permisos necesarios | Pendiente de definir.              | Pendiente de definir.  |

\Las siguientes especificaciones recogen el comportamiento previsto de las interfaces. Las validaciones y respuestas deberán comprobarse en el prototipo antes de dar por finalizada la revisión.

### UI-03 — Listado de empresas

- **Actor(es):** Todos, según sus permisos.
- **Requisitos y casos de uso:** FR-41, FR-45, FR-06, FR-10, CU-04, CU-05, CU-11.
- **Acceso:** Menú lateral.
- **Objetivo:** Consultar y buscar empresas clientes y acceder a su ficha o registro.

**Boceto:** [Prototipo HTML](TurbineH.html).

<!-- ![ Listado de empresas](capturas/UI-03.png) -->

| Elemento de interfaz   | Datos mostrados/introducidos         | Acción o comportamiento   | Validación / feedback        |
| ---------------------- | ------------------------------------ | ------------------------- | ---------------------------- |
| Buscador y filtros     | Nombre, etiquetas y datos de empresa | Filtrar empresas          | Mostrar empresas accesibles  |
| Favoritos y recientes  | Empresas marcadas                    | Consultar selección       | Mantener selección           |
| Listado de empresas    | Datos de clientes                    | Abrir ficha UI-04         | Respetar permisos            |
| Alta e importación CSV | Datos de alta                        | Acceder a UI-05 según rol | Restringir a administradores |

| Situación               | Respuesta de la interfaz                              | Destino o recuperación                             |
| ----------------------- | ----------------------------------------------------- | -------------------------------------------------- |
| Éxito                   | Se muestran los datos o el resultado de la operación. | Se mantiene la vista correspondiente.              |
| Error relevante         | Se informa del problema sin confirmar la operación.   | Revisar los datos o permisos.                      |
| Cancelación, si procede | No se confirma la modificación.                       | Volver a la vista anterior o cerrar el formulario. |

### UI-04 — Detalle de empresa

- **Actor(es):** Todos, según sus permisos.
- **Requisitos y casos de uso:** FR-08, FR-09, FR-18, FR-20, FR-21, FR-54, CU-06, CU-07, CU-08, CU-10, CU-11, CU-18.
- **Acceso:** UI-03, al seleccionar una empresa.
- **Objetivo:** Consultar y gestionar los datos de una empresa cliente.

**Boceto:** [Prototipo HTML](TurbineH.html).

<!-- ![ Detalle de empresa](capturas/UI-04.png) -->

| Elemento de interfaz     | Datos mostrados/introducidos | Acción o comportamiento         | Validación / feedback           |
| ------------------------ | ---------------------------- | ------------------------------- | ------------------------------- |
| Datos fiscales           | Datos fiscales               | Consultar o editar datos        | Comprobar datos fiscales        |
| Contactos                | Datos de contacto            | Añadir o editar contactos       | Validar contacto                |
| Suscripción y descuentos | Importe y descuento          | Modificar condiciones según rol | Solicitar aprobación si procede |
| Facturas e incidencias   | Registros asociados          | Consultar registros             | Respetar permisos               |
| Baja comercial           | Estado de empresa            | Dar de baja según rol           | Conservar historial y deuda     |
| Plantilla de correo      | Asunto, contenido e idioma   | Editar plantilla                | Validar datos introducidos      |

| Situación               | Respuesta de la interfaz                              | Destino o recuperación                             |
| ----------------------- | ----------------------------------------------------- | -------------------------------------------------- |
| Éxito                   | Se muestran los datos o el resultado de la operación. | Se mantiene la vista correspondiente.              |
| Error relevante         | Se informa del problema sin confirmar la operación.   | Revisar los datos o permisos.                      |
| Cancelación, si procede | No se confirma la modificación.                       | Volver a la vista anterior o cerrar el formulario. |

### UI-05 — Alta de empresa

- **Actor(es):** Administrador y Superadministrador, según sus permisos.
- **Requisitos y casos de uso:** FR-06, FR-10, FR-39, FR-46, FR-65, CU-04, CU-05.
- **Acceso:** UI-03, opción de alta.
- **Objetivo:** Registrar empresas manualmente o mediante CSV.

**Boceto:** [Prototipo HTML](TurbineH.html).

<!-- ![ Alta de empresa](capturas/UI-05.png) -->

| Elemento de interfaz | Datos mostrados/introducidos       | Acción o comportamiento | Validación / feedback                 |
| -------------------- | ---------------------------------- | ----------------------- | ------------------------------------- |
| Formulario de alta   | Datos fiscales y contactos         | Registrar empresa       | Comprobar duplicados y datos fiscales |
| Importación CSV      | Archivo CSV                        | Seleccionar archivo     | Validar formato                       |
| Vista previa         | Filas importadas                   | Revisar datos           | Identificar errores                   |
| Primera factura      | Importe recurrente y fecha de alta | Consultar prorrateo     | Calcular días restantes               |

| Situación               | Respuesta de la interfaz                              | Destino o recuperación                             |
| ----------------------- | ----------------------------------------------------- | -------------------------------------------------- |
| Éxito                   | Se muestran los datos o el resultado de la operación. | Se mantiene la vista correspondiente.              |
| Error relevante         | Se informa del problema sin confirmar la operación.   | Revisar los datos o permisos.                      |
| Cancelación, si procede | No se confirma la modificación.                       | Volver a la vista anterior o cerrar el formulario. |

### UI-06 — Facturación

- **Actor(es):** Todos, según sus permisos.
- **Requisitos y casos de uso:** FR-13, FR-16, FR-58, CU-13, CU-14.
- **Acceso:** Menú lateral.
- **Objetivo:** Consultar, filtrar y descargar facturas.

**Boceto:** [Prototipo HTML](TurbineH.html).

<!-- ![ Facturación](capturas/UI-06.png) -->

| Elemento de interfaz | Datos mostrados/introducidos  | Acción o comportamiento | Validación / feedback    |
| -------------------- | ----------------------------- | ----------------------- | ------------------------ |
| Filtros              | Cliente, fecha, estado y tipo | Filtrar resultados      | Respetar permisos        |
| Listado              | Facturas e importes           | Abrir UI-07             | Mostrar estado y moneda  |
| Descarga             | Factura seleccionada          | Descargar factura       | Comprobar disponibilidad |
| Nueva factura        | Empresa cliente               | Abrir UI-08             | Respetar permisos        |

| Situación               | Respuesta de la interfaz                              | Destino o recuperación                             |
| ----------------------- | ----------------------------------------------------- | -------------------------------------------------- |
| Éxito                   | Se muestran los datos o el resultado de la operación. | Se mantiene la vista correspondiente.              |
| Error relevante         | Se informa del problema sin confirmar la operación.   | Revisar los datos o permisos.                      |
| Cancelación, si procede | No se confirma la modificación.                       | Volver a la vista anterior o cerrar el formulario. |

### UI-07 — Detalle de factura

- **Actor(es):** Todos, según sus permisos.
- **Requisitos y casos de uso:** FR-03, FR-13, FR-17, FR-25, CU-13, CU-15, CU-16.
- **Acceso:** UI-06, al seleccionar una factura.
- **Objetivo:** Consultar una factura y gestionar recordatorios o condonación.

**Boceto:** [Prototipo HTML](TurbineH.html).

<!-- ![ Detalle de factura](capturas/UI-07.png) -->

| Elemento de interfaz | Datos mostrados/introducidos | Acción o comportamiento | Validación / feedback                      |
| -------------------- | ---------------------------- | ----------------------- | ------------------------------------------ |
| Desglose             | Conceptos, importe y estado  | Consultar datos         | Mostrar moneda y estado                    |
| Descarga             | Documento                    | Descargar               | Comprobar disponibilidad                   |
| Recordatorios        | Estado de recordatorios      | Pausar o reanudar       | Solo facturas impagadas                    |
| Condonación          | Justificación                | Condonar deuda          | Solo superadministrador y factura impagada |

| Situación               | Respuesta de la interfaz                              | Destino o recuperación                             |
| ----------------------- | ----------------------------------------------------- | -------------------------------------------------- |
| Éxito                   | Se muestran los datos o el resultado de la operación. | Se mantiene la vista correspondiente.              |
| Error relevante         | Se informa del problema sin confirmar la operación.   | Revisar los datos o permisos.                      |
| Cancelación, si procede | No se confirma la modificación.                       | Volver a la vista anterior o cerrar el formulario. |

### UI-08 — Crear factura adicional

- **Actor(es):** Todos, según sus permisos.
- **Requisitos y casos de uso:** FR-15, FR-25, FR-44, FR-50, FR-62, CU-12.
- **Acceso:** UI-06 o panel de control.
- **Objetivo:** Crear cargos adicionales a la facturación recurrente.

**Boceto:** [Prototipo HTML](TurbineH.html).

<!-- ![ Crear factura adicional](capturas/UI-08.png) -->

| Elemento de interfaz | Datos mostrados/introducidos    | Acción o comportamiento | Validación / feedback  |
| -------------------- | ------------------------------- | ----------------------- | ---------------------- |
| Empresa              | Cliente                         | Seleccionar empresa     | Comprobar acceso       |
| Conceptos e importes | Descripción e importe           | Introducir cargos       | Validar importes       |
| Adjuntos             | Archivos                        | Adjuntar archivos       | Comprobar archivo      |
| Programación         | Envío inmediato o próximo ciclo | Elegir momento          | Mostrar opción elegida |
| Confirmación         | Datos de factura                | Crear factura           | Evitar duplicados      |

| Situación               | Respuesta de la interfaz                              | Destino o recuperación                             |
| ----------------------- | ----------------------------------------------------- | -------------------------------------------------- |
| Éxito                   | Se muestran los datos o el resultado de la operación. | Se mantiene la vista correspondiente.              |
| Error relevante         | Se informa del problema sin confirmar la operación.   | Revisar los datos o permisos.                      |
| Cancelación, si procede | No se confirma la modificación.                       | Volver a la vista anterior o cerrar el formulario. |

### UI-09 — Pagos y conciliación

- **Actor(es):** Todos, según sus permisos.
- **Requisitos y casos de uso:** FR-12, FR-29, FR-30, FR-64, CU-20.
- **Acceso:** Menú lateral.
- **Objetivo:** Consultar pagos y discrepancias de facturación.

**Boceto:** [Prototipo HTML](TurbineH.html).

<!-- ![ Pagos y conciliación](capturas/UI-09.png) -->

| Elemento de interfaz | Datos mostrados/introducidos | Acción o comportamiento      | Validación / feedback              |
| -------------------- | ---------------------------- | ---------------------------- | ---------------------------------- |
| Listado de pagos     | Referencia, importe y estado | Consultar pagos              | Distinguir pagos confirmados       |
| Conciliación         | Discrepancias                | Revisar discrepancias        | Identificar errores                |
| Estado de mensajes   | Estado de envío              | Consultar mensajes según rol | Restringir consulta administrativa |

| Situación               | Respuesta de la interfaz                              | Destino o recuperación                             |
| ----------------------- | ----------------------------------------------------- | -------------------------------------------------- |
| Éxito                   | Se muestran los datos o el resultado de la operación. | Se mantiene la vista correspondiente.              |
| Error relevante         | Se informa del problema sin confirmar la operación.   | Revisar los datos o permisos.                      |
| Cancelación, si procede | No se confirma la modificación.                       | Volver a la vista anterior o cerrar el formulario. |

### UI-10 — Incidencias y comentarios

- **Actor(es):** Todos, según sus permisos.
- **Requisitos y casos de uso:** FR-23, FR-24, FR-59, CU-22.
- **Acceso:** Menú lateral o ficha de empresa.
- **Objetivo:** Registrar y seguir incidencias y comentarios internos.

**Boceto:** [Prototipo HTML](TurbineH.html).

<!-- ![ Incidencias y comentarios](capturas/UI-10.png) -->

| Elemento de interfaz     | Datos mostrados/introducidos     | Acción o comportamiento | Validación / feedback            |
| ------------------------ | -------------------------------- | ----------------------- | -------------------------------- |
| Listado                  | Estado y prioridad               | Consultar incidencias   | Respetar acceso                  |
| Formulario de incidencia | Empresa, responsable y contenido | Crear incidencia        | Comprobar datos                  |
| Comentarios              | Texto y menciones                | Añadir comentario       | Restringir notas administrativas |

| Situación               | Respuesta de la interfaz                              | Destino o recuperación                             |
| ----------------------- | ----------------------------------------------------- | -------------------------------------------------- |
| Éxito                   | Se muestran los datos o el resultado de la operación. | Se mantiene la vista correspondiente.              |
| Error relevante         | Se informa del problema sin confirmar la operación.   | Revisar los datos o permisos.                      |
| Cancelación, si procede | No se confirma la modificación.                       | Volver a la vista anterior o cerrar el formulario. |

### UI-11 — Notificaciones

- **Actor(es):** Todos, según sus permisos.
- **Requisitos y casos de uso:** FR-19, FR-35, CU-23.
- **Acceso:** Campana de la barra superior.
- **Objetivo:** Consultar y gestionar avisos internos.

**Boceto:** [Prototipo HTML](TurbineH.html).

<!-- ![ Notificaciones](capturas/UI-11.png) -->

| Elemento de interfaz | Datos mostrados/introducidos | Acción o comportamiento | Validación / feedback      |
| -------------------- | ---------------------------- | ----------------------- | -------------------------- |
| Panel de avisos      | Mensaje y fecha              | Consultar avisos        | Mostrar avisos del usuario |
| Estado               | Leída o resuelta             | Marcar leída o resuelta | Actualizar estado          |
| Origen               | Elemento relacionado         | Abrir origen            | Respetar permisos          |

| Situación               | Respuesta de la interfaz                              | Destino o recuperación                             |
| ----------------------- | ----------------------------------------------------- | -------------------------------------------------- |
| Éxito                   | Se muestran los datos o el resultado de la operación. | Se mantiene la vista correspondiente.              |
| Error relevante         | Se informa del problema sin confirmar la operación.   | Revisar los datos o permisos.                      |
| Cancelación, si procede | No se confirma la modificación.                       | Volver a la vista anterior o cerrar el formulario. |

### UI-12 — Aprobaciones pendientes

- **Actor(es):** Todos, según sus permisos.
- **Requisitos y casos de uso:** FR-09, FR-47, FR-48, FR-49, CU-09.
- **Acceso:** Menú lateral.
- **Objetivo:** Consultar solicitudes y resolverlas según permisos.

**Boceto:** [Prototipo HTML](TurbineH.html).

<!-- ![ Aprobaciones pendientes](capturas/UI-12.png) -->

| Elemento de interfaz | Datos mostrados/introducidos | Acción o comportamiento | Validación / feedback  |
| -------------------- | ---------------------------- | ----------------------- | ---------------------- |
| Bandeja              | Estado e importe             | Consultar solicitudes   | Mostrar estado         |
| Detalle de solicitud | Descripción y comentarios    | Revisar cambio          | Respetar permisos      |
| Resolución           | Decisión y comentario        | Aprobar o rechazar      | Impedir autoaprobación |

| Situación               | Respuesta de la interfaz                              | Destino o recuperación                             |
| ----------------------- | ----------------------------------------------------- | -------------------------------------------------- |
| Éxito                   | Se muestran los datos o el resultado de la operación. | Se mantiene la vista correspondiente.              |
| Error relevante         | Se informa del problema sin confirmar la operación.   | Revisar los datos o permisos.                      |
| Cancelación, si procede | No se confirma la modificación.                       | Volver a la vista anterior o cerrar el formulario. |

### UI-13 — Informes financieros

- **Actor(es):** Administrador y Superadministrador, según sus permisos.
- **Requisitos y casos de uso:** FR-11, FR-43, FR-51, FR-52, FR-53, FR-58, CU-17, CU-19, CU-24.
- **Acceso:** Menú lateral.
- **Objetivo:** Consultar informes, objetivos y periodos económicos.

**Boceto:** [Prototipo HTML](TurbineH.html).

<!-- ![ Informes financieros](capturas/UI-13.png) -->

| Elemento de interfaz   | Datos mostrados/introducidos        | Acción o comportamiento                  | Validación / feedback               |
| ---------------------- | ----------------------------------- | ---------------------------------------- | ----------------------------------- |
| Filtros                | Periodo, país, responsable y estado | Filtrar informes                         | Mostrar filtros aplicados           |
| Indicadores y gráficos | Importes                            | Consultar resultados                     | Distinguir monedas                  |
| Objetivos              | Objetivo de cobros                  | Configurar objetivo                      | Conservar objetivo anterior         |
| Cierre y exportación   | Periodo y formato                   | Cerrar periodo y exportar según permisos | Validar cierre y restringir cambios |

| Situación               | Respuesta de la interfaz                              | Destino o recuperación                             |
| ----------------------- | ----------------------------------------------------- | -------------------------------------------------- |
| Éxito                   | Se muestran los datos o el resultado de la operación. | Se mantiene la vista correspondiente.              |
| Error relevante         | Se informa del problema sin confirmar la operación.   | Revisar los datos o permisos.                      |
| Cancelación, si procede | No se confirma la modificación.                       | Volver a la vista anterior o cerrar el formulario. |

### UI-14 — Administración del sistema

- **Actor(es):** Administrador y Superadministrador, según sus permisos.
- **Requisitos y casos de uso:** FR-01, FR-02, FR-04, FR-05, FR-07, FR-34, FR-37, FR-40, FR-63, CU-02, CU-25, CU-26, CU-27, CU-28.
- **Acceso:** Menú lateral.
- **Objetivo:** Gestionar permisos y consultar o modificar la configuración según el rol.

**Boceto:** [Prototipo HTML](TurbineH.html).

<!-- ![ Administración del sistema](capturas/UI-14.png) -->

| Elemento de interfaz | Datos mostrados/introducidos | Acción o comportamiento       | Validación / feedback            |
| -------------------- | ---------------------------- | ----------------------------- | -------------------------------- |
| Permisos             | Usuarios y empresas          | Asignar accesos               | Respetar jerarquía               |
| Tabla de precios     | Rangos e importes            | Editar precios                | Validar rangos                   |
| Historial            | Acciones registradas         | Consultar o revertir acciones | Comprobar reversibilidad         |
| Copias de seguridad  | Copias disponibles           | Consultar o restaurar copias  | Restringir operaciones sensibles |
| Salud del sistema    | Estado de procesos           | Consultar estado              | Mostrar fallos según rol         |

| Situación               | Respuesta de la interfaz                              | Destino o recuperación                             |
| ----------------------- | ----------------------------------------------------- | -------------------------------------------------- |
| Éxito                   | Se muestran los datos o el resultado de la operación. | Se mantiene la vista correspondiente.              |
| Error relevante         | Se informa del problema sin confirmar la operación.   | Revisar los datos o permisos.                      |
| Cancelación, si procede | No se confirma la modificación.                       | Volver a la vista anterior o cerrar el formulario. |

## 5. Decisiones de usabilidad y accesibilidad

Teniendo en cuenta que el objetivo de nuestra aplicación es facilitar el trabajo a los empleados de TurbineH, es importante que estos puedan realizar sus tareas habituales de forma rápida y sencilla.

Para ello, tendremos en cuenta los requisitos NFR-09, NFR-11, NFR-13, NFR-21, NFR-27 y NFR-28.

| Principio                         | Decisión concreta                                                                                                                           | Pantalla(s)  |
| --------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------- | ------------ |
| Consistencia y estándares         | Utilizar los mismos colores y tipografía en las distintas pantallas, de forma que mantengan una apariencia similar.                         | UI-01, UI-02 |
| Visibilidad del estado y feedback | Mostrar información sobre el estado de las facturas, los cobros y los errores que se produzcan.                                             | UI-01, UI-02 |
| Prevención de errores             | Comprobar el correo corporativo y limitar los intentos fallidos de inicio de sesión.                                                        | UI-01        |
| Eficiencia y simplicidad          | Utilizar un menú lateral desde el cual se pueda acceder a las distintas secciones de la aplicación.                                         | UI-02        |
| Accesibilidad                     | Pendiente de revisar el contraste, la navegación mediante teclado, las etiquetas de los controles y la adaptación a distintos dispositivos. | Todas        |

**Pendiente:** comprobar estas decisiones en las 14 pantallas y verificar el cumplimiento de los requisitos no funcionales.

## 6. Coherencia con el diseño del sistema

Para el diseño de las interfaces nos basamos en los casos de uso y diagramas realizados anteriormente, puesto que las operaciones que puede realizar el usuario desde la interfaz deben corresponderse con las funcionalidades definidas para el sistema.

En la siguiente tabla relacionamos las acciones que se pueden realizar desde las distintas pantallas con las operaciones del diagrama de clases y sus correspondientes requisitos.

| Caso de uso | Pantalla y acción                         | Componente / operación del diseño                  | Requisito     |
| ----------- | ----------------------------------------- | -------------------------------------------------- | ------------- |
| CU-01       | UI-01 / Iniciar sesión                    | `AutenticacionManager.iniciarSesion()`             | FR-14         |
| CU-01       | UI-01 / Validar correo corporativo        | `AutenticacionManager.validarDominioCorporativo()` | FR-14         |
| CU-01       | UI-02 / Cerrar sesión                     | `AutenticacionManager.cerrarSesion()`              | FR-14         |
| CU-21       | UI-02 / Consultar información económica   | `PeriodoEconomico.calcularTotales()`               | FR-36, NFR-13 |
| CU-19       | UI-02 / Consultar progreso de recaudación | `PeriodoEconomico.calcularProgresoObjetivo()`      | FR-43         |
| CU-04       | UI-03 / buscarDuplicados                  | `EmpresaManager.buscarDuplicados()`                | FR-06, FR-39  |
| CU-11       | UI-04 / editarDatosFiscales               | `EmpresaCliente.editarDatosFiscales()`             | FR-09         |
| CU-04       | UI-05 / registrarEmpresa                  | `EmpresaManager.registrarEmpresa()`                | FR-06, FR-65  |
| CU-14       | UI-06 / filtrarFacturas                   | `FacturaManager.filtrarFacturas()`                 | FR-13, FR-16  |
| CU-16       | UI-07 / condonarDeuda                     | `Factura.condonarDeuda()`                          | FR-03         |
| CU-12       | UI-08 / crearFacturaAdicional             | `FacturaManager.crearFacturaAdicional()`           | FR-15         |
| CU-20       | UI-09 / validarPago                       | `PagoManager.validarPago()`                        | FR-64         |
| CU-22       | UI-10 / agregarIncidencia                 | `EmpresaCliente.agregarIncidencia()`               | FR-23         |
| CU-23       | UI-11 / marcarLeida                       | `Notificacion.marcarLeida()`                       | FR-19         |
| CU-09       | UI-12 / aprobar                           | `SolicitudAprobacion.aprobar()`                    | FR-48         |
| CU-17       | UI-13 / cerrarPeriodo                     | `PeriodoEconomicoManager.cerrarPeriodo()`          | FR-51, FR-53  |
| CU-02       | UI-14 / darAcceso                         | `Usuario.darAcceso()`                              | FR-07         |

Es importante considerar que estas operaciones pertenecen al diseño del sistema y que el prototipo únicamente representa la interacción del usuario con la aplicación, por lo que no implica que dichas operaciones estén implementadas.

**Pendiente:** verificar las operaciones y completar la trazabilidad de los controles restantes.

## 7. Revisión del diseño

Tras revisar el prototipo inicial de nuestra aplicación, hemos identificado algunos aspectos que debemos tener en cuenta a la hora de continuar con el diseño:

- El inicio de sesión utiliza datos simulados.
- Desde el panel de control se puede cambiar el rol del usuario para comprobar las distintas vistas del prototipo.
- Es necesario revisar los estados de las facturas para que coincidan con los definidos en el diagrama de clases, puesto que pausar los recordatorios de una factura no implica modificar el estado de esta.

Una vez revisadas las 14 pantallas del prototipo, comprobaremos que estas permiten llevar a cabo los casos de uso definidos anteriormente y que las operaciones disponibles para cada usuario se corresponden con los permisos de su rol.

También tendremos en cuenta los posibles errores que se puedan producir durante el uso de la aplicación y el cumplimiento de los requisitos de usabilidad y accesibilidad.

**Pendiente:** completar la revisión del diseño y documentar los cambios realizados.

Por el momento no se ha realizado una evaluación formal del diseño con usuarios.
