# APROVECHA - RESERVA DE EXCEDENTES ALIMENTARIOS

## Miembros del grupo L8-04 

1. Vidal Jiménez, Irene
2. Llamas Marín, Nicolás  

## 1. Introducción al problema

Actualmente, muchos establecimientos, como cafeterías, panaderías y pequeños restaurantes, tienen al final del día excedentes de alimentos que no llegan a venderse y que pueden acabar desperdiciándose. Por otro lado, hay personas que estarían interesadas en comprar estos productos a un precio más económico, pero no siempre conocen qué negocios tienen ofertas disponibles o cuándo pueden recogerlas.

Para dar solución a este problema, se propone 'Aprovecha', una aplicación que permite a los establecimientos ofrecer packs de excedentes alimentarios a un precio reducido y a los clientes consultar y reservar los que les interesen. Cada oferta incluirá información sobre el contenido del pack, los alérgenos, los precios, las unidades disponibles y el horario de recogida.

Además, la aplicación permitirá consultar las reservas y el estado de ellas, organizar las recogidas y conocer la actividad de los establecimientos. El pago se realizará directamente en el negocio cuando el cliente recoja los productos, por lo que no se incluirán pagos en línea ni entregas a domicilio.
        
## 2. Glosario de términos

- **Cancelación:** Anulación de una reserva pendiente antes del inicio de la primera franja de recogida de los packs incluidos.

- **Cliente:** Persona registrada que consulta ofertas, reserva packs y los recoge en el establecimiento.

- **Descripción del contenido:** Información facilitada por el negocio sobre los productos que forman parte de un pack.

- **Establecimiento:** Cafetería, panadería o pequeño restaurante que ofrece sus excedentes mediante la plataforma.

- **Estado de la reserva:** Situación en la que se encuentra una reserva: pendiente, recogida o cancelada.

- **Excedente alimentario:** Producto que no se ha vendido durante la jornada y que el establecimiento considera apto para ofrecer para su consumo.

- **Fecha de recogida:** Día al que corresponde la oferta y en el que se recogerán los packs reservados.

- **Franja de recogida:** Intervalo definido por una hora de inicio y una hora de fin durante el cual se recoge un pack.

- **Historial de reservas:** Conjunto de reservas anteriores y actuales de un cliente.

- **Importe total:** Suma de los importes de todas las líneas de una reserva.

- **Información de alérgenos:** Información proporcionada por el establecimiento sobre los alérgenos de los productos ofrecidos.

- **Línea de reserva:** Registro que relaciona una reserva con un pack e indica cuántas unidades de ese pack se han reservado y el importe acordado por todas ellas al confirmar la reserva.

- **Oferta:** Publicación de un pack para una fecha concreta, con un precio, una disponibilidad y una franja de recogida.

- **Pack:** Conjunto de productos que se ofrece como una única unidad de venta.

- **Personal del establecimiento:** Usuarios asociados a un negocio que mantienen sus ofertas y atienden las recogidas.

- **Precio de referencia:** Precio habitual del contenido del pack, indicado por el establecimiento.

- **Precio reducido:** Importe que debe pagar el cliente por una unidad del pack ofrecido.

- **Reserva:** Solicitud confirmada de uno o varios packs de un mismo establecimiento para una misma fecha.

- **Reserva cancelada:** Reserva anulada cuyas unidades se han devuelto a la disponibilidad de las ofertas.

- **Reserva pendiente:** Reserva confirmada que todavía no se ha recogido ni cancelado.

- **Reserva recogida:** Reserva cuyos productos han sido entregados y cuyo importe se ha cobrado.

- **Reseña:** Puntuación y comentario de un cliente sobre una reserva recogida.

- **Tipo de pack:** Clasificación de la oferta: panadería, comida preparada o productos variados.

- **Unidades disponibles:** Cantidad de packs que todavía pueden reservarse.

## 3. Visión general del sistema

### 3.1. Requisitos generales

#### R.G.01. CENTRALIZACIÓN DE OFERTAS

El sistema deberá reunir las ofertas de los establecimientos participantes mediante la entidad Pack, para que los clientes puedan consultar los excedentes alimentarios disponibles y comparar sus características y precios.

#### R.G.02. GESTIÓN DE USUARIOS Y PERMISOS

El sistema deberá distinguir entre clientes, personal de los establecimientos y administradores mediante la información de la entidad Usuario, para que cada tipo de usuario acceda únicamente a las funciones y los datos que le correspondan.

#### R.G.03. CONTROL DE OFERTAS Y DISPONIBILIDAD

El sistema deberá conservar la información de los packs y mantener actualizadas sus unidades disponibles, teniendo en cuenta las reservas y cancelaciones, para evitar que se reserven más unidades de las existentes.

#### R.G.04. GESTIÓN Y SEGUIMIENTO DE RESERVAS

El sistema deberá almacenar la información de las reservas y sus líneas mediante las entidades Reserva y Línea de Reserva, para conocer los packs solicitados, sus cantidades, sus importes y el estado de cada reserva.

#### R.G.05. CONSULTA DE ACTIVIDAD Y VALORACIONES

El sistema deberá permitir consultar la actividad de los establecimientos y las reseñas registradas mediante las entidades Reserva, Línea de Reserva y Reseña, para conocer las unidades entregadas, los importes correspondientes y las valoraciones de los clientes.

### 3.2. Usuarios del sistema
#### 3.2.1. Usuario cliente

El cliente es la persona que utiliza la plataforma para encontrar y reservar packs.

Sus principales necesidades son:

- Conocer los establecimientos participantes.
- Consultar las ofertas disponibles.
- Revisar el contenido y la información de alérgenos.
- Comparar precios.
- Conocer las condiciones de recogida.
- Consultar sus reservas pendientes.
- Revisar su historial.
- Publicar una reseña después de recoger una reserva.

El cliente tendrá acceso al detalle de sus propias reservas.

#### 3.2.2. Usuario personal del establecimiento

El personal está formado por los empleados que utilizan la plataforma en representación de un negocio.

Cada empleado estará asociado a un único establecimiento, que podrá tener varios empleados.

Sus principales necesidades son:

- Mantener la información de las ofertas.
- Consultar las unidades disponibles.
- Identificar las reservas pendientes.
- Consultar los packs y cantidades de cada reserva.
- Registrar las recogidas una vez realizada la entrega y el cobro.
- Consultar la actividad anterior del negocio.

El personal accederá a la información operativa del establecimiento al que pertenece.

#### 3.2.3. Usuario administrador

El administrador supervisa los usuarios y establecimientos de la plataforma.

Sus principales necesidades son:

- Consultar los usuarios registrados.
- Diferenciar los usuarios por rol.
- Identificar el establecimiento asociado a cada empleado.
- Consultar los negocios participantes.
- Revisar la actividad general del sistema.

## 4. Catálogo de requisitos
### 4.1. Requisitos funcionales

#### R.F.01. CONSULTA DE ESTABLECIMIENTOS

Como cliente  
quiero consultar la información de los negocios participantes mediante la entidad Establecimiento, incluyendo su identificador, nombre comercial, dirección, teléfono y descripción,  
para conocer dónde se encuentran y dónde debo recoger los packs que reserve.

#### R.F.02. CONSULTA DE OFERTAS DISPONIBLES

Como cliente  
quiero consultar las ofertas de packs con unidades disponibles y cuyo plazo de reserva no haya terminado, pudiendo filtrar por establecimiento, fecha de recogida, tipo de pack y precio máximo,  
para encontrar packs que se ajusten a mis preferencias.

#### R.F.03. CONSULTA DEL DETALLE DE UNA OFERTA

Como cliente  
quiero consultar la información de una oferta mediante la entidad Pack, incluyendo su identificador, establecimiento, nombre, descripción del contenido, información de alérgenos, tipo, precio de referencia, precio reducido, fecha de recogida, horario de recogida y unidades disponibles,  
para conocer las características del pack antes de reservarlo.

#### R.F.04. CONSULTA DEL HISTORIAL DE RESERVAS

Como cliente  
quiero consultar mis reservas, incluyendo su identificador, establecimiento, fecha y hora de realización y estado, pudiendo filtrar por estado y fecha de recogida de los packs incluidos,  
para conocer la situación de mis reservas actuales y anteriores.

#### R.F.05. CONSULTA DEL DETALLE DE UNA RESERVA

Como cliente  
quiero consultar el detalle de una de mis reservas, incluyendo los packs, sus cantidades, el precio unitario aplicado, el importe de cada línea y el importe total,  
para comprobar qué productos he reservado y cuánto debo pagar.

El precio unitario aplicado se obtiene dividiendo el importe guardado de cada línea entre su cantidad. El importe total de la reserva se calcula sumando los importes de todas sus líneas.

#### R.F.06. CONSULTA DE RESERVAS PENDIENTES

Como empleado del establecimiento  
quiero consultar las reservas pendientes de mi negocio, incluyendo el cliente, los packs y sus cantidades, pudiendo filtrar por la fecha de recogida de los packs incluidos,  
para organizar la entrega de los productos.

#### R.F.07. CONSULTA DE DISPONIBILIDAD Y RANGO DE PRECIOS

Como empleado del establecimiento  
quiero consultar, para una fecha de recogida, la suma de las unidades disponibles y el precio reducido mínimo y máximo de las ofertas de mi negocio, agrupando los resultados por tipo de pack e incluyendo las ofertas agotadas,  
para conocer la disponibilidad total y el rango de precios de cada tipo de pack.

#### R.F.08. CONSULTA DEL RESUMEN DE ACTIVIDAD

Como empleado del establecimiento  
quiero consultar, entre dos fechas de recogida, el número de reservas recogidas, la suma de las unidades entregadas y la suma de sus importes, agrupando los resultados por fecha de recogida,  
para conocer la actividad diaria de mi negocio durante ese periodo.


#### R.F.09. CONSULTA DE RESEÑAS Y PUNTUACIÓN MEDIA

Como cliente  
quiero consultar las reseñas de un establecimiento, incluyendo su puntuación, comentario y fecha de publicación, junto con la puntuación media de sus reseñas,  
para conocer las experiencias de otros compradores y la valoración general del negocio.

#### R.F.10. CONSULTA DE USUARIOS

Como administrador del sistema  
quiero consultar los usuarios registrados, incluyendo su identificador, nombre, apellidos, correo electrónico y tipo de usuario, pudiendo filtrar entre clientes, empleados y administradores e identificar el establecimiento asociado a cada empleado,  
para supervisar las cuentas existentes.



#### 4.1.1. Requisitos de información
#### 4.1.1. Requisitos de información

#### R.I.01 INFORMACIÓN SOBRE USUARIOS

Como administrador del sistema  
quiero almacenar la información de los usuarios mediante la entidad Usuario, incluyendo su identificador, nombre, apellidos, correo electrónico y contraseña almacenada de forma protegida, distinguiendo entre los tipos Cliente, Empleado y Administrador mediante la herencia,  
para identificar sus cuentas y conservar los datos de los participantes en la plataforma.

#### R.I.02 INFORMACIÓN SOBRE ESTABLECIMIENTOS

Como administrador del sistema  
quiero almacenar la información de los negocios participantes mediante la entidad Establecimiento, incluyendo su identificador, nombre comercial, dirección, teléfono y descripción,  
para mantener un registro de los establecimientos que ofrecen packs y de sus datos de contacto y recogida.

#### R.I.03 INFORMACIÓN SOBRE EL PERSONAL

Como administrador del sistema  
quiero almacenar la asociación de cada empleado con el establecimiento al que pertenece mediante la relación entre Empleado y Establecimiento, conservando sus datos personales a través de los atributos heredados de Usuario,  
para identificar al personal de cada negocio y delimitar su acceso a las ofertas y reservas.

#### R.I.04 INFORMACIÓN SOBRE LAS OFERTAS DE PACKS

Como empleado del establecimiento  
quiero almacenar la información de las ofertas de mi negocio mediante la entidad Pack, incluyendo su identificador, establecimiento, nombre, descripción del contenido, tipo, precio de referencia, precio reducido, fecha de recogida, hora de inicio, hora de fin y unidades disponibles,  
para conservar las características de los packs ofrecidos y sus condiciones de venta y recogida.

#### R.I.05 INFORMACIÓN SOBRE RESERVAS

Como empleado del establecimiento  
quiero almacenar la información de las reservas mediante la entidad Reserva, incluyendo su identificador, cliente, establecimiento, fecha y hora de realización y estado, así como los packs incluidos, sus cantidades y los importes fijados al confirmar mediante la clase de asociación Línea de Reserva,  
para conservar los productos solicitados y las condiciones acordadas para cada reserva.

#### R.I.06 INFORMACIÓN SOBRE RESEÑAS

Como cliente  
quiero almacenar mi valoración de una reserva recogida mediante la entidad Reseña, incluyendo su identificador, reserva asociada, puntuación, comentario opcional y fecha de publicación,  
para dejar constancia de mi experiencia con el establecimiento.

#### 4.1.2. Reglas de negocio  
#### R.N.01 CORREO ELECTRÓNICO ÚNICO

Como administrador del sistema  
quiero que no se permita registrar dos usuarios con el mismo correo electrónico,  
para evitar cuentas duplicadas y poder identificar a cada usuario.

-> **Pruebas de aceptación**

- Comprobar que se permite registrar un usuario con un correo no utilizado.
- Verificar que se rechaza un correo ya registrado, aunque el nuevo usuario sea de otro tipo.

#### R.N.02 VALIDACIÓN DEL PRECIO REDUCIDO

Como administrador del sistema  
quiero que el precio reducido de cada pack sea mayor que cero y menor que su precio de referencia,  
para garantizar que las ofertas tengan un precio válido e inferior al habitual.

-> **Pruebas de aceptación**

- Comprobar que se acepta un precio reducido de 5 € cuando el precio de referencia es de 10 €.
- Verificar que se rechaza un precio reducido menor o igual que cero, o igual o superior al precio de referencia.


#### R.N.03 VALIDACIÓN DE LA DISPONIBILIDAD

Como empleado del establecimiento  
quiero que las unidades disponibles sean un número entero mayor o igual que cero y que los packs sin unidades no admitan reservas,  
para mantener una disponibilidad válida y evitar reservas de packs agotados.

-> **Pruebas de aceptación**

- Comprobar que se acepta una disponibilidad de cero unidades, pero no se permiten reservas de ese pack.
- Verificar que se rechazan disponibilidades negativas o no enteras.


#### R.N.04 VALIDACIÓN DE LA FRANJA DE RECOGIDA

Como empleado del establecimiento  
quiero que la hora de fin de recogida sea posterior a la hora de inicio y que ambas correspondan a la fecha de la oferta,  
para establecer un intervalo de recogida coherente.

-> **Pruebas de aceptación**

- Comprobar que se acepta una franja de 19:00 a 20:00 para la fecha de recogida.
- Verificar que se rechaza una hora de fin igual o anterior a la hora de inicio.


#### R.N.05 VALIDACIÓN DE LA COMPOSICIÓN DE LAS RESERVAS

Como empleado del establecimiento  
quiero que cada reserva contenga al menos una línea, que todos sus packs pertenezcan al mismo establecimiento y fecha de recogida y que un mismo pack no aparezca en varias líneas,  
para organizar correctamente la preparación y entrega de los productos.

-> **Pruebas de aceptación**

- Comprobar que se acepta una reserva con packs diferentes del mismo establecimiento y fecha, si cumple las demás reglas.
- Verificar que se rechaza una reserva sin líneas, con packs repetidos o con packs de distintos establecimientos o fechas.


#### R.N.06 VALIDACIÓN DE CANTIDADES Y EXISTENCIAS

Como empleado del establecimiento  
quiero que las cantidades reservadas sean números enteros positivos, que no superen las unidades disponibles y que la confirmación de todas las líneas y la reducción de existencias se realicen conjuntamente,  
para evitar reservas sin disponibilidad y cambios parciales en el sistema.

-> **Pruebas de aceptación**

- Comprobar que reservar 2 unidades de un pack con 5 disponibles confirma la reserva y deja 3 unidades.
- Verificar que, si alguna línea tiene una cantidad no válida o superior a la disponibilidad, se rechaza toda la reserva sin modificar las existencias.


#### R.N.07 CONTROL DEL PLAZO DE RESERVA

Como empleado del establecimiento  
quiero que solo se confirmen reservas antes del inicio de la primera franja de recogida de los packs incluidos,  
para conocer las reservas antes de comenzar las entregas.

-> **Pruebas de aceptación**

- Comprobar que se permite confirmar una reserva antes del inicio de la primera franja de recogida de sus packs.
- Verificar que se rechaza la confirmación al comenzar esa franja o después, teniendo en cuenta la fecha y la hora.


#### R.N.08 CONTROL DE LOS ESTADOS DE LAS RESERVAS

Como administrador del sistema  
quiero que las reservas confirmadas comiencen en estado «Pendiente» y que únicamente puedan pasar a «Recogida» o «Cancelada», sin permitir otros estados ni cambios posteriores desde estos dos estados finales,  
para mantener un seguimiento coherente de las reservas.

-> **Pruebas de aceptación**

- Comprobar que una reserva comienza como «Pendiente» y puede pasar a «Recogida» o «Cancelada» cuando se cumplen las condiciones correspondientes.
- Verificar que se rechazan estados no permitidos y cambios desde los estados finales «Recogida» y «Cancelada».


#### R.N.09 CONTROL DE CANCELACIONES

Como cliente  
quiero poder cancelar únicamente mis reservas pendientes antes del inicio de la primera franja de recogida y que la cancelación devuelva las unidades disponibles una sola vez y de forma conjunta con el cambio de estado,  
para anular una reserva dentro del plazo permitido y permitir que otros clientes reserven esos packs.

-> **Pruebas de aceptación**

- Comprobar que el titular puede cancelar su reserva pendiente antes del plazo, cambiando el estado y devolviendo las unidades conjuntamente y una sola vez.
- Verificar que se rechaza la cancelación de una reserva ajena, recogida o fuera de plazo.


#### R.N.10 CONSERVACIÓN DEL PRECIO DE LAS RESERVAS

Como cliente  
quiero que, al confirmar la reserva, se guarde el importe de cada línea multiplicando la cantidad reservada por el precio reducido vigente en ese momento, que dicho importe se conserve aunque cambie el precio de la oferta y que el total de la reserva sea la suma de los importes de sus líneas,  
para pagar el importe acordado al realizar la reserva.

-> **Pruebas de aceptación**

- Confirmar una reserva de dos unidades de un pack a 4 € y comprobar que el importe guardado de la línea es de 8 €. Cambiar después el precio reducido del pack a 5 € y verificar que el importe de la línea sigue siendo de 8 €.
- Consultar una reserva con dos líneas cuyos importes guardados son 8 € y 3 € y verificar que el importe total calculado es de 11 €.


#### R.N.11 CONTROL DEL REGISTRO DE RECOGIDAS

Como empleado del establecimiento  
quiero que solo el personal de mi establecimiento pueda marcar sus reservas pendientes como recogidas, una vez confirmadas la entrega de los productos y el cobro del importe,  
para mantener un registro fiable de las entregas realizadas.

-> **Pruebas de aceptación**

- Comprobar que un empleado del establecimiento puede marcar una reserva pendiente como recogida tras confirmar la entrega y el cobro.
- Verificar que se rechaza el registro si el usuario no es empleado de ese establecimiento, la reserva no está pendiente o falta confirmar la entrega o el cobro.


#### R.N.12 VALIDACIÓN DE RESEÑAS

Como administrador del sistema  
quiero que solo el cliente titular de una reserva recogida pueda publicar una única reseña sobre ella y que su puntuación sea un número entero entre 1 y 5,  
para que las valoraciones correspondan a compras realizadas y utilicen una escala común.

-> **Pruebas de aceptación**

- Comprobar que el titular de una reserva recogida y sin reseña puede publicar una puntuación entera entre 1 y 5.
- Verificar que se rechazan reseñas duplicadas, sobre reservas ajenas o no recogidas, o con puntuaciones no válidas.


### 4.2. Mapa de historias de usuario (opcional)

<img width="626" height="445" alt="MAPAHISTORIAUSUARIO" src="https://github.com/user-attachments/assets/2dfaedbc-d8c5-4b52-9709-3ce8fbe96aed" />


### 4.3. Requisitos no funcionales 


#### R.NF.01 ADAPTACIÓN A DIFERENTES DISPOSITIVOS

Como cliente  
quiero que la interfaz se adapte a ordenadores y teléfonos móviles,  
para consultar las ofertas y mis reservas desde cualquiera de estos dispositivos.

#### R.NF.02 CLARIDAD DE LA INFORMACIÓN

Como cliente  
quiero que los precios, las fechas y los horarios de recogida aparezcan identificados y con un formato uniforme,  
para comprender las condiciones de cada oferta antes de reservar.

#### R.NF.03 IDENTIFICACIÓN VISUAL DE LOS ESTADOS

Como empleado del establecimiento  
quiero que el estado de cada reserva se muestre mediante texto y, opcionalmente, un color que lo acompañe,  
para distinguir las reservas pendientes, recogidas y canceladas sin depender únicamente del color.

#### R.NF.04 MENSAJES COMPRENSIBLES

Como usuario del sistema  
quiero recibir mensajes claros cuando se produzca un error o una consulta no encuentre resultados,  
para entender lo ocurrido y saber cómo continuar.

#### R.NF.05 PROTECCIÓN DE CONTRASEÑAS

Como usuario del sistema  
quiero que mi contraseña se almacene mediante un mecanismo de hash seguro y no aparezca en las consultas,  
para proteger mis credenciales de acceso.

#### R.NF.06 CONTROL DE ACCESO

Como administrador del sistema  
quiero que los permisos de acceso a la información se comprueben en el servidor según el usuario y su rol,  
para proteger las reservas de los clientes y la información operativa de los establecimientos.

-- fin entregable 1 --

## 5. Modelo conceptual

### 5.1. Diagramas de clases UML -- quitar precio unitario, cambiar verbo de reserva-establecimiento
<img width="1142" height="1312" alt="IISSI1 (1)" src="https://github.com/user-attachments/assets/7cb49ffd-51d1-4fc9-9ddd-c2b010f5dd66" />

### 5.2. Escenarios de prueba

<img width="1135" height="1252" alt="EJEMPLO1" src="https://github.com/user-attachments/assets/15b3924e-108a-4c25-b106-98e2300c9ac3" />
<img width="942" height="642" alt="EJEMPLO2 drawio" src="https://github.com/user-attachments/assets/eeb21f43-b3dc-459f-8da0-a05050e5497c" />
<img width="1361" height="1425" alt="EJEMPLO3 drawio" src="https://github.com/user-attachments/assets/ddaae66c-141d-44ec-961f-6c78a5499b62" />
<img width="832" height="1072" alt="EJemplo4 drawio" src="https://github.com/user-attachments/assets/dd813e4c-4afe-4dc9-a366-4873d0be334b" />


## 6. Matrices de trazabilidad

### 6.1. Requisitos de información

#### 6.1.1. Matriz de trazabilidad de clases — Requisitos de información

| Requisito | Administrador | Empleado | Cliente | Establecimiento | Pack | Reserva | Línea de Reserva | Reseña |
|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| RI-01 | ✓ | ✓ | ✓ | | | | | |
| RI-02 | | | | ✓ | | | | |
| RI-03 | | ✓ | | ✓ | | | | |
| RI-04 | | ✓ | | ✓ | ✓ | | | |
| RI-05 | | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| RI-06 | | | ✓ | ✓ | | ✓ | | ✓ |

#### 6.1.2. Matriz de trazabilidad de asociaciones — Requisitos de información

| Requisito | Empleado–Establecimiento | Establecimiento–Pack | Cliente–Reserva | Reserva–Establecimiento | Reserva–Línea de Reserva | Línea de Reserva–Pack | Reserva–Reseña |
|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| RI-01 | | | | | | | |
| RI-02 | | | | | | | |
| RI-03 | ✓ | | | | | | |
| RI-04 | | ✓ | | | | | |
| RI-05 | | ✓ | ✓ | ✓ | ✓ | ✓ | |
| RI-06 | | | | | | | ✓ |

### 6.2. Requisitos funcionales

#### 6.2.1. Matriz de trazabilidad de clases — Requisitos funcionales

| Requisito | Administrador | Empleado | Cliente | Establecimiento | Pack | Reserva | Línea de Reserva | Reseña |
|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| RF-01 | | | ✓ | ✓ | | | | |
| RF-02 | | | ✓ | ✓ | ✓ | | | |
| RF-03 | | | ✓ | ✓ | ✓ | | | |
| RF-04 | | | ✓ | ✓ | ✓ | ✓ | ✓ | |
| RF-05 | | | ✓ | | ✓ | ✓ | ✓ | |
| RF-06 | | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | |
| RF-07 | | ✓ | | ✓ | ✓ | | | |
| RF-08 | | ✓ | | ✓ | ✓ | ✓ | ✓ | |
| RF-09 | | | ✓ | ✓ | | ✓ | | ✓ |
| RF-10 | ✓ | ✓ | ✓ | ✓ | | | | |

#### 6.2.2. Matriz de trazabilidad de asociaciones — Requisitos funcionales

| Requisito | Empleado–Establecimiento | Establecimiento–Pack | Cliente–Reserva | Reserva–Establecimiento | Reserva–Línea de Reserva | Línea de Reserva–Pack | Reserva–Reseña |
|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| RF-01 | | | | | | | |
| RF-02 | | ✓ | | | | | |
| RF-03 | | ✓ | | | | | |
| RF-04 | | | ✓ | ✓ | ✓ | ✓ | |
| RF-05 | | | ✓ | | ✓ | ✓ | |
| RF-06 | ✓ | | ✓ | ✓ | ✓ | ✓ | |
| RF-07 | ✓ | ✓ | | | | | |
| RF-08 | ✓ | | | ✓ | ✓ | ✓ | |
| RF-09 | | | | ✓ | | | ✓ |
| RF-10 | ✓ | | | | | | |

### 6.3. Reglas de negocio

#### 6.3.1. Matriz de trazabilidad de clases — Reglas de negocio

| Requisito | Administrador | Empleado | Cliente | Establecimiento | Pack | Reserva | Línea de Reserva | Reseña |
|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| RN-01 | ✓ | ✓ | ✓ | | | | | |
| RN-02 | | | | | ✓ | | | |
| RN-03 | | ✓ | | | ✓ | | | |
| RN-04 | | | | | ✓ | | | |
| RN-05 | | | ✓ | ✓ | ✓ | ✓ | ✓ | |
| RN-06 | | | ✓ | | ✓ | ✓ | ✓ | |
| RN-07 | | | ✓ | | ✓ | ✓ | ✓ | |
| RN-08 | ✓ | | | | | ✓ | | |
| RN-09 | | | ✓ | | ✓ | ✓ | ✓ | |
| RN-10 | | | ✓ | | ✓ | ✓ | ✓ | |
| RN-11 | | ✓ | ✓ | ✓ | | ✓ | | |
| RN-12 | | | ✓ | | | ✓ | | ✓ |

#### 6.3.2. Matriz de trazabilidad de asociaciones — Reglas de negocio

| Requisito | Empleado–Establecimiento | Establecimiento–Pack | Cliente–Reserva | Reserva–Establecimiento | Reserva–Línea de Reserva | Línea de Reserva–Pack | Reserva–Reseña |
|---|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| RN-01 | | | | | | | |
| RN-02 | | ✓ | | | | | |
| RN-03 | | ✓ | | | | | |
| RN-04 | | ✓ | | | | | |
| RN-05 | | ✓ | | ✓ | ✓ | ✓ | |
| RN-06 | | | | | ✓ | ✓ | |
| RN-07 | | | | ✓ | ✓ | ✓ | |
| RN-08 | | | | | ✓ | | |
| RN-09 | | | ✓ | | ✓ | ✓ | |
| RN-10 | | | | | ✓ | ✓ | |
| RN-11 | ✓ | | ✓ | ✓ | ✓ | | |
| RN-12 | | | ✓ | | | | ✓ |

-- fin entregable 2 --

## 7. Modelo relacional en 3FN

Relaciones obtenidas al aplicar la transformación del modelo conceptual.

```
Establecimiento(id, nombreComercio, direccion, telefono, descripcion)
    PK(id)

Usuario(id, nombre, apellidos, correo, contraseña, rol, establecimientoId)
    PK(id)
    AK(correo)
    FK(establecimientoId)/Establecimiento(id)

Pack(id, establecimientoId, nombre, descripcion, tipo,
     precioReferencia, precioConDescuento, fechaRecogida, horaInicioRecogida,
     horaFinRecogida, unidadesDisponibles)
    PK(id)
    FK(establecimientoId)/Establecimiento(id)

Alergeno(id, nombre)
    PK(id)
    AK(nombre)

PackAlergeno(packId, alergenoId)
    PK(packId, alergenoId)
    FK(packId)/Pack(id)
    FK(alergenoId)/Alergeno(id)

Reserva(id, clienteId, establecimientoId, fechaRealización, estado)
    PK(id)
    FK(clienteId)/Usuario(id)
    FK(establecimientoId)/Establecimiento(id)

LineaReserva(reservaId, packId, cantidadPack, importeLinea)
    PK(reservaId, packId)
    FK(reservaId)/Reserva(id)
    FK(packId)/Pack(id)

Reseña(id, reservaId, puntuacion, comentario, fechaPublicacion)
    PK(id)
    AK(reservaId)
    FK(reservaId)/Reserva(id)
```
### 7.1.  Justificación de la estrategia de transformación de jerarquías

En el modelo conceptual se ha definido una jerarquía de especialización con Usuario como superclase y Cliente, Empleado y Administrador como subclases. La jerarquía es completa porque todos los usuarios pertenecen a una de las tres subclases, y disjunta porque cada usuario pertenece a una sola.

Para transformar esta jerarquía se ha utilizado una única relación para toda la jerarquía, Usuario. El atributo rol identifica la subclase a la que pertenece cada fila y solo admite los valores CLIENTE, EMPLEADO y ADMINISTRADOR. Los datos comunes, como el nombre, los apellidos, el correo y la contraseña almacenada como hash, se guardan en esa relación. La clave alternativa sobre correo garantiza que el correo sea único entre todos los usuarios.

La asociación «trabaja» se representa mediante Usuario.establecimientoId. Una restricción exige que este campo tenga valor cuando el usuario es un empleado y que quede vacío cuando es cliente o administrador. De forma similar, Reserva.clienteId referencia a Usuario, y el trigger de inserción de reservas comprueba que ese usuario tenga el rol CLIENTE.

Se ha elegido esta estrategia porque las tres subclases comparten los mismos datos personales y la única información específica que hay que almacenar es el establecimiento del empleado. El campo rol permite distinguir los tres casos en la misma relación y aplicar la unicidad del correo a todos ellos.


### 8. Matriz de trazabilidad MC/SQL

En esta sección se relaciona el modelo conceptual (entidades, asociaciones y reglas de negocio) con los elementos implementados en SQL (tablas, restricciones declarativas definidas en el `CREATE TABLE`, triggers, procedimientos y funciones). Se divide en tres tablas para facilitar su lectura.

#### 8.1. Correspondencia entre el modelo conceptual y las tablas SQL

| Tabla SQL | Entidad o jerarquía | Asociaciones que representa | Restricciones declarativas (`CREATE TABLE`) |
| --- | --- | --- | --- |
| `Establecimiento` | Establecimiento | — | `PK(id)` |
| `Usuario` | Usuario (`Cliente`, `Empleado`, `Administrador`) | Empleado–Establecimiento | `PK(id)`, `UNIQUE(correo)`, `FK(establecimientoId)`, `ck_usuario_rol`, `ck_usuario_negocio` |
| `Pack` | Pack | Establecimiento–Pack | `PK(id)`, `FK(establecimientoId)`, `ck_pack_precio`, `ck_pack_stock`, `ck_pack_horario` |
| `Alergeno` | Alergeno | — | `PK(id)`, `UNIQUE(nombre)` |
| `PackAlergeno` | Tabla intermedia | Pack–Alergeno | `PK(packId, alergenoId)`, `FK(packId)`, `FK(alergenoId)` |
| `Reserva` | Reserva | Cliente–Reserva, Reserva–Establecimiento | `PK(id)`, `FK(clienteId)`, `FK(establecimientoId)`, `ck_reserva_estado` |
| `LineaReserva` | Línea de Reserva | Reserva–Línea de Reserva, Línea de Reserva–Pack | `PK(reservaId, packId)`, `FK(reservaId)`, `FK(packId)`, `ck_linea_cantidad`, `ck_linea_importe` |
| `Reseña` | Reseña | Reserva–Reseña | `PK(id)`, `UNIQUE(reservaId)`, `FK(reservaId)`, `ck_resena_puntuacion` |

#### 8.2. Matriz de trazabilidad de reglas de negocio (SQL → RN)

| Elemento SQL | Tipo | RN-01 | RN-02 | RN-03 | RN-04 | RN-05 | RN-06 | RN-07 | RN-08 | RN-09 | RN-10 | RN-11 | RN-12 |
| --- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `UNIQUE(Usuario.correo)` | CONST | ✓ | | | | | | | | | | | |
| `ck_pack_precio` | CONST | | ✓ | | | | | | | | | | |
| `ck_pack_stock` | CONST | | | ✓ | | | | | | | | | |
| `ck_pack_horario` | CONST | | | | ✓ | | | | | | | | |
| `PK(LineaReserva)` | CONST | | | | | ✓ | | | | | | | |
| `ck_linea_cantidad` | CONST | | | | | | ✓ | | | | | | |
| `ck_linea_importe` | CONST | | | | | | | | | | ✓ | | |
| `ck_reserva_estado` | CONST | | | | | | | | ✓ | | | | |
| `UNIQUE(Reseña.reservaId)` | CONST | | | | | | | | | | | | ✓ |
| `ck_resena_puntuacion` | CONST | | | | | | | | | | | | ✓ |
| `bi_reserva` | TRIG | | | | | | | | ✓ | | | | |
| `bu_reserva` | TRIG | | | | | | | | ✓ | | | | |
| `bu_linea` | TRIG | | | | | | | | | | ✓ | | |
| `bd_linea` | TRIG | | | | | | | | | | ✓ | | |
| `bu_pack` | TRIG | | | | | ✓ | | | | | | | |
| `bi_resena` | TRIG | | | | | | | | | | | | ✓ |
| `bu_resena` | TRIG | | | | | | | | | | | | ✓ |
| `sp_confirmar_reserva` | PROC | | | ✓ | | ✓ | ✓ | ✓ | | | ✓ | | |
| `sp_cancelar_reserva` | PROC | | | | | | | | | ✓ | | | |
| `sp_registrar_recogida` | PROC | | | | | | | | | | | ✓ | |
| `sp_publicar_resena` | PROC | | | | | | | | | | | | ✓ |
| `fn_importe_total` | FUNC | | | | | | | | | | ✓ | | |

#### 8.3. Resumen por regla de negocio (R.N.01–R.N.12)

| Regla | Elementos SQL que la aplican y función que cumplen |
| --- | --- |
| **R.N.01** | `UNIQUE(Usuario.correo)`: impide correos repetidos entre clientes, empleados y administradores, ya que todos se guardan en la misma tabla. |
| **R.N.02** | `ck_pack_precio`: obliga a que `precioConDescuento` sea mayor que 0 y menor que `precioReferencia`. |
| **R.N.03** | `ck_pack_stock` y tipo `INT` en `Pack.unidadesDisponibles` (solo enteros mayores o iguales que 0) y comprobación de existencias en `sp_confirmar_reserva` (impide reservar packs sin unidades suficientes, incluidos los agotados). |
| **R.N.04** | `ck_pack_horario`: asegura que `horaFinRecogida` sea posterior a `horaInicioRecogida` dentro del mismo día (entre `00:00:00` y `23:59:59`, sin cruzar la medianoche). |
| **R.N.05** | `PK(reservaId, packId)` en `LineaReserva` (impide repetir un pack en la misma reserva), `sp_confirmar_reserva` (exige al menos una línea válida y que todos los packs sean del mismo establecimiento y fecha) y `bu_pack` (impide cambiar el establecimiento o la franja de un pack ya reservado). |
| **R.N.06** | `ck_linea_cantidad` (`cantidadPack > 0`), tipo `INT` en `LineaReserva.cantidadPack` (impide guardar decimales en la tabla) y validaciones de `sp_confirmar_reserva` (cantidad entera positiva y stock suficiente, creando la reserva y descontando unidades en la misma transacción con `FOR UPDATE`). |
| **R.N.07** | `sp_confirmar_reserva`: comprueba que la hora actual sea anterior al inicio de la franja de recogida (`SYSDATE() < TIMESTAMP(p.fechaRecogida, p.horaInicioRecogida)`). |
| **R.N.08** | `ck_reserva_estado` (solo admite `PENDIENTE`, `RECOGIDA` o `CANCELADA`), `bi_reserva` (obliga a empezar en `PENDIENTE` y a que el usuario tenga rol `CLIENTE`) y `bu_reserva` (mantiene fijos los datos originales y solo permite pasar de `PENDIENTE` a `RECOGIDA` o `CANCELADA`). |
| **R.N.09** | `sp_cancelar_reserva`: comprueba que sea el titular, que la reserva esté `PENDIENTE` y dentro de plazo, y devuelve las unidades a `Pack` mientras cambia el estado a `CANCELADA` en la misma transacción (una sola vez, manteniendo también la validez de `unidadesDisponibles`). |
| **R.N.10** | `ck_linea_importe` (`importeLinea > 0`), cálculo y guardado del importe en `sp_confirmar_reserva` (`cantidad * precioConDescuento`), triggers `bu_linea` y `bd_linea` (impiden modificar o eliminar líneas confirmadas, conservando el importe si cambia el precio del pack) y `fn_importe_total` (obtiene el total sumando las líneas guardadas). |
| **R.N.11** | `sp_registrar_recogida`: comprueba que la reserva esté `PENDIENTE`, que se confirmen la entrega y el cobro, y que el usuario sea un empleado del mismo establecimiento. |
| **R.N.12** | `UNIQUE(Reseña.reservaId)` (máximo una reseña por reserva), `ck_resena_puntuacion` (rango de 1 a 5), `bi_resena` (solo reservas `RECOGIDA`), `bu_resena` (impide cambiar la reserva asociada) y `sp_publicar_resena` (verifica el titular y que la puntuación sea entera entre 1 y 5). |

**Notas:**
- Las restricciones `ck_usuario_rol` y `ck_usuario_negocio` aparecen en 8.1 porque derivan de la jerarquía de `Usuario` y de la relación entre `Empleado` y `Establecimiento` (aunque dan soporte a `R.N.01`, `R.N.08` y `R.N.11`). Lo mismo ocurre con `UNIQUE(Alergeno.nombre)` y `PK(PackAlergeno)`, que garantizan la integridad de los alérgenos sin corresponder a una regla de negocio concreta.
- `LineasPendientes` es una tabla temporal auxiliar que se utiliza antes de llamar a `sp_confirmar_reserva`; su clave primaria impide también repetir packs en la entrada.
- El resto de funciones (`fn_total_reservas_pendientes`, `fn_gasto_total_cliente`, `fn_valoracion_media_establecimiento`, `fn_pack_disponible`, `fn_ahorro_pack`, `fn_total_unidades_reserva`) y procedimientos (`sp_reservas_cliente`, `sp_clientes_gasto_superior`, `sp_packs_disponibles_establecimiento`) son operaciones de consulta que no aplican reglas de negocio, por lo que no se incluyen en la matriz 8.2.

Se consideran todo tipo de constraints declarativas (aquellas definidas durante el CREATE TABLE).
-- fin entregable 3 --

## Referencias


