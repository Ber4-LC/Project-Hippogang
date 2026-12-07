# Diseño de la interfaz gráfica

**Equipo:** Hippogang · **Versión:** 0.1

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

| ID    | Pantalla         | Actor                                                    | Caso(s) de uso         | Objetivo                                                                                   | Boceto                     |
| ----- | ---------------- | -------------------------------------------------------- | ---------------------- | ------------------------------------------------------------------------------------------ | -------------------------- |
| UI-01 | Inicio de sesión | Empleado/Responsable, Administrador y Superadministrador | CU-01                  | Permitir al empleado acceder a la aplicación con sus credenciales.                         | [Prototipo](TurbineH.html) |
| UI-02 | Panel de control | Usuarios autenticados                                    | CU-21                  | Consultar información general sobre las facturas, cobros y estado económico de la empresa. | [Prototipo](TurbineH.html) |

**Pendiente:** añadir las pantallas restantes y relacionarlas con sus correspondientes casos de uso.

Es importante anotar que el CU-03, correspondiente a la consulta de información mediante la API, no necesita una pantalla propia. De igual manera, los procesos automáticos no necesitan una pantalla desde la cual ejecutarse, aunque sus resultados sí podrán consultarse desde la aplicación.

## 3. Modelo de navegación

Mediante el diagrama de navegación queremos representar cómo se relacionan las distintas pantallas de nuestra aplicación y qué acciones debe realizar el usuario para acceder a ellas.

Tendremos en cuenta el rol del usuario, puesto que no todos los empleados podrán acceder a las mismas pantallas ni realizar las mismas operaciones.

También se tendrán en cuenta los flujos alternativos y de excepción definidos en los casos de uso, como pueden ser la cancelación de una operación o la introducción de datos incorrectos.

Por el momento, en el prototipo se puede acceder al panel de control tras iniciar sesión y volver a la pantalla de inicio de sesión al cerrar esta.

**Pendiente:** elaborar el diagrama de navegación una vez definidas las pantallas de la aplicación.

\<!--
![Diagrama de navegación]\(diagrama-navegacion.svg)

[Fuente del diagrama de navegación]\(diagrama-navegacion.pu)
\-->

## 4. Especificación de pantallas

### UI-01 — Inicio de sesión

- **Actor(es):** Empleado/Responsable, Administrador y Superadministrador.
- **Requisitos y casos de uso:** FR-14, NFR-17, NFR-18 y CU-01.
- **Acceso:** El usuario accede a la aplicación sin haber iniciado sesión.
- **Objetivo:** Autenticar al empleado y habilitarle las funcionalidades correspondientes a su rol.

**Boceto:** [Prototipo HTML](TurbineH.html).

\<!--
![Inicio de sesión]\(capturas/UI-01.png)
\-->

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
- **Requisitos y casos de uso:** FR-36, FR-43, NFR-13, NFR-27, NFR-28, CU-21 y CU-19 (parcial).
- **Acceso:** El usuario ha iniciado sesión correctamente (UI-01).
- **Objetivo:** Permitir al usuario consultar información general sobre el estado económico de la empresa y las operaciones pendientes.

**Boceto:** [Prototipo HTML](TurbineH.html).

\<!--
![Panel de control]\(capturas/UI-02.png)
\-->

| Elemento de interfaz                 | Datos mostrados/introducidos       | Acción o comportamiento                                                          | Validación / feedback                                                |
| ------------------------------------ | ---------------------------------- | -------------------------------------------------------------------------------- | -------------------------------------------------------------------- |
| Menú lateral                         | Secciones de la aplicación         | El usuario selecciona la sección a la que quiere acceder.                        | Pendiente de completar la navegación según los permisos del usuario. |
| Indicadores económicos               | Datos de facturación y recaudación | El usuario consulta el estado económico.                                         | Se deberá poder consultar el origen de las cifras mostradas.         |
| Progreso del objetivo de recaudación | Objetivo e importe recaudado       | El usuario consulta cuánto se ha recaudado con respecto al objetivo establecido. | Se muestra según los permisos del usuario.                           |
| Tabla de facturas                    | Datos y estados de las facturas    | El usuario consulta y filtra las facturas.                                       | Solo deberá poder consultar aquellas a las que tenga acceso.         |
| Panel de notificaciones              | Notificaciones internas            | El usuario consulta los avisos recibidos.                                        | Representación parcial del CU-23.                                    |
| Opción de cierre de sesión           | Sesión del usuario                 | El usuario cierra su sesión.                                                     | Se vuelve a la pantalla de inicio de sesión.                         |

| Situación                                              | Respuesta de la interfaz           | Destino o recuperación |
| ------------------------------------------------------ | ---------------------------------- | ---------------------- |
| Acceso correcto                                        | Se muestra el panel de control.    | UI-02                  |
| Cierre de sesión                                       | Se finaliza la sesión del usuario. | UI-01                  |
| Error al obtener información                           | Pendiente de definir.              | Pendiente de definir.  |
| Acceso a una funcionalidad sin los permisos necesarios | Pendiente de definir.              | Pendiente de definir.  |

\<!-- Añadir las pantallas restantes siguiendo la misma estructura:  ### UI-XX — [nombre]  - Actor(es): - Requisitos y casos de uso: - Acceso: - Objetivo:  \*\*Boceto:\*\*  ![Pantalla]\(capturas/UI-XX.png)  | Elemento de interfaz | Datos mostrados/introducidos | Acción o comportamiento | Validación / feedback | |---|---|---|---| | | | | |  | Situación | Respuesta de la interfaz | Destino o recuperación | |---|---|---| | Éxito | | | | Error relevante | | | | Cancelación, si procede | | | -->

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

**Pendiente:** completar estas decisiones conforme se diseñen las pantallas restantes y comprobar que se ajustan a los requisitos no funcionales.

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

Es importante considerar que estas operaciones pertenecen al diseño del sistema y que el prototipo únicamente representa la interacción del usuario con la aplicación, por lo que no implica que dichas operaciones estén implementadas.

**Pendiente:** completar y revisar la tabla conforme se diseñen las interfaces restantes.

## 7. Revisión del diseño

Tras revisar el prototipo inicial de nuestra aplicación, hemos identificado algunos aspectos que debemos tener en cuenta a la hora de continuar con el diseño:

- El inicio de sesión utiliza datos simulados.
- Desde el panel de control se puede cambiar el rol del usuario para comprobar las distintas vistas del prototipo.
- Es necesario revisar los estados de las facturas para que coincidan con los definidos en el diagrama de clases, puesto que pausar los recordatorios de una factura no implica modificar el estado de esta.

Una vez tengamos las pantallas de la aplicación, comprobaremos que estas permiten llevar a cabo los casos de uso definidos anteriormente y que las operaciones disponibles para cada usuario se corresponden con los permisos de su rol.

También tendremos en cuenta los posibles errores que se puedan producir durante el uso de la aplicación y el cumplimiento de los requisitos de usabilidad y accesibilidad.

**Pendiente:** completar la revisión del diseño y documentar los cambios realizados.

Por el momento no se ha realizado una evaluación formal del diseño con usuarios.
