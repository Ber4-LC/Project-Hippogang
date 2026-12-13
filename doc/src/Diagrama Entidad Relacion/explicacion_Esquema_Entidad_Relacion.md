# Modelo físico de datos

## Alcance
El modelo de datos da soporte a nuestra aplicación de generación y envío de facturas, así como de 
mensajería entre usuarios de la empresa y entre representantes de los clientes. En él se guardan las 
facturas de cada cliente, así como la información de los usuarios que usan la aplicación y de las empresas 
con sus respectivos contactos que se han dado de alta en el servicio.  Además se almacenarán los 
mensajes, comentarios y solicitudes que se realicen, así como las acciones que realizan los usuarios 
dentro de la aplicación. 

## Estructura del modelo
### Clientes, contactos y suscripciones
Este bloque centraliza a las empresas clientes, las personas que tratan con ellas, las condiciones económicas de su servicio y la configuración de recordatorios. 
- EMPRESA_CLIENTE: Entidad eje de buena parte del esquema (ID como PK). Guarda datos fiscales y de negocio (Nombre_comercial, NIF, Razón_social, Domicilio_fiscal, País, Moneda_trabajo, Fecha_alta, Sector, Activa) y enlaza mediante claves foráneas con SUSCRIPCIÓN, PLANTILLA y CONFIGURACION_RECORDATORIOS.  
- CONTACTO: Representa personas de contacto (ID como PK) con campos como Contacto, Nombre_completo, Email, Teléfono, Rol y Comunicaciones_administrativas. 
- representa2: Tabla intermedia (EMPRESA_CLIENTE_ID, CONTACTO_ID) que resuelve la relación muchos-a-muchos entre empresas clientes y contactos. 
- SUSCRIPCIÓN: Recoge el plan o acuerdo activo/histórico (ID como PK) con Estado, Fecha_inicio, Descuento, Fecha_fin_descuento e Importe_mensual.
- RANGO_PRECIO: Define tramos tarifarios (ID como PK) según INGRESO_MINIMO, INGRESO_MAXIMO y PRECIO. 
- CONFIGURACION_RECORDATORIOS: Almacena parámetros de recordatorios (ID como PK), como DIAS_INICIALES y FRECUENCIA_POSTERIOR_DIAS. 

### Facturación, cobros y documentación
Es el corazón operativo de la aplicación de facturación, donde se emiten las facturas, se detallan sus importes, se registran cobros y se adjuntan ficheros. 
- FACTURA: Cabecera de la factura (ID como PK) con Importe, Tipo, Estado_pago, Archivo_adjunto, Fecha_emisión, Fecha_vencimiento y MONEDA. Incluye FK hacia EMPRESA_CLIENTE (EMPRESA_CLIENTE_ID). 
- CONCEPTO_FACTURA: Líneas o conceptos asociados a una factura (ID como PK), con DESCRIPCION, IMPORTE y NUMERO, y FK hacia FACTURA (FACTURA_ID).
- PAGO: Registra cobros o movimientos vinculados a una factura (ID como PK), incluyendo Importe, Fecha, Estado, Referencia y Origen, con FK hacia FACTURA (FACTURA_ID). 
- ARCHIVO: Gestiona documentos adjuntos (ID como PK) con Formato, Nombre y Contenido, vinculados mediante FK a FACTURA (FACTURA_ID). 
- administra: Tabla puente (USUARIO_ID, FACTURA_ID) que asocia usuarios con facturas (por ejemplo, para gestión o control administrativo).

### Periodos económicos y gestoría 
Agrupa el control contable-económico por tramos de tiempo y la generación de documentación empaquetada para asesoría o gestoría.
- PERIODO_ECONÓMICO: Define un intervalo de gestión (ID como PK) con Fecha_inicio, Fecha_fin, Fecha_cierre, Objetivo, Tipo, Estado, Total_facturado, Total_recaudado y Total_pendiente.
- PAQUETE_GESTORÍA: Representa exportaciones o lotes generados para gestoría (ID como PK), con Formato, Fecha_generación, Referencia_archivo y PERIODO_ECONÓMICO_ID (FK hacia PERIODO_ECONÓMICO).

### Comunicaciones y planti las 
Cubre los envíos de mensajes (por ejemplo, avisos o comunicaciones ligadas a clientes y facturas) y las plantillas reutilizables. 
- 
MENSAJE: Almacena las comunicaciones (ID como PK) con Contenido, Estado, Tipo, Destinatarios y Fecha_envío, además de claves foráneas hacia FACTURA (FACTURA_ID) y EMPRESA_CLIENTE (EMPRESA_CLIENTE_ID). 
- PLANTILLA: Guarda textos base (ID como PK) mediante NOMBRE, ASUNTO, CONTENIDO e IDIOMA, con referencia MENSAJE_ID (FK hacia MENSAJE). 
- envía: Tabla intermedia (MENSAJE_ID, CONTACTO_ID) que relaciona los mensajes enviados con los contactos destinatarios.

### Incidencias, solicitudes y seguimiento
Modela la resolución de incidencias, peticiones de aprobación, conversaciones mediante comentarios y notificaciones internas. 
- INCIDENCIA: Registra problemas o incidencias (ID como PK) con Contenido, Estado, Fecha_creación, Empresa, Responsable y Prioridad, vinculada a USUARIO (USUARIO_ID) y EMPRESA_CLIENTE (EMPRESA_CLIENTE_ID).
- SOLICITUD_APROBACIÓN: Gestiona peticiones sujetas a aprobación (PK ID), con Descripción, Importe, Fecha_solicitud, Comentario, ESTADO y referencias a USUARIO (USUARIO_ID, USUARIO_ID2) y EMPRESA_CLIENTE (EMPRESA_CLIENTE_ID). 
-COMENTARIO: Añade anotaciones o respuestas (ID como PK) con Mensaje, Tipo, Empresa y Fecha_creación, referenciando a USUARIO (USUARIO_ID), INCIDENCIA (INCIDENCIA_ID) y EMPRESA_CLIENTE (EMPRESA_CLIENTE_ID). 
- NOTIFICACIÓN: Representa avisos (ID como PK) con Mensaje, Fecha, Leída, Resuelta e INCIDENCIA_ID (FK hacia INCIDENCIA). 
- recibe y relacionadas2: Tablas intermedias que conectan USUARIO con NOTIFICACIÓN (recibe) y NOTIFICACIÓN con COMENTARIO (relacionadas2). 

### Usuarios, accesos y auditoría 
Abarca a los usuarios internos/operadores del sistema, sus vínculos con clientes y comentarios, y el registro de actividad. 
- USUARIO: Entidad principal de usuario (ID como PK) con Nombre_Completo, Contraseña_HASH, Correo y Rol. 
- ACCIÓN: Tabla de registro o auditoría (ID como PK) con Fecha, Detalles, Resultado, Automático, Entidad_afectada e ID_Entidad. 
- representa y menciona: Tablas intermedias que vinculan USUARIO con EMPRESA_CLIENTE (representa) y USUARIO con COMENTARIO (menciona). 

### Administración y respaldo (Mantenimiento) 
Cubre el control técnico de las copias de seguridad del sistema (parcialmente cortada en el borde derecho del diagrama). 
- COPIA_DE_SEGURIDAD: Registra los respaldos realizados (ID como PK), con campos como Fecha, Estado y Referencia_archivo. En el diagrama no muestra relaciones directas con otras tablas, funcionando como un registro independiente de mantenimiento. 

## Justificación del modelo
Relaciones 1:N
- SUSCRIPCIÓN → EMPRESA_CLIENTE (EMPRESA_CLIENTE.SUSCRIPCIÓN_ID): Vincula una suscripción con las empresas cliente que la tienen asignada, permitiendo que una misma suscripción pueda asociarse a más de una empresa cliente. Una suscripción puede no tener ninguna empresa asociada.
- PLANTILLA → EMPRESA_CLIENTE (EMPRESA_CLIENTE.PLANTILLA_ID): Asocia una plantilla con las empresas cliente que la utilizan, de modo que varias empresas puedan compartir una misma plantilla.
- CONFIGURACION_RECORDATORIOS → EMPRESA_CLIENTE (EMPRESA_CLIENTE.CONFIGURACION_RECORDATORIOS_ID): Conecta la configuración de recordatorios con las empresas cliente que aplican esos plazos o frecuencias. Cada empresa tiene asociado una configuración, si no se especifica, se le asignará la configuración por defecto.
- EMPRESA_CLIENTE → FACTURA (FACTURA.EMPRESA_CLIENTE_ID): Relaciona cada factura con la empresa cliente a la que corresponde, permitiendo que un cliente tenga múltiples facturas. Cada factura tiene que estar relacionada con una empresa.
- FACTURA → CONCEPTO_FACTURA (CONCEPTO_FACTURA.FACTURA_ID): Vincula cada línea o concepto de detalle con la factura a la que pertenece, permitiendo que una factura tenga varios conceptos.
- FACTURA → PAGO (PAGO.FACTURA_ID): Asocia los pagos registrados con la factura correspondiente, permitiendo uno o varios cobros por factura.
- FACTURA → ARCHIVO (ARCHIVO.FACTURA_ID): Conecta los archivos adjuntos con la factura a la que pertenecen, permitiendo adjuntar varios ficheros a una misma factura.
- PERIODO_ECONÓMICO → PAQUETE_GESTORÍA (PAQUETE_GESTORÍA.PERIODO_ECONÓMICO_ID): Vincula los paquetes generados para gestoría con el periodo económico al que corresponden.
- EMPRESA_CLIENTE → MENSAJE (MENSAJE.EMPRESA_CLIENTE_ID): Asocia los mensajes enviados o registrados con la empresa cliente vinculada.
- FACTURA → MENSAJE (MENSAJE.FACTURA_ID): Conecta los mensajes con una factura concreta cuando la comunicación está ligada a ella.
- MENSAJE → PLANTILLA (PLANTILLA.MENSAJE_ID): Referencia un mensaje desde la plantilla asociada en el modelo relacional.
- USUARIO → INCIDENCIA (INCIDENCIA.USUARIO_ID): Vincula una incidencia con el usuario asociado a ella en el sistema.
- EMPRESA_CLIENTE → INCIDENCIA (INCIDENCIA.EMPRESA_CLIENTE_ID): Relaciona una incidencia con la empresa cliente afectada o implicada.
- USUARIO → SOLICITUD_APROBACIÓN (SOLICITUD_APROBACIÓN.USUARIO_ID y USUARIO_ID2): Conecta las solicitudes de aprobación con los usuarios implicados en la petición o gestión de la misma.
- EMPRESA_CLIENTE → SOLICITUD_APROBACIÓN (SOLICITUD_APROBACIÓN.EMPRESA_CLIENTE_ID): Asocia la solicitud de aprobación con la empresa cliente correspondiente.
- USUARIO → COMENTARIO (COMENTARIO.USUARIO_ID): Vincula cada comentario con el usuario que lo genera o se asocia a él.
- INCIDENCIA → COMENTARIO (COMENTARIO.INCIDENCIA_ID): Relaciona los comentarios con la incidencia sobre la que se realiza el seguimiento.
- EMPRESA_CLIENTE → COMENTARIO (COMENTARIO.EMPRESA_CLIENTE_ID): Asocia un comentario con la empresa cliente vinculada al registro.
- INCIDENCIA → NOTIFICACIÓN (NOTIFICACIÓN.INCIDENCIA_ID): Conecta las notificaciones generadas con la incidencia que las origina.

Relaciones N:M
- EMPRESA_CLIENTE ↔ CONTACTO (tabla representa2): Permite vincular múltiples contactos con múltiples empresas cliente, resolviendo la relación mediante las claves foráneas EMPRESA_CLIENTE_ID y CONTACTO_ID.
- USUARIO ↔ FACTURA (tabla administra): Relaciona usuarios con facturas a las que están asociados en tareas de administración o control mediante USUARIO_ID y FACTURA_ID.
- MENSAJE ↔ CONTACTO (tabla envía): Conecta cada mensaje con uno o varios contactos destinatarios y viceversa a través de MENSAJE_ID y CONTACTO_ID.
- USUARIO ↔ NOTIFICACIÓN (tabla recibe): Vincula los usuarios con las notificaciones que reciben mediante USUARIO_ID y NOTIFICACIÓN_ID.
- NOTIFICACIÓN ↔ COMENTARIO (tabla relacionadas2): Asocia notificaciones con comentarios relacionados entre sí mediante NOTIFICACIÓN_ID y COMENTARIO_ID.
- USUARIO ↔ EMPRESA_CLIENTE (tabla representa): Relaciona usuarios con empresas cliente a las que representan o con las que se vinculan a través de USUARIO_ID y EMPRESA_CLIENTE_ID.
- USUARIO ↔ COMENTARIO (tabla menciona): Conecta comentarios con los usuarios mencionados en ellos mediante USUARIO_ID y COMENTARIO_ID.


## Reglas y restricciones
Atributos obligatorios mostrados en la base de datos. La mayoría de los atributos necesitan estar presentes para cada entidad y necesitan ser almacenados. <br><br>
El correo de los usuarios debe acabar en el campo de la empresa (Correo LIKE '%@turbineh.com') en la entidad USUARIO.<br><br>
El atributo Rol en la entidad USUARIO debe ser RESPONSABLE, ADMIN o SUPERADMIN (Rol IN ('RESPONSABLE','ADMIN','SUPERADMIN')).<br><br>
El atributo Tipo de COMENTARIO debe ser NORMAL o NOTA_ADMINISTRATIVA (Tipo IN ('NORMAL','NOTA_ADMINISTRATIVA')).<br><br>
El atributo Estado en la entidad PAGO debe ser CONFIRMADO o REQUIERE_CONCILIACION (Estado IN ('CONFIRMADO','REQUIERE_CONCILIACION')).<br><br>
El atributo Estado en la entidad MENSAJE debe ser EN_COLA, ENVIADO, ENTREGADO, FALLIDO o REINTENTADO (Estado IN ('EN_COLA', 'ENVIADO', 'ENTREGADO', 'FALLIDO', 'REINTENTADO')).<br><br>
El atributo Tipo en la entidad MENSAJE debe ser FACTURA_ADICIONAL, FACTURA_RECURRENTE, RECORDATORIO, CONFIRMACION_PAGO, AVISO_CAMBIO_PRECIOS o OTROS (Tipo IN ('FACTURA_ADICIONAL', 'FACTURA_RECURRENTE', 'RECORDATORIO', 'CONFIRMACION_PAGO', 'AVISO_CAMBIO_PRECIOS', 'OTROS')).<br><br>
El atributo Estado en la entidad SUSCRIPCION debe ser ACTIVA, PAUSADA o CANCELADA (Estado IN ('ACTIVA', 'PAUSADA', 'CANCELADA')).<br><br>
El atributo Estado en la entidad COPIA_SEGURIDAD debe ser GENERANDO, DISPONIBLE o FALLIDA (Estado IN ('GENERANDO', 'DISPONIBLE', 'FALLIDA')).<br><br>
El atributo Estado en la entidad INCIDENCIA debe ser ABIERTA, EN_PROCESO o SOLUCIONADA (Estado IN ('ABIERTA', 'EN_PROCESO', 'SOLUCIONADA')).<br><br>
El atributo Prioridad en la entidad INCIDENCIA debe ser BAJA, MEDIA o ALTA (Estado IN ('BAJA', 'MEDIA', 'ALTA')).<br><br>
El atributo Estado en la entidad SOLICITUD_APROBACION debe ser PENDIENTE, APROBADA o RECHAZADA (Estado IN ('PENDIENTE', 'APROBADA', 'RECHAZADA')).<br><br>
El atributo Estado en la entidad PERIODO_ECONOMICO debe ser ABIERTO o CERRADO (Estado IN ('ABIERTO', 'CERRADO')).<br><br>
El atributo Tipo en la entidad PERIODO_ECONOMICO debe ser MENSUAL, TRIMESTRAL o ANUAL (Estado IN ('MENSUAL', 'TRIMESTRAL', 'ANUAL')).<br><br>
En la entidad PERIODO_ECONOMICO el atributo Fecha_fin debe ser mayor que Fecha_inicio (Fecha_fin >= Fecha_inicio).<br><br>
En la entidad SUSCRIPCION el atributo Fecha_fin_descuento debe ser mayor que Fecha_inicio (Fecha_fin_descuento >= Fecha_inicio).<br><br>

## Trazabilidad
| Requisitos/casos | Tablas/columnas | Observación |
|---|---|---|
| FR-02, NFR-03 | COPIA_DE_SEGURIDAD (ID, Fecha, Estado, Referencia_archivo) | Registro de copias de seguridad y referencia de archivo; la seguridad de comunicaciones/URLs fiscales corresponde a arquitectura/transporte. |
| FR-03 | ACCION (ID, Fecha, Resultado, Detalles, Automatico, Entidad_afectada, ID_Entidad) | Trazabilidad de procesos automáticos (Automatico) y acciones sobre entidades. |
| FR-04, FR-33 | RANGO_PRECIO (ID, INGRESO_MINIMO, INGRESO_MAXIMO, PRECIO), SUSCRIPCION (Importe_mensual) | Rangos de ingresos/precios y ajuste periódico de importes recurrentes. |
| FR-06, UR-06, FR-39 | EMPRESA_CLIENTE (ID, Nombre_comercial, NIF, Razón_social, Domicilio_fiscal, País, Moneda_trabajo, Fecha_alta, Sector, Activa), CONTACTO | Registro y consulta de empresas clientes y contactos para detección de duplicados y campos obligatorios. |
| FR-07, BR-02, UR-03 | representa (USUARIO_ID, EMPRESA_CLIENTE_ID), USUARIO (ID), EMPRESA_CLIENTE (ID) | Asignación de empleados a empresas clientes y control de acceso por asignación/rol. |
| FR-08, RB-07, FR-60 | EMPRESA_CLIENTE (Activa), USUARIO (ID, Nombre_Completo, Correo) | Conservación de registros históricos al dar de baja o anonimizar datos sin invalidar facturas pasadas. |
| FR-09, FR-20, FR-65 | SUSCRIPCION (ID, Estado, Fecha_inicio, Descuento, Fecha_fin_descuento, Importe_mensual), CONFIGURACION_RECORDATORIOS (ID, DIAS_INICIALES, FRECUENCIA_POSTERIOR_DIAS), EMPRESA_CLIENTE (Fecha_alta, SUSCRIPCION_ID, CONFIGURACION_RECORDATORIOS_ID) | Importes recurrentes, descuentos/pruebas, frecuencia de recordatorios y cálculo prorrateado inicial según fecha de alta. |
| FR-12, FR-21, FR-28, FR-30, FR-32, RB-06 | MENSAJE (ID, Contenido, Estado, Tipo, Destinatarios, Fecha_envio, FACTURA_ID, EMPRESA_CLIENTE_ID), PLANTILLA (ID, NOMBRE, ASUNTO, CONTENIDO, IDIOMA, MENSAJE_ID), envia (MENSAJE_ID, CONTACTO_ID) | Envío de facturas, recordatorios y confirmaciones, con estado, destinatarios registrados e idioma/plantilla. |
| FR-13, FR-15, FR-16, FR-27, FR-44, FR-50, FR-58, NFR-25, RB-04, RB-08 | FACTURA (ID, Importe, Tipo, Estado_pago, Archivo_adjunto, Fecha_emisión, Fecha_vencimiento, EMPRESA_CLIENTE_ID, MONEDA), CONCEPTO_FACTURA (ID, DESCRIPCION, IMPORTE, FACTURA_ID), administra (USUARIO_ID, FACTURA_ID) | Emisión, consulta, filtrado, líneas/conceptos, moneda e importes de facturas mensuales, adicionales o prorrateadas. |
| FR-14, NFR-02 | USUARIO (ID, Nombre_Completo, Contraseña_HASH, Correo, Rol) | Credenciales (Correo, Contraseña_HASH) y control de privilegios según Rol. |
| FR-18, FR-54 | CONTACTO (ID, Contacto, Nombre_completo, Email, Teléfono, Tipo, Comunicaciones_administrativas, EMPRESA_CLIENTE_ID), representa2 (EMPRESA_CLIENTE_ID, CONTACTO_ID) | Gestión de contactos de la empresa y consulta de preferencia para comunicaciones administrativas. |
| FR-19, FR-24, FR-35, FR-64 | NOTIFICACION (ID, Mensaje, Fecha, Leida, Resuelta, INCIDENCIA_ID), recibe (USUARIO_ID, NOTIFICACION_ID), menciona (USUARIO_ID, COMENTARIO_ID), relacionadas2 (NOTIFICACION_ID, COMENTARIO_ID) | Notificaciones de eventos, incidencias o pagos anómalos, marcas de lectura/resolución y menciones en comentarios. |
| FR-23, UR-04 | INCIDENCIA (ID, Contenido, Estado, Fecha_creacion, Empresa, Responsable, Prioridad, USUARIO_ID, EMPRESA_CLIENTE_ID) | Gestión de incidencias asociadas a empresas clientes y usuarios responsables. |
| FR-25, NFR-12 | ARCHIVO (ID, Formato, Nombre, Contenido, FACTURA_ID), FACTURA (Archivo_adjunto) | Archivos adjuntos asociados a facturas; límites de tamaño y validación de archivos corresponden a la aplicación. |
| FR-29, BR-03 | PAGO (ID, Importe, Fecha, Estado, Referencia, Origen, FACTURA_ID), FACTURA (Estado_pago) | Registro y seguimiento de pagos, referencias, orígenes y estado de cobro/deuda de facturas. |
| FR-43, FR-51, FR-52, BR-05, NFR-13 | PERIODO_ECONOMICO (ID, Fecha_inicio, Fecha_fin, Fecha_cierre, Objetivo, Tipo, Estado, Total_facturado, Total_recaudado, Total_pendiente) | Objetivos económicos, cierre de periodos, control de cambios y agregados base para informes y dashboard. |
| FR-47, FR-48, FR-49 | SOLICITUD_APROBACION (ID, Descripcion, Importe, Fecha_solicitud, Comentario, USUARIO_ID, USUARIO_ID2, ESTADO, EMPRESA_CLIENTE_ID) | Solicitudes y aprobaciones vinculadas a empresa y usuarios (USUARIO_ID, USUARIO_ID2) con importe y estado. |
| FR-53, FR-55 | PAQUETE_GESTORIA (ID, Formato, Fecha_generacion, Referencia_archivo, PERIODO_ECONOMICO_ID) | Paquetes generados para gestoría asociados a un periodo económico; el registro detallado de exportaciones corresponde a aplicación/auditoría. |
| FR-59 | COMENTARIO (ID, Contenido, Tipo, Empresa, Fecha_creacion, USUARIO_ID, INCIDENCIA_ID, EMPRESA_CLIENTE_ID) | Comentarios diferenciados por Tipo sobre incidencias o empresas clientes. |

## Flujo resumen del proceso
El ciclo de trabajo del sistema gira en torno a la configuración de la empresa cliente, la emisión de facturas y el seguimiento operativo y contable asociado.
- Alta y configuración de clientes: Se registran las empresas cliente junto con sus contactos, usuarios vinculados, suscripciones, plantillas y pautas de recordatorios. 
- Emisión, cobro y documentación de facturas: Se generan las facturas asociadas a la empresa cliente y a los usuarios que las administran, desglosando sus líneas o conceptos, registrando los cobros realizados por la pasarela de pago y adjuntando archivos relacionados.
- Comunicaciones, incidencias y aprobaciones: A partir de clientes, facturas o incidencias, se envían mensajes y notificaciones, se añaden comentarios y se tramitan peticiones de aprobación.
- Cierre económico, gestoría y mantenimiento: Los importes y estados se agrupan por periodos para generar paquetes destinados a gestoría, mientras la actividad queda trazada en el registro de acciones y los respaldos se controlan mediante copias de seguridad. 

## Decisiones abiertas
Indicar aquí supuestos, alternativas descartadas o preguntas al cliente.
