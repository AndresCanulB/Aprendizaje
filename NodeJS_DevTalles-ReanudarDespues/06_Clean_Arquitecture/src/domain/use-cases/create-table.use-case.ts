export interface CreateTableUseCase {
  execute: (options: CreateTableOptions) => string;
}

export interface CreateTableOptions {
  base: number;
  limit?: number;
}

export class CreateTable implements CreateTableUseCase {
  constructor() {
    //  DI - Dependency Injection
  }

  // Dentro de execute podemos usar las dependencias injectadas del constructor
  execute({ base, limit = 10 }: CreateTableOptions) {
    let outputMessage = `
========================================
            Tabla del ${base}
========================================\n
`;

    for (let i = 0; i <= limit; i++) {
      outputMessage += `${base} x ${i} = ${base * i}\n`;
    }

    return outputMessage;
  }
}
