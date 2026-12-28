import { SaveFile } from "./save-file.use-case";
import fs from "fs";

describe("App", () => {
  const customOptions = {
    fileContent: "New custom content",
    fileDestination: "custom-outputs/file-destination",
    fileName: "custom-table-name"
  };

  const customFilePath = `${customOptions.fileDestination}/${customOptions.fileName}.txt`;

  // beforeEach(() => {
  //   jest.clearAllMocks();
  //   const logMock = jest.fn();
  // });

  afterEach(() => {
    // clean up

    try {
      fs.rmSync("custom-outputs", { recursive: true });
      fs.rmSync("outputs", { recursive: true });
    } catch (error) {
      console.log(`Los directorios no fueron creados
        ${error}`);
    }
  });

  test("Should save file with default values", () => {
    const saveFile = new SaveFile();

    const options = {
      fileContent: "test content"
    };

    const result = saveFile.execute(options);

    const filePath = "outputs/table.txt";

    expect(result).toBeTruthy();
    const fileExists = fs.existsSync(filePath); // Ojo puede dar un falso positivo
    const fileContent = fs.readFileSync(filePath, { encoding: "utf-8" });

    expect(fileExists).toBe(true);
    expect(fileContent).toBe(options.fileContent);
  });

  test("Should have file with custom values", () => {
    const saveFile = new SaveFile();

    const result = saveFile.execute(customOptions);

    expect(result).toBeTruthy;

    const fileExists = fs.existsSync(customFilePath);
    const fileContent = fs.readFileSync(customFilePath, { encoding: "utf-8" });

    expect(fileExists).toBe(true);
    expect(fileContent).toBe(customOptions.fileContent);
  });

  test("Should return false if directory could not be created", () => {
    const saveFile = new SaveFile();

    /*
    
    Cada que se ejecuta un espia y mock, ensucia el ciclo del testing, por eso hay que limpiarlos
    
    */
    const mkdirSpy = jest.spyOn(fs, "mkdirSync").mockImplementation(() => {
      throw new Error("This is a custom error message from testing");
    });

    const result = saveFile.execute(customOptions);

    expect(result).toBe(false);

    // Limpiar el mock y e spy
    mkdirSpy.mockRestore();
  });

  test("Should return false if file could not be created", () => {
    const saveFile = new SaveFile();
    const mkdirSpy = jest.spyOn(fs, "mkdirSync").mockImplementation(() => {
      throw new Error("This is a custom error message from testing");
    });

    const result = saveFile.execute(customOptions);

    expect(result).toBe(false);

    mkdirSpy.mockRestore();
  });
});
