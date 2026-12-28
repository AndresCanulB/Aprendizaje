import { describe, expect, test } from "@jest/globals";

// AAA

describe("Test in the app file", () => {
  test("The result should be 30", () => {
    // 1. Arrange (Preparacion)
    const num1 = 10;
    const num2 = 20;

    // 2. Act (Desarrollo)
    const result = num1 + num2;

    // 3. Assert (Comparacion)
    expect(result).toBe(30);
  });
});
