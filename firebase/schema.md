# Diseño de la base de datos - TESE-BREAK

## 1. Descripción general

La base de datos de TESE-BREAK utilizará Cloud Firestore, un servicio NoSQL de Firebase que permite almacenar y consultar información mediante colecciones y documentos.

El diseño contempla la administración de usuarios, productos y pedidos de la aplicación móvil desarrollada con Flutter.

## 2. Colecciones principales

### 2.1 Colección: users

Almacena la información de los usuarios registrados en la aplicación.

**Documento:** ID del usuario generado por Firebase Authentication.

| Campo | Tipo | Descripción |
|---|---|---|
| name | String | Nombre completo |
| email | String | Correo electrónico |
| phone | String | Número telefónico |
| role | String | Rol del usuario |
| createdAt | Timestamp | Fecha de registro |

Los roles iniciales contemplados son `customer` y `admin`.

### 2.2 Colección: products

Almacena los productos disponibles en el catálogo.

**Documento:** ID único del producto.

| Campo | Tipo | Descripción |
|---|---|---|
| name | String | Nombre del producto |
| description | String | Descripción |
| price | Number | Precio |
| category | String | Categoría |
| imageUrl | String | Dirección de la imagen |
| available | Boolean | Disponibilidad |
| createdAt | Timestamp | Fecha de creación |
| updatedAt | Timestamp | Última actualización |

Las categorías iniciales contemplan desayunos, comidas, bebidas y snacks.

### 2.3 Colección: orders

Almacena los pedidos realizados por los usuarios.

**Documento:** ID único del pedido.

| Campo | Tipo | Descripción |
|---|---|---|
| userId | String | Identificador del usuario |
| orderNumber | String | Número del pedido |
| items | Array | Productos incluidos |
| total | Number | Importe total |
| status | String | Estado del pedido |
| pickupDateTime | Timestamp | Fecha y hora de recogida |
| createdAt | Timestamp | Fecha de creación |

Cada elemento de `items` contendrá una copia de los datos del producto al momento de realizar el pedido:

- productId
- name
- price
- quantity
- imageUrl

Los estados contemplados son:

- Pendiente
- Preparando
- Listo para recoger
- Entregado
- Cancelado

## 3. Relaciones entre colecciones

La colección `users` se relacionará con `orders` mediante el campo `userId`.

La colección `orders` conservará una copia de los productos adquiridos para mantener el historial aunque posteriormente se modifique el catálogo.

La colección `products` será independiente y permitirá administrar el catálogo de manera centralizada.

## 4. Consideraciones de seguridad

- Cada usuario deberá consultar únicamente sus propios pedidos.
- Los usuarios no podrán modificar directamente sus roles.
- La administración de productos estará restringida a usuarios autorizados.
- Los precios y totales deberán validarse antes de registrar pedidos.
- Las reglas definitivas de Firestore se implementarán antes de habilitar el acceso desde la aplicación.

## 5. Consideraciones de implementación

La estructura propuesta servirá como referencia para crear las colecciones y conectar los modelos de Flutter con Cloud Firestore.

El carrito continuará utilizando la implementación actual hasta definir su integración y persistencia.

## 6. Estado del diseño

Diseño inicial propuesto. Las colecciones y los campos podrán ajustarse durante la implementación y las pruebas de Firebase.
