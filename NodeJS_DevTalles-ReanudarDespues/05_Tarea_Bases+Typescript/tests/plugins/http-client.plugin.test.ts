import { httpClientPlugin } from "../../src/plugins/http-client.plugin";
import { describe, expect, test } from "@jest/globals";

describe("plugins/http-client.plugin.ts", () => {
  test("httpClientPlugin.get() should return a string", async () => {
    const data = await httpClientPlugin.get("https://jsonplaceholder.typicode.com/todos/1");

    expect(data).toEqual({
      userId: 1,
      id: 1,
      title: "delectus aut autem",
      completed: expect.any(Boolean) // Se puede agregar una validacion de tipos de datos
    });
  });

  test("httpClientPlugin should have POST, PUT and DELETE methods", () => {
    // Usar console.log para saber que tipo de dato es la variable con la que vamos a testear

    // console.log(typeof httpClientPlugin.post);

    expect(httpClientPlugin).toEqual({
      get: expect.any(Function),
      post: expect.any(Function),
      put: expect.any(Function),
      delete: expect.any(Function)
    });

    expect(typeof httpClientPlugin.post).toBe("function");
    expect(typeof httpClientPlugin.put).toBe("function");
    expect(typeof httpClientPlugin.delete).toBe("function");
    expect(typeof httpClientPlugin.get).toBe("function");
  });
});
