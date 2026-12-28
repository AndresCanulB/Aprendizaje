// No se deben probar las funciones de una libreria, ya que ya deben estar probadas
import { getUUID } from "../../src/plugins/get-id.plugin";
import { describe, expect, test } from '@jest/globals';

// Se debe probar como estas librerias interactuan con nuestro codigo
describe("plugins/get-id.plugin.ts", () => {
  test("getUUID() should return a UUID", () => {
    const uuid = getUUID();

    expect(typeof uuid).toBe("string");
    expect(uuid.length).toBe(36);
  });
});
