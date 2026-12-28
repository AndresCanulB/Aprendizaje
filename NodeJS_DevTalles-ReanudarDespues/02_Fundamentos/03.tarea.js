const fs = require("fs");

const content = fs.readFileSync("README.md", "utf8");

const words = content.split(" ");

console.log("Palabras:", words.length);

// const reactWordCount = words.filter((word) => word.toLowerCase().includes("react")).length;

// Usar el match para buscar una palabra en un string
const reactWordCount = content.match(/react/gi ?? []).length;

console.log("Palabras React:", reactWordCount); // Case Insensitive
