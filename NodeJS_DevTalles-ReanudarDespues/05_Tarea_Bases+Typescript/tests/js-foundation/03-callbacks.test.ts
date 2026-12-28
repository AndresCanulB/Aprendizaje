import { describe, expect, test } from "@jest/globals";
import { getUserById } from "../../src/js-foundation/03-callbacks";

describe("js-foundation/03-callbacks.ts", () => {
  test("getUserById should return an error if user does not exist", (done) => {
    // Agregar done para ejecutar pruebas en codigo asincrono
    const id = 10;
    getUserById(id, (error, user) => {
      expect(error).toBe(`User not found with id ${id}`);
      expect(user).toBeUndefined();

      done(); // Llamar a done() para que espere a que termine el codigo de la prueba
    });
  });

  test("getUserById should return John Doe", (done) => {
    const id = 1;

    const userData = {
      id: 1,
      name: "John Doe"
    };

    getUserById(id, (error, user) => {
      // toBe se usa en datos primitivos
      // toEstrictEqual se usa con objetos
      expect(user).toStrictEqual(userData);
      expect(error).toBeUndefined();

      done();
    });
  });
});
