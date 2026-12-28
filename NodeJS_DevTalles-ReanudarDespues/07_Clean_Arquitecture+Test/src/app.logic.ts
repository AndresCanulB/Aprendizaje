import fs from "fs";
import { yarg } from "./config/plugins/args.plugin";

const { b: base, l: limit, s: show } = yarg;

let outputMessage = `

======================================
        Tabla del ${base}
======================================

`;

for (let i = 0; i <= limit; i++) {
  outputMessage += `${base} x ${i} = ${base * i}\n`;
}

if (show) console.log(outputMessage);

const outputPath = `outputs`;

fs.mkdirSync(outputPath, { recursive: true });

fs.writeFileSync(`${outputPath}/tabla-${base}.txt`, outputMessage);

console.log("File created!");

// Tarea resuelta a mi manera:

// import fs from "fs";

// const base = 8;
// const outputMessage = `

// =============================
//         Tabla del ${base}
// =============================

// ${base} x 1 = ${base * 1}
// ${base} x 2 = ${base * 2}
// ${base} x 3 = ${base * 3}
// ${base} x 4 = ${base * 4}
// ${base} x 5 = ${base * 5}
// ${base} x 6 = ${base * 6}
// ${base} x 7 = ${base * 7}
// ${base} x 8 = ${base * 8}
// ${base} x 9 = ${base * 9}

// `;

// console.log(outputMessage);

// const outputPath = `outputs`;

// recursive true crea toda la ruta de directorios que se necesiten
// fs.mkdirSync(outputPath, { recursive: true });

// fs.writeFileSync(`${outputPath}/tabla-${base}.txt`, outputMessage);

// console.log("File created!");

// Solucion de Devtalles:

// import fs from 'fs';

// let outputMessage = '';
// const base = 5;
// const headerMessage = `
// Tabla del ${base}

// `;

// for (let i = 1; i <= 10; i++) {
//   outputMessage += `${base} x ${i} = ${base * i}\n`;
// }

// outputMessage = headerMessage + outputMessage;
// console.log(outputMessage);
