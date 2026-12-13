# Patrones de diseño
**Equipo:** Hipos · **Versión:** 1

## 1. Resumen
| ID | Patrón | Categoría | Problema concreto | Elemento afectado |
|---|---|---|---|---|
| PD-01 | Singleton | Creacional | Asegurarse de que no haya más de una instancia de la Configuración del sistema | Clases ConfiguracionSistema |
| PD-02 | Adapter | Estructural | Desacoplar el sistema del servicio de pagos específico que se utilice | PagoManager |
| PD-03 | Observer | Comportamiento | Evitar el acoplamiento entre clases al reaccionar a eventos | Notificaciones, mensajes |
| PD-04 | Command | Comportamiento | Facilitar la opción de revertir operaciones | AuditoríaManager |

## 2. Documentación de cada aplicación
### PD-01 — Singleton en ConfiguracionSistema
**Contexto y trazabilidad: La clase ConfiguracionSistema

**Problema de diseño:** La clase que contiene las variables por defecto y más aspectos configurables del sistema debe ser única y coherente para toda la aplicación. En caso contrario se podría trabajar con valores distintos e inconsistentes.

**Intención y justificación:** Se utiliza Singleton para garantizar que exista una única instancia de ConfiguracionSistema durante la ejecución de la aplicación y proporcionar un punto de acceso común mediante getInstancia().

**Participantes:**
| Rol del patrón | Clase/interfaz concreta | Responsabilidad |
|---|---|---|
| Singleton | ConfiguracionSistema | 	Mantener la única configuración global de la aplicación |

**Estructura:** [Diagrama](../diagrams/PD01.png)

**Comportamiento:** Cuando una parte del sistema necesita consultar o modificar la configuración global, solicita ConfiguracionSistema.getInstancia(). Si todavía no existe una instancia se crea; en las siguientes llamadas se devuelve esa misma instancia. Por tanto, todos los componentes acceden a los mismos valores de configuración.
Por ejemplo, durante la revisión anual de precios, el sistema obtiene la única ConfiguracionSistema, consulta su TablaPrecios y utiliza esos valores para determinar los importes correspondientes.

**Consecuencias:** La principal ventaja es garantizar que todos los componentes utilizan una única configuración global y evitar estados contradictorios dentro de la aplicación. Además, se proporciona un punto de acceso conocido para consultar o modificar esta configuración.
Como inconveniente, Singleton introduce un acceso global a la instancia y genera dependencia respecto a ConfiguracionSistema. Por ello se ha limitado su utilización a esta clase, donde la unicidad sí representa una propiedad real del dominio, en lugar de aplicarlo de forma generalizada a todos los Managers.

**Integración:** [Diagrama de clases actualizado](../entrega2_updated/diagrama_clases.pdf)


### PD-02 - Adapter para el servicio de pagos
**Contexto y trazabilidad:** Clase PagoManager y el servicio de pagos, CU-20

**Problema de diseño:** En principio el servicio de pagos que utilizará el sistema es Stripe, el cual tiene una API específica. Si PagoManager se desarrolla en base a esto, sería problemático en un futuro donde se cambie el proveedor del servicio ya que tendríamos que modificar PagoManager directamente.

**Intención y justificación:** Se utiliza Adapter para estandarizar el input que recibe PagoManager de manera que Stripe no esté directamente acoplado dentro de PagoManager.

**Participantes:**
| Rol del patrón | Clase/interfaz concreta | Responsabilidad |
|---|---|---|
| Cliente | PagoManager | Procesar los pagos recibidos  |
| Target        | ServicioPagos            | Interfaz que es entendida por PagoManager y devuelta por StripeAdapter                              |
| Adapter        | StripeAdapter            | Traduce entre la API de Stripe y lo que espera el sistema                              |
| Adaptado               | API de Stripe                         | Proveedor externo que envía los datos de los pagos                                                                                       |

**Estructura:** [Diagrama](../diagrams/PD02.png)

**Comportamiento:** Cuando PagoManager.sincronizarPagos() necesita consultar nuevos pagos, llama a ServicioPagos.obtenerPagos() sin saber qué proveedor concreto se está utilizando. StripeAdapter realiza la petición correspondiente a Stripe, recibe los datos del proveedor y los transforma al modelo usado internamente. 

**Consecuencias:** PagoManager solo depende de ServicioPagos, por lo que desconoce las particularidades de Stripe.
También mejora la capacidad de prueba, ya que puede sustituirse StripeAdapter por una implementación simulada de ServicioPagos. Un cambio futuro que facilita es si se cambia el proveedor solo habría que crear una nueva clase Adapter sin modificar la lógica de negocio interna.

**Integración:** [Diagrama de clases actualizado](../entrega2_updated/diagrama_clases.pdf)
[Diagrama  CU-20 actualizado](../entrega2_updated/CU-20.png)


### PD-03 - Observer
**Contexto y trazabilidad:** FacturaManager, PagoManager, EmpresaManager, MensajeManager, NotificacionManager, AuditoriaManager, CU-04, CU-20, CU-22 

**Problema de diseño:** 
En el diseño anterior, los Managers que realizan una operación pueden necesitar llamar directamente a otros Managers para provocar todas sus consecuencias.
Por ejemplo, FacturaManager podría depender directamente de MensajeManager, NotificacionManager y AuditoriaManager, lo cual genera un acoplamiento elevado ya que cada vez que se añade una nueva reacción a un evento, habría que modificar también la clase que lo produce.
Por ejemplo, si en el futuro se quisiera registrar métricas cada vez que se confirma un pago, habría que añadir una nueva dependencia y modificar FacturaManager.

**Intención y justificación:** Con el patrón Observer, los managers que realizan las operaciones principales como PagoManager o FacturaManager publican un evento. Un componente intermedio, GestorEventos, comunica los eventos a los observadores registrados. Cada uno de estos observadores implementa la interfaz ObservadorEvento y reacciona de forma independiente.

**Participantes:**
| Rol del patrón | Clase/interfaz concreta | Responsabilidad |
|---|---|---|
| Gestor | GestorEventos | Mantener los observadores registrados y distribuir los eventos. |
| Interfaz       | ObservadorEvento              | Interfaz que implementan todos los observadores.                                                                |
| Observador               | MensajeManager, NotificacionManager, AuditoriaManager, FacturaManager                              | Clases que reaccionan a determinados eventos                                                                                                                |
| Productor de eventos                         | EmpresaManager, FacturaManager, PagoManager, EmpresaCliente, Comentario                                                                                   | Publicar eventos                                                                                                                                                            |
| Evento                                             | EventoSistema                                                                                                                              | Representar el hecho ocurrido y transportar la información necesaria.                                                                                                                                                                            |

**Estructura:** [Diagrama](../diagrams/PD03.png)

**Comportamiento:** Por ejemplo, EmpresaManager crea una empresa y publica el evento EMPRESA_CREADA. Gestor Eventos lo comunica a todos los observadores registrados. AuditoriaManager registra la acción y Factura manager crea la factura prorrateada y publica el evento FACTURA_CREADA. Gestor eventos lo comunica a todos los observadores registrados. MensajeManager genera el mensaje correspondiente y AuditoriaManager registra la acción.

**Consecuencias:** La principal ventaja del patrón es la reducción del acoplamiento entre las clases que realizan operaciones de negocio y las clases que reaccionan ante ellas. PagoManager y FacturaManager dejan de necesitar referencias directas a todos los componentes que ejecutan acciones secundarias. Si más adelante se añade otro efecto secundario al crear una factura, no hace falta tocar el código de FacturaManager.

**Integración:** [Diagrama de clases actualizado](../entrega2_updated/diagrama_clases.pdf)
[Diagrama  CU-04 actualizado](../entrega2_updated/CU-04.png)
[Diagrama  CU-20 actualizado](../entrega2_updated/CU-20.png)
[Diagrama  CU-22 actualizado](../entrega2_updated/CU-22.png)


### PD-04 - Command
**Contexto y trazabilidad:** AuditoriaManager, RegistroAccion, CU-28, CU-26

**Problema de diseño:** Las distintas operaciones reversibles no se deshacen de la misma manera ya sea revertir una modificación de precios, un cambio de configuración o una operación sobre una empresa requiere ejecutar acciones diferentes. Si AuditoriaManager tuviera que conocer directamente cómo revertir cada posible operación, terminaría acumulando lógica condicional, por lo que cada nueva operación obligaría a modificar AuditoriaManager.

**Intención y justificación:** Command permite encapsular cada operación como un objeto que conoce tanto cómo ejecutarse como, cuando sea posible, cómo deshacerse y de esta forma AuditoriaManager puede trabajar con una abstracción común en lugar de contener la lógica específica de cada tipo de acción.

**Participantes:**
| Rol del patrón | Clase/interfaz concreta | Responsabilidad |
|---|---|---|
| Command | AccionCommand | Tiene métodos genéricos como ejecutrar() y deshacer() |
| Comandos concretos        | ModificarEmpresaCommand, AplicarDescuentoCommand, etc              | Encapsula una acción definiendo su deshacer()                                                      |
| Invocador                          | AuditoriaManager                                                                   | Llama el deshacer() de ese comando al revertirlo                                                                                                   |
| Registro                                   | RegistroAccion                                                                                   | Mantiene la información de la operación para el historial                                                                                                                                                   |

**Estructura:** [Diagrama](../diagrams/PD04.png)

**Comportamiento:** Cuando se ejecuta una operación reversible, esta se representa mediante un AccionCommand.
Por ejemplo, un cambio en la tabla de precios puede realizarse mediante CambiarPrecioCommand. El comando conserva la información necesaria para ejecutar el cambio y, si está permitido, restaurar posteriormente el valor anterior.
AuditoriaManager registra la acción mediante RegistroAccion. Si un usuario solicita posteriormente su reversión y la operación está marcada como reversible, el sistema utiliza el comando asociado y ejecuta deshacer().
De esta forma AuditoriaManager no necesita conocer cómo se revierte específicamente cada operación.

**Consecuencias:** Facilita añadir nuevas operaciones, aunque requiere más clases y distinguir cuáles son reversibles. Un cambio futuro es simplemente añadir una nueva operación reversible, solo definimos su Command sin tocar AuditoriaManager.

**Integración:** [Diagrama de clases actualizado](../entrega2_updated/diagrama_clases.pdf)
[Diagrama  CU-26 actualizado](../entrega2_updated/CU-26.png)
[Diagrama  CU-28 actualizado](../entrega2_updated/CU-28.png)

## 3. Evolución del diseño

| Artefacto anterior | Cambio | Motivo / patrón | Versión o enlace actualizado |
|---|---|---|---|
| Diagrama de clases | Incorporación de las nuevas clases y relaciones de los patrones y revisión de Singleton | PD-01, PD-02, PD-03, PD-04 | [Diagrama de clases actualizado](../entrega2_updated/diagrama_clases.pdf) |
| CU-04 | Creación de factura inicial mediante eventos | PD-03 Observer | [CU-04 actualizado](../entrega2_updated/CU-04.png) |
| CU-20 | Adaptación de Stripe y gestión de consecuencias mediante eventos | PD-02 Adapter, PD-03 Observer | [CU-20 actualizado](../entrega2_updated/CU-20.png) |
| CU-22 | Notificaciones y auditoría mediante eventos | PD-03 Observer | [CU-22 actualizado](../entrega2_updated/CU-22.png) |
| CU-26 | Cambio de precios encapsulado como comando | PD-04 Command | [CU-26 actualizado](../entrega2_updated/CU-26.png) |
| CU-28 | Reversión de acciones mediante comandos | PD-04 Command | [CU-28 actualizado](../entrega2_updated/CU-28.png) |
| Explicación del diagrama de clases | Editada la documentación para reflejar los cambios | PD-01, PD-02, PD-03, PD-04 | [Documentación de clases actualizada](../entrega2_updated/Explicacion-diagrama-clases-actualizada.pdf) |

