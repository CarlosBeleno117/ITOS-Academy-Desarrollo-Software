# ITOS Academy

ITOS Academy es una aplicación web desarrollada para apoyar la gestión y seguimiento de los procesos de capacitación de empleados. El sistema permite administrar usuarios, cursos, materiales de formación, evaluaciones y avances de aprendizaje desde una plataforma centralizada.

El proyecto fue desarrollado como parte de la asignatura **Desarrollo de Software**, aplicando los requerimientos funcionales definidos durante las actividades previas del curso y realizando ajustes a partir de las pruebas efectuadas sobre el prototipo.

## Funcionalidades principales

- Inicio de sesión y control de acceso según el rol del usuario.
- Gestión de usuarios.
- Activación e inactivación de usuarios.
- Gestión de cursos.
- Asignación de cursos a empleados.
- Carga y consulta de materiales en PDF y video.
- Seguimiento del avance de los empleados.
- Evaluaciones asociadas a los cursos.
- Validación de puntaje mínimo de aprobación.
- Reintentos de evaluación.
- Visualización del último puntaje obtenido.
- Gestión de preguntas de forma manual y mediante archivos CSV.
- Generación y consulta de certificados.
- Dashboard de seguimiento.
- Documentación de servicios mediante Swagger.

## Roles

El sistema contempla diferentes niveles de acceso de acuerdo con las funciones del usuario.

### Super Admin

Puede administrar usuarios, cursos, asignaciones, contenidos, evaluaciones y consultar el avance general de los empleados.

### Administrador

Dispone de funciones administrativas relacionadas con la gestión y seguimiento de los procesos de capacitación, de acuerdo con los permisos configurados en el sistema.

### Empleado

Puede consultar los cursos que tiene asignados, revisar los materiales, presentar evaluaciones, consultar su avance y acceder a los certificados cuando cumple los requisitos establecidos.

## Tecnologías utilizadas

### Frontend

- React
- React Router
- Context API
- Axios
- Chart.js
- HTML
- CSS
- JavaScript

### Backend

- Node.js
- Express
- MySQL
- MySQL2
- bcryptjs
- Multer
- Swagger
- dotenv

## Estructura general

```text
ITOS-Academy-Desarrollo-Software/
│
├── client/
│   ├── public/
│   └── src/
│       ├── api/
│       ├── components/
│       ├── context/
│       └── pages/
│
├── server/
│   ├── services/
│   │   └── EvaluacionResultado.js
│   ├── tests/
│   │   └── EvaluacionResultado.test.js
│   ├── db.js
│   ├── index.js
│   ├── swagger.js
│   └── .env.example
│
├── documentacion/
│   ├── Actividad-2/
│   ├── Actividad-4/
│   ├── Manual-Tecnico.pdf
│   └── Manual-Usuario.pdf
│
└── README.md
```

## Programación orientada a objetos

Como parte del desarrollo final se implementó programación orientada a objetos en el procesamiento de los resultados de las evaluaciones.

La clase:

```text
server/services/EvaluacionResultado.js
```

encapsula la lógica relacionada con:

- identificación de respuestas correctas;
- cálculo del puntaje;
- validación del puntaje mínimo;
- determinación del estado aprobado o no aprobado;
- generación del resultado de una evaluación.

El backend crea una instancia de `EvaluacionResultado` al momento de procesar una evaluación, evitando que esta lógica permanezca directamente acoplada al controlador de la API.

Esta implementación permite separar responsabilidades y facilita la realización de pruebas unitarias.

## Pruebas unitarias

Se incorporaron pruebas unitarias para validar el comportamiento de la clase `EvaluacionResultado`.

Los escenarios evaluados incluyen:

1. Todas las respuestas correctas.
2. Evaluación no aprobada.
3. Aprobación alcanzando exactamente el puntaje mínimo.
4. Respuestas incompletas.
5. Todas las respuestas incorrectas.

Para ejecutar las pruebas:

```bash
cd server
npm test
```

Resultado de la última ejecución:

```text
tests 5
pass 5
fail 0
```

## Configuración

### 1. Clonar el repositorio

```bash
git clone https://github.com/CarlosBeleno117/ITOS-Academy-Desarrollo-Software.git
```

Entrar al proyecto:

```bash
cd ITOS-Academy-Desarrollo-Software
```

### 2. Configurar el backend

Entrar a:

```bash
cd server
```

Instalar dependencias:

```bash
npm install
```

Crear un archivo `.env` tomando como referencia `.env.example`.

Ejemplo:

```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=tu_password
DB_NAME=itos_academy
PORT=3001
```

La contraseña debe corresponder a la configuración local de MySQL.

### 3. Ejecutar el backend

```bash
npm run dev
```

El backend se ejecuta por defecto en:

```text
http://localhost:3001
```

### 4. Configurar el frontend

En otra terminal:

```bash
cd client
npm install
```

### 5. Ejecutar el frontend

```bash
npm start
```

La aplicación se abre normalmente en:

```text
http://localhost:3000
```

## Documentación API

El backend incorpora Swagger para facilitar la consulta y revisión de los servicios disponibles en la API.

La documentación puede consultarse con el servidor en ejecución desde la ruta configurada para Swagger dentro del proyecto.

## Validación del prototipo

Durante la evaluación del prototipo se trabajaron nueve historias de usuario y 49 criterios de aceptación.

En la primera evaluación se obtuvieron:

```text
39 criterios cumplidos
10 criterios pendientes
79,6 % de cumplimiento
```

Posteriormente se revisaron y corrigieron los criterios pendientes relacionados con:

- obligatoriedad de Cargo y País;
- usuarios inactivos;
- protección de rutas;
- mensaje cuando el empleado no tiene cursos asignados;
- bloqueo de evaluaciones;
- acceso mediante el botón Presentar evaluación;
- reintentos;
- visualización del último puntaje;
- acceso al certificado.

Los ajustes fueron probados nuevamente antes de incorporarlos a la versión final.

## Buenas prácticas aplicadas

Durante el desarrollo se utilizaron prácticas orientadas a mejorar la calidad y mantenibilidad del software, entre ellas:

- separación entre frontend y backend;
- control de acceso según rol;
- variables de entorno para datos de configuración;
- contraseñas procesadas mediante bcrypt;
- validación de información tanto en frontend como en backend;
- programación orientada a objetos;
- separación de responsabilidades;
- manejo de errores;
- documentación de API;
- pruebas unitarias;
- control de versiones mediante Git;
- commits separados según los principales ajustes realizados.

## Control de versiones

El proyecto utiliza Git y GitHub para mantener la trazabilidad de los cambios realizados durante la etapa final.

Entre los cambios registrados se encuentran:

- versión base funcional;
- corrección de criterios de aceptación pendientes;
- implementación de programación orientada a objetos;
- incorporación de pruebas unitarias;
- documentación final del proyecto.

## Documentación académica

En la carpeta `documentacion` se incluyen los principales entregables que sustentan la evolución del proyecto:

- Actividad 2: definición y alcance del proyecto.
- Actividad 4: prototipo y matriz de criterios de aceptación.
- Manual técnico.
- Manual de usuario.

## Autor

**Carlos Beleño**

Proyecto académico desarrollado para la asignatura **Desarrollo de Software**.

## Repositorio

https://github.com/CarlosBeleno117/ITOS-Academy-Desarrollo-Software