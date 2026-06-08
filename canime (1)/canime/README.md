# Práctica: API RESTful con Spring Boot – Personajes de Anime

## Objetivo

Desarrollar una API RESTful utilizando Spring Boot que permita gestionar un listado de personajes de anime mediante operaciones CRUD (Crear, Leer, Actualizar y Eliminar).

El sistema deberá persistir la información en un archivo CSV, leyendo y escribiendo directamente sobre él.

## Cliente

Dispones de un cliente web ya desarrollado para probar tu API:

```
https://canime-client.vercel.app
```

Tu backend deberá ser compatible con este cliente.

## Estructura de los datos

Cada personaje deberá seguir la siguiente estructura:

```json
[
  {
    "id": 1,
    "name": "Son Goku",
    "anime": "Dragon Ball",
    "strength": 9001,
    "photo": "./img/goku.png"
  },
  {
    "id": 2,
    "name": "Monkey D. Luffy",
    "anime": "One Piece",
    "strength": 8450,
    "photo": "./img/luffy.png"
  },
  {
    "id": 3,
    "name": "Naruto Uzumaki",
    "anime": "Naruto",
    "strength": 8210,
    "photo": "./img/naruto.png"
  }
]
```

Notas:

- El campo id debe ser único.
- El campo photo representa la ruta de la imagen utilizada por el cliente.


## Persistencia
Los datos deben almacenarse en un archivo CSV.
La API debe:
- Leer los datos desde el CSV al iniciar la aplicación.
- Escribir en el CSV cada vez que se realice una operación de modificación (POST, PUT, DELETE).

## Endpoints requeridos

Implementa los siguientes endpoints:

| Método | Endpoint |	Descripción |
| - | - | - | 
| GET |	/characters	| Obtener todos los personajes |
| GET |	/characters/{id}	| Obtener un personaje por ID |
| POST |	/characters	| Insertar un nuevo personaje |
| PUT |	/characters/{id} |	Actualizar un personaje existente |
| DELETE |	/characters/{id} |	Eliminar un personaje |

## Requisitos técnicos

- Framework: Spring Boot
- Uso de buenas prácticas REST
- Manejo de errores (ej: personaje no encontrado)
- Validación básica de datos


## Pruebas
Verifica el funcionamiento usando el cliente proporcionado.
También puedes usar herramientas como Postman o curl.


## Entrega

- Código fuente del proyecto
- Archivo CSV utilizado
- Instrucciones para ejecutar la aplicación
