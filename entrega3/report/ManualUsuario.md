# Manual de usuario
**Aplicación:** TurbineH · **Equipo:** Hipos · **Versión:** 1.0

## 1. Introducción
**TurbineH** es la aplicación web interna diseñada para gestionar la facturación, las suscripciones, los cobros y el seguimiento de las empresas clientes que utilizan el servicio de inteligencia artificial *Brain*.

Este manual está dirigido exclusivamente al personal interno de TurbineH, según su perfil de acceso:
* **Empleado / Responsable:** consulta y gestiona las empresas clientes que tiene asignadas, sus facturas, incidencias y notificaciones.
* **Administrador:** tiene acceso a todas las empresas clientes, puede dar de alta o baja empresas, configurar parámetros de facturación, asignar permisos a empleados y consultar informes financieros.
* **Superadministrador:** dispone de control total sobre la plataforma, incluyendo la condonación de deudas, la validación de cambios de tarifa de gran tamaño, el cierre de periodos económicos, la edición de la tabla de precios y la auditoría del sistema.

*Nota:* Este documento describe el funcionamiento del diseño y del prototipo interactivo de la aplicación (`TurbineH.html`), por lo que las operaciones de autenticación, descarga de documentos, envío de correos y persistencia de datos son simuladas.

## 2. Primer acceso
Para utilizar la aplicación solo es necesario abrirla desde un navegador web actualizado (en ordenador, tablet o móvil) y disponer de una cuenta corporativa activa de TurbineH.

**Cómo iniciar sesión (`UI-01`):**
1. Accede a la pantalla **Inicio de sesión (`UI-01`)**.
2. Introduce tu correo corporativo (debe terminar en `@turbineh.com`) y tu contraseña.
3. Pulsa **Iniciar sesión**.

**Medidas de seguridad previstas:**
* **Dominio corporativo:** el sistema rechaza cualquier correo que no pertenezca al dominio `@turbineh.com`.
* **Bloqueo temporal:** tras 5 intentos fallidos consecutivos, el acceso se bloquea temporalmente durante 30 segundos.
* **Cierre por inactividad:** si pasas 15 minutos sin interactuar con la aplicación, tu sesión se cerrará automáticamente y tendrás que volver a identificarte.

*Nota sobre el prototipo:* La pantalla `UI-01` incluye botones de **Acceso rápido de demostración** para probar directamente las vistas de *Responsable*, *Administrador* y *Superadministrador*.

## 3. Visión general de la interfaz
Tras iniciar sesión accederás al **Panel de control (`UI-02`)**, que comparte una estructura común con el resto de la aplicación:

* **Menú lateral izquierdo:** permite moverte en un solo clic por las secciones disponibles para tu rol. En pantallas pequeñas se oculta tras el botón de menú (`☰`) en la esquina superior izquierda.
  * *Operativa diaria* (todos los roles): **Panel de control (`UI-02`)**, **Empresas clientes (`UI-03`)**, **Facturación (`UI-06`)**, **Pagos / Conciliación (`UI-09`)**, **Incidencias (`UI-10`)** y **Aprobaciones (`UI-12`)**.
  * *Gestión y supervisión* (solo Administrador y Superadministrador): **Informes financieros (`UI-13`)** y **Administración (`UI-14`)**.
* **Barra superior:** muestra el código y nombre de la pantalla actual, el icono de campana para abrir las **Notificaciones internas (`UI-11`)**, tus datos de usuario y el botón **Cerrar sesión**.
* **Área central del Panel de control (`UI-02`):** muestra la barra de progreso del objetivo de recaudación, cuatro indicadores clave (*Facturado*, *Cobrado*, *Impagado* y *Aprobaciones pendientes*), los bloques de *Incidencias pendientes* y *Avisos*, y una tabla de *Facturas recientes* con filtros rápidos.

*(Referencia visual: prototipo interactivo `TurbineH.html`, vistas `UI-01` y `UI-02`.)*

## 4. Operaciones principales

### 4.1. Consultar y gestionar una empresa cliente

**Quién puede realizarla:** Responsable (empresas asignadas), Administrador y Superadministrador (todas).

**Antes de empezar:** Haber iniciado sesión en la aplicación.

**Pasos:**
1. Accede a **Empresas clientes (`UI-03`)** desde el menú lateral.
2. Utiliza el buscador (por nombre, razón social o NIF), las pestañas (*Todas*, *Favoritas*, *Recientes*) o la casilla *Mostrar dadas de baja* para localizar la empresa. Puedes pulsar la estrella (`★`) para marcarla como favorita.
3. Haz clic sobre la empresa o en **Ver ficha** para abrir la **Ficha de empresa cliente (`UI-04`)**.
4. Desde `UI-04` podrás:
   * Pulsar **Editar** en *Datos generales* para modificar los datos fiscales o su etiqueta de estado.
   * Añadir, editar o eliminar **Personas de contacto**.
   * Configurar la **Plantilla de email de facturación** (idioma español o inglés, asunto y cuerpo del mensaje).
   * Aplicar, cambiar o retirar una **Promoción** (descuento porcentual o prueba gratuita con fecha de caducidad).
   * *(Solo Administrador y Superadministrador)* Editar los **Parámetros de facturación** o pulsar **Dar de baja**.
5. Guarda o confirma los cambios realizados. Si no deseas continuar con una modificación, cancela la operación antes de confirmarla.

**Resultado esperado:** Los cambios se guardan y aparece un aviso de confirmación. Si la modificación del importe recurrente supera el 30 %, se genera una solicitud pendiente de validación en **Aprobaciones (`UI-12`)**, manteniendo el importe anterior hasta que se apruebe el cambio.

**Si algo sale mal:**
* *Intentas eliminar el último contacto:* el sistema bloquea la acción porque toda empresa debe disponer de al menos una persona de contacto válida.
* *Intentas dar de baja una empresa con facturas impagadas:* aparecerá un aviso indicando las facturas pendientes que deben resolverse antes de completar la baja.

---

### 4.2. Registrar o importar nuevas empresas clientes

**Quién puede realizarla:** Administrador y Superadministrador.

**Antes de empezar:** Tener los datos fiscales y de contacto de la empresa (para alta manual) o un archivo en formato `.csv` (para importación masiva).

**Pasos:**
1. En **Empresas clientes (`UI-03`)**, pulsa **+ Registrar empresa** o **Importar CSV** para abrir **Alta de empresa (`UI-05`)**.
2. **Para alta manual:** rellena los campos obligatorios (`*`) en la pestaña *Alta manual* (nombre, razón social, NIF, país, domicilio, moneda, importe recurrente y contacto) y pulsa **Registrar empresa**.
3. **Para importación CSV:** cambia a la pestaña *Importar CSV*, selecciona el archivo `.csv`, revisa la tabla de vista previa y selecciona las filas que deseas importar. Una vez revisados los datos, pulsa **Confirmar importación**.

**Resultado esperado:** En el alta manual, se registra la empresa, se genera automáticamente su **primera factura prorrateada** por los días restantes del mes y se abre su ficha (`UI-04`). En la importación CSV, las empresas seleccionadas se incorporan al directorio de empresas clientes con la etiqueta *Prospecto importado*.

**Si algo sale mal:**
* *NIF ya registrado:* si la empresa está activa, el sistema muestra un error. Si estuvo dada de baja anteriormente, te ofrecerá la opción de **Reactivar empresa**, conservando su información anterior.
* *Archivo no válido en CSV:* si subes un archivo que no tiene el formato esperado, se muestra un aviso. Las filas con errores graves aparecen en rojo y no pueden seleccionarse para su importación.
* *Datos obligatorios incompletos:* revisa los campos indicados antes de confirmar el registro.

---

### 4.3. Consultar facturas, pausar recordatorios y condonar deudas

**Quién puede realizarla:** Responsable (empresas asignadas), Administrador y Superadministrador. La condonación de deudas es exclusiva del Superadministrador.

**Antes de empezar:** Haber iniciado sesión y tener acceso a la empresa cliente.

**Pasos:**
1. Entra en **Facturación (`UI-06`)** desde el menú lateral.
2. Filtra el listado por número de factura o empresa, estado, tipo (*Recurrente* o *Adicional*), rango de fechas o la casilla *Solo facturas con recordatorios pausados*.
3. Pulsa sobre una factura o en **Ver** para abrir **Detalle de factura (`UI-07`)**.
4. Desde el detalle de la factura puedes:
   * Pulsar **Descargar PDF** para obtener el documento.
   * Pulsar **Pausar avisos** o **Reanudar avisos** en facturas impagadas para detener o reactivar sus recordatorios automáticos.
   * *(Solo Superadministrador)* Pulsar **Condonar** en una factura impagada, introducir una justificación obligatoria en la ventana emergente y pulsar **Confirmar condonación**.
5. También puedes acceder a las acciones de pausa, reanudación y condonación desde las tablas de `UI-02` y `UI-06`, siempre que dispongas de los permisos necesarios.

**Resultado esperado:** Al pausar los avisos, la factura conserva su estado *Impagada* y añade la etiqueta *Avisos pausados*. Al reanudarlos, se retoma el envío de recordatorios correspondiente a dicha factura.

Al condonar una deuda, la factura pasa a estado *Condonada* y se detienen sus recordatorios. El importe condonado no se contabiliza como un ingreso cobrado.

**Si algo sale mal:**
* *Fechas de filtro incoherentes:* si la fecha «desde» es posterior a «hasta», el sistema muestra un aviso para que corrijas el rango.
* *Error al generar el PDF:* se muestra un mensaje con un código de incidencia (`ERR-PDF-XXXX`) para su seguimiento.
* *Condonación sin motivo:* el sistema impide confirmar si el campo de justificación está vacío.
* *No deseas continuar con la condonación:* cancela la operación antes de confirmarla. La factura conservará su estado anterior.

---

### 4.4. Crear una factura adicional

**Quién puede realizarla:** Responsable, Administrador y Superadministrador.

**Antes de empezar:** La empresa cliente debe estar activa. Si eres Responsable, además debe encontrarse entre las empresas que tienes asignadas.

**Pasos:**
1. Pulsa **+ Factura adicional** desde `UI-02`, `UI-04` o `UI-06` para abrir **Nueva factura adicional (`UI-08`)**.
2. Selecciona la **Empresa cliente** (si accedes desde su ficha, aparecerá preseleccionada).
3. Añade uno o varios **Conceptos e importes**. Puedes pulsar **+ Añadir concepto** para incluir más líneas y, si lo necesitas, adjuntar archivos justificativos.
4. Revisa los conceptos introducidos, la moneda y el importe total de la factura.
5. Elige entre **Emitir y enviar ahora** o **Emitir con la factura del mes próximo**. Si no deseas continuar, pulsa **Cancelar**.

**Resultado esperado:** Si eliges emitir la factura en ese momento, se genera la factura adicional, se notifica su envío y se abre su detalle (`UI-07`).

Si eliges emitirla con la factura del mes próximo, queda guardada para su emisión en el siguiente ciclo de facturación y puede consultarse desde `UI-06`.

Si sales de la pantalla sin terminar la operación, puedes recuperar el borrador al volver a acceder al formulario.

**Si algo sale mal:** Si falta la empresa cliente o algún concepto no tiene descripción o tiene un importe menor o igual a 0, el sistema muestra un mensaje de error antes de emitir la factura.

---

### 4.5. Revisar pagos y conciliación externa

**Quién puede realizarla:** Responsable (empresas asignadas), Administrador y Superadministrador. Los pagos sin factura identificada solo son visibles para Administrador y Superadministrador.

**Antes de empezar:** Haber iniciado sesión.

**Pasos:**
1. Accede a **Pagos / Conciliación (`UI-09`)** desde el menú lateral.
2. Consulta en la cabecera la hora de la última sincronización automática con el sistema de pagos externo y el número de pagos pendientes de revisar.
3. Utiliza los filtros (*Todos*, *Confirmado*, *Requiere conciliación*, *Factura no identificada*) para localizar incidencias relacionadas con los cobros.
4. Consulta el importe recibido, el importe facturado y el estado del pago.
5. Haz clic sobre un pago vinculado a una factura para abrir su **Detalle de factura (`UI-07`)**.

**Resultado esperado:** Puedes consultar los pagos recibidos y detectar posibles discrepancias entre el importe recibido y el facturado, facilitando su seguimiento.

Es importante considerar que los pagos se realizan mediante un sistema externo. Desde esta pantalla se consulta el resultado de su sincronización y conciliación, sin realizar directamente el cobro al cliente.

**Si algo sale mal:**
* *Un filtro no devuelve resultados:* la tabla indicará que no hay pagos que coincidan con los criterios seleccionados.
* *Un pago no tiene una factura identificada:* consulta la información disponible sobre el pago para realizar su seguimiento, siempre que dispongas de los permisos necesarios.

---

### 4.6. Gestionar incidencias, comentarios y notificaciones

**Quién puede realizarla:** Responsable (empresas asignadas), Administrador y Superadministrador.

**Antes de empezar:** Haber iniciado sesión. Para crear una incidencia nueva debes acceder a la **Ficha de empresa cliente (`UI-04`)** correspondiente.

**Pasos:**
1. **Crear incidencia:** en `UI-04`, accede al bloque *Incidencias y comentarios*, rellena los datos solicitados, indica la prioridad y el responsable de la incidencia y pulsa **Crear**. Puedes mencionar a otros empleados mediante `@`.
2. **Seguimiento:** entra en **Incidencias (`UI-10`)**, filtra por estado (*Pendientes*, *Abierta*, *En proceso*, *Solucionada*) y selecciona una incidencia del listado izquierdo.
3. Cambia su estado desde el desplegable correspondiente o añade nuevos comentarios en el hilo. Los Administradores y Superadministradores pueden utilizar la opción *Nota administrativa* para introducir comentarios restringidos a dichos roles.
4. **Notificaciones (`UI-11`):** pulsa el icono de campana en la barra superior para consultar tus avisos y menciones.
5. Utiliza los filtros de notificaciones para consultar los avisos pendientes, leídos o resueltos. Puedes pulsar **Abrir** para acceder al elemento relacionado o marcar la notificación como leída o resuelta.

**Resultado esperado:** Las incidencias y comentarios quedan asociados a la empresa cliente correspondiente. Las menciones generan notificaciones para los empleados mencionados y el contador de la campana se actualiza al leer o resolver los avisos.

**Si algo sale mal:** Si intentas crear una incidencia sin completar los campos obligatorios o enviar un comentario vacío, el sistema muestra un aviso solicitando que completes la información.

---

### 4.7. Revisar y validar cambios de tarifa de gran tamaño

**Quién puede realizarla:** Todos los roles pueden consultar las solicitudes a las que tengan acceso. Solo el **Superadministrador** puede aprobarlas o rechazarlas.

**Antes de empezar:** Debe existir una solicitud pendiente generada por una modificación del importe recurrente superior al 30 %.

**Pasos:**
1. Accede a **Aprobaciones (`UI-12`)** desde el menú lateral. El contador permite consultar el número de solicitudes pendientes.
2. *(Superadministrador)* Pulsa **Revisar** en una solicitud pendiente. El sistema te llevará a la ficha de la empresa (`UI-04`), donde podrás consultar el importe actual, el importe propuesto y el porcentaje de variación.
3. Revisa los datos de la solicitud antes de tomar una decisión. No puedes aprobar una solicitud que hayas realizado tú mismo.
4. Pulsa **Aplicar cambio de plan** para aprobarla o **No aplicar** para rechazarla, indicando el motivo correspondiente.

**Resultado esperado:** Si se aprueba la solicitud, se actualiza el importe recurrente de la empresa y la solicitud pasa a estado *Aprobada*. Si se rechaza, se mantiene el importe anterior y la solicitud pasa a estado *Rechazada*. El solicitante puede consultar el resultado desde `UI-12`.

**Si algo sale mal:**
* *No tienes permisos para aprobar solicitudes:* únicamente podrás consultar las solicitudes a las que tengas acceso.
* *La solicitud ha sido realizada por ti mismo:* deberá ser revisada por otro usuario autorizado.

---

### 4.8. Consultar informes financieros, configurar objetivos y cerrar periodos

**Quién puede realizarla:** Administrador y Superadministrador. El cierre de periodos económicos es exclusivo del Superadministrador.

**Antes de empezar:** Haber iniciado sesión con alguno de los roles autorizados.

**Pasos:**
1. Entra en **Informes financieros (`UI-13`)** desde el menú lateral.
2. Aplica los filtros deseados (*Periodo*, *Cliente*, *Responsable*, *País*, *Estado*, *Tipo* y moneda en *Mostrar en*) para consultar los totales (*Facturado*, *Cobrado*, *Impagado*, *Condonado*) y el detalle de las facturas con su importe original y convertido.
3. **Configurar objetivo:** pulsa **Configurar objetivo**, elige si es *Mensual* o *Anual*, introduce el importe en euros y pulsa **Guardar objetivo**.
4. **Cerrar periodo (Superadministrador):** pulsa **Cerrar periodo**, selecciona un periodo abierto y el formato del paquete para la gestoría (`PDF`, `CSV` o `XLSX`).
5. Revisa la información del periodo antes de pulsar **Confirmar cierre**. Una vez generado el paquete, puedes elegir si deseas enviarlo a la gestoría.

**Resultado esperado:** El nuevo objetivo actualiza la barra de progreso del Panel de control (`UI-02`), conservando la información de los objetivos anteriores.

Al cerrar un periodo, este pasa a estado *Cerrado*, se genera el paquete correspondiente para la gestoría y se restringen las modificaciones ordinarias sobre dicho periodo.

**Si algo sale mal:**
* *El importe del objetivo no es válido:* corrige el importe introducido antes de guardar.
* *El periodo contiene facturas impagadas:* el sistema bloquea el cierre e indica las facturas pendientes que deben resolverse.
* *No deseas cerrar el periodo:* cancela la operación antes de confirmarla. El periodo permanecerá abierto.

---

### 4.9. Administrar permisos, historial, precios y estado del sistema

**Quién puede realizarla:** Administrador (solo pestaña *Permisos de empleados*) y Superadministrador (todas las pestañas).

**Antes de empezar:** Haber iniciado sesión con alguno de los roles autorizados.

**Pasos:**
1. Accede a **Administración (`UI-14`)** desde el menú lateral.
2. **Permisos de empleados:** selecciona un empleado Responsable, marca o desmarca las empresas clientes a las que tendrá acceso y pulsa **Guardar permisos**. Si no deseas aplicar los cambios, cancela la operación antes de guardarlos.
3. **Historial y copias (Superadministrador):** utiliza los filtros disponibles para consultar los registros de auditoría por usuario, tipo o fechas. Pulsa **Revertir** en aquellas acciones que permitan recuperar su estado anterior. Desde el bloque de copias de seguridad puedes pulsar **+ Generar copia ahora** o **Descargar** para consultar las opciones correspondientes.
4. **Tabla de precios (Superadministrador):** modifica los rangos y sus precios mensuales en euros, o añade y elimina filas según sea necesario. Revisa los valores introducidos y pulsa **Guardar tabla** para confirmar la actualización.
5. **Estado del sistema (Superadministrador):** consulta el uso de CPU, memoria, latencia de la API, mensajes en cola, disponibilidad y fecha de la última copia de seguridad. Pulsa **Actualizar métricas** para actualizar la información mostrada.

**Resultado esperado:** Las modificaciones realizadas se confirman mediante un aviso en pantalla y las acciones correspondientes quedan registradas en el historial de auditoría.

Los cambios de permisos determinan las empresas clientes a las que puede acceder cada empleado. La consulta del estado del sistema permite supervisar su funcionamiento y detectar posibles problemas técnicos.

**Si algo sale mal:**
* *Reversión bloqueada por motivos legales:* las acciones que no puedan revertirse por restricciones legales no podrán deshacerse. El sistema mostrará un aviso indicando el motivo.
* *Rangos de precios solapados o con formato incorrecto:* el sistema impide guardar la tabla hasta que se corrijan los valores introducidos.
* *Filtros de fecha erróneos en el historial:* si la fecha «desde» es posterior a «hasta», se muestra un aviso para corregir el rango.

## 5. Problemas frecuentes y ayuda
| Problema | Qué puede hacer el usuario |
|---|---|
| No puedo iniciar sesión con mi correo personal. | Utiliza tu cuenta corporativa terminada en `@turbineh.com`. |
| Mi cuenta se ha bloqueado al iniciar sesión. | Espera los 30 segundos indicados en el botón tras 5 intentos fallidos y vuelve a intentarlo. |
| La sesión se cerró sola mientras trabajaba. | Por seguridad, la sesión caduca tras 15 minutos de inactividad. Vuelve a iniciar sesión en `UI-01`. |
| No veo una empresa cliente o una sección del menú. | Tu rol actual no tiene permisos sobre esa empresa o sección. Solicita acceso a un Administrador. |
| No puedo dar de baja una empresa cliente. | Comprueba en su ficha (`UI-04`) si tiene facturas en estado *Impagada*; deben cobrarse o condonarse antes de la baja. |
| No puedo cerrar un periodo económico en `UI-13`. | Revisa las facturas *Impagadas* que indica el aviso y resuélvelas antes de volver a intentar el cierre. |
| Salí sin guardar una factura adicional en `UI-08`. | Vuelve a entrar en `UI-08`: la aplicación conserva automáticamente tu borrador sin terminar. |
| Necesito deshacer un cambio reciente. | Si eres Superadministrador, accede a `UI-14` → *Historial y copias* y pulsa **Revertir** (siempre que la acción sea legalmente reversible). |

## 6. Cobertura (anexo técnico breve)
| Apartado del manual | Caso de uso | Pantallas |
|---|---|---|
| 2. Primer acceso | CU-01 | UI-01 |
| 3. Visión general de la interfaz | CU-21, CU-19 (parcial), CU-23 | UI-02, UI-11 |
| 4.1. Consultar y gestionar una empresa cliente | CU-06, CU-07, CU-08, CU-10, CU-11, CU-18, CU-22 | UI-03, UI-04 |
| 4.2. Registrar o importar nuevas empresas clientes | CU-04, CU-05 | UI-03, UI-05 |
| 4.3. Consultar facturas, pausar recordatorios y condonar deudas | CU-13, CU-14, CU-15, CU-16 | UI-02, UI-06, UI-07 |
| 4.4. Crear una factura adicional | CU-12 | UI-08 |
| 4.5. Revisar pagos y conciliación externa | CU-20 | UI-09, UI-07 |
| 4.6. Gestionar incidencias, comentarios y notificaciones | CU-21, CU-22, CU-23 | UI-04, UI-10, UI-11 |
| 4.7. Revisar y validar cambios de tarifa de gran tamaño | CU-09 | UI-12, UI-04 |
| 4.8. Consultar informes financieros, objetivos y cerrar periodos | CU-17, CU-19, CU-24 | UI-13, UI-02 |
| 4.9. Administrar permisos, historial, precios y estado del sistema | CU-02, CU-25, CU-26, CU-27, CU-28 | UI-14 |
