# Material Tracker - Inventario con SQL embebido en C

Módulo de consola para gestionar el inventario de materiales de Constructify Tech. Está escrito en lenguaje C con SQL embebido mediante **ECPG**, el preprocesador de PostgreSQL, y se ejecuta en Docker.

## Funciones

| Opción | Operación | Qué hace |
|---|---|---|
| 1 | Read | Lista todos los materiales con su cantidad, almacén y ubicación |
| 2 | Read | Busca un material por su SKU |
| 3 | Create | Registra un material nuevo |
| 4 | Update | Cambia la cantidad, el almacén o la ubicación de un material |
| 5 | Delete | Elimina un material, con confirmación |

El programa valida lo que escribe el usuario y traduce los errores de PostgreSQL a mensajes claros: SKU repetido, cantidad negativa, almacén inexistente o material no encontrado.

## Estructura

```
.
├── db/init.sql                 Tablas y datos iniciales
├── src/inventario.pgc          Programa en C con SQL embebido
├── pruebas/sesion_crud.txt     Sesión de prueba automática
├── Dockerfile                  Imagen que compila el programa
├── docker-compose.yml          PostgreSQL 18 y el programa
└── .github/workflows/          Pruebas automáticas en GitHub Actions
```

## Base de datos

- `almacenes`: id, nombre único y ciudad.
- `materiales`: id, SKU único, nombre, unidad, cantidad (no negativa), almacén (llave foránea), ubicación dentro del almacén y fecha de actualización.

## Requisitos

- Docker y Docker Compose. También funciona en GitHub Codespaces, que ya los incluye.

## Ejecución

1. Levanta la base de datos. La primera vez crea las tablas y carga los datos de `db/init.sql`:

   ```bash
   docker compose up -d --wait db
   ```

2. Compila y abre el programa:

   ```bash
   docker compose run --rm app
   ```

3. Para salir, elige la opción `0`.

Para cambiar la contraseña de la base de datos, crea un archivo `.env` con `DB_PASSWORD=tu_clave` antes de levantar los contenedores.

## Pruebas

Para ejecutar la sesión de prueba sin escribir a mano:

```bash
docker compose run --rm -T app < pruebas/sesion_crud.txt
```

La sesión lista, busca, registra un material, intenta tres registros inválidos, actualiza, intenta actualizar un SKU inexistente, cancela una eliminación, elimina y vuelve a listar. GitHub Actions ejecuta esta misma sesión en cada `git push` y verifica los resultados.

## Reiniciar la base de datos

```bash
docker compose down -v
docker compose up -d --wait db
```

## Compilación manual

Dentro del contenedor, el `Dockerfile` hace esto:

```bash
ecpg -o build/inventario.c src/inventario.pgc
gcc -Wall -O2 -I/usr/include/postgresql -o build/inventario build/inventario.c -lecpg
```

`ecpg` convierte cada instrucción `EXEC SQL` en llamadas a la biblioteca `libecpg`, y `gcc` compila el resultado como un programa normal de C.
