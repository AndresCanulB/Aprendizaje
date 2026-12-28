import { describe, expect, jest, test } from "@jest/globals";
import { buildLogger, logger as winstonLogger } from "../../src/plugins/logger.plugin";

describe("plugins/logger.plugin.ts", () => {
  test("buildLogger should return a function logger", () => {
    const logger = buildLogger("test");

    expect(typeof logger.log).toBe("function");
    expect(typeof logger.error).toBe("function");
  });

  test("logger.log should log a message", () => {
    const winstonLoggerMock = jest.spyOn(winstonLogger, "log");
    const message = "test message";
    const service = "test service";

    const logger = buildLogger(service);

    logger.log(message);

    expect(winstonLoggerMock).toHaveBeenCalledWith(
      "info",
      // Utilizar objectContaining para validar que solo algunos datos se encuentren en el objeto
      expect.objectContaining({
        level: "info",
        message,
        service
      })
    );
  });
});
