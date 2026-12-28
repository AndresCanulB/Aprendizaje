import axios from "axios";

const tesloApi = axios.create({
  baseURL: import.meta.env.VITE_API_URL
});

tesloApi.interceptors.request.use((config) => {
  const token = localStorage.getItem("token");

  if (token) config.headers.Authorization = `Bearer ${token}`;

  return config;
});

// TODO: Interceptores

export { tesloApi };

/*

Que es Axios?

Axios es una librería cliente HTTP basada en promesas para JavaScript y TypeScript. 

Funciona tanto en el navegador como en entornos del lado del servidor (Node.js).

Se utiliza para comunicarse con servidores y APIs REST (hacer peticiones GET, POST, PUT, DELETE, etc.).

¿Por qué se usa Axios en vez del fetch nativo de JavaScript?

Aunque los navegadores modernos incluyen la API nativa fetch, Axios es muy popular porque resuelve varias limitaciones y simplifica el código.

Ventajas de Axios vs Fetch/Api

- Transformacion automatica a Json con res.data

- Manejo automatico de errores HTTP, ya que las fallas saltan automaticamente al bloque catch.

- Configuracion base (baseURL), soporta instancias reutilizables con axios.create()

- Interceptores nativos

- Cancelacion de peticiones simplificada

- Soporte integrado de progresos de carga (onUploadProgress)

Cuando usar Fetch API o Axios?

Fetch API:

- Proyectos pequeños o scripts sencillos: Si deseas mantener el tamaño del bundle lo más liviano posible.

- Frameworks modernos con fetch extendido (como Next.js): Next.js extiende el fetch nativo para agregarle caché automático, revalidación incremental (ISR) y optimizaciones de Server Components.

- Pocas peticiones HTTP: Tu aplicación solo consume uno o dos endpoints puntuales sin flujos complejos de autenticación.

- Desarrollo de librerías/paquetes: Si estás creando una librería para que otros la usen y quieres mantenerla con cero dependencias externas.

Axios:

- Aplicaciones medianas o grandes (SPAs como React con Vite): Haces decenas o cientos de peticiones a un backend propio o APIs complejas (como esta tienda Teslo Shop).

- Necesitas autenticación con Tokens (JWT) y Refresh Tokens: Los interceptores permiten inyectar el token en cada petición y renovarlo automáticamente si expira, sin duplicar código.

Manejo global de errores: Quieres centralizar respuestas ante errores 401 (desloguear usuario) o 403 (sin permisos) en un solo lugar.
Subida o descarga de archivos pesados: Necesitas mostrar barras de progreso al usuario mediante onUploadProgress o onDownloadProgress.

Establecer tiempos de espera (timeout): Configurar fácilmente que si el servidor tarda más de X segundos, la petición se cancele automáticamente.

Código más limpio y legible: Evitas escribir repetidamente if (!res.ok) y await res.json() en cada una de tus funciones.

Regla general:

¿Es una aplicación web completa con autenticación, múltiples rutas y backend REST? 👉 Axios.

¿Es un proyecto ligero, sin dependencias o trabajando con Next.js (App Router)? 👉 Fetch API.

Que son los interceptores?

Los interceptores en Axios son esencialmente middlewares que permiten capturar, modificar o cancelar una petición HTTP o su respuesta antes de que sea procesada por el servidor o por tu código (.then() / .catch()).

¿Para qué sirven?

Existen dos tipos principales:

1. Interceptores de Petición (request)

Se ejecutan antes de que la petición salga hacia el servidor.

Caso de uso más común: Inyectar automáticamente tokens de autenticación (JWT) en los headers (por ejemplo, desde localStorage), añadir timestamps o registrar logs.

2. Interceptores de Respuesta (response)

Se ejecutan cuando el servidor responde, pero antes de que llegue a tu acción o componente.

Caso de uso más común: Manejo global de errores (por ejemplo, detectar un error 401 Unauthorized para desloguear al usuario o renovar el token) o transformar los datos recibidos.

Beneficios clave

Centralización: Evitas tener que enviar manualmente headers: { Authorization: ... } en cada llamada get, post, put, etc.

Mantenibilidad: Si la lógica de autenticación o manejo de errores cambia, solo la modificas en un único lugar.


*/
