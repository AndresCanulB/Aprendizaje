const fs = require("fs");

const data = fs.readFileSync("README.md", "utf8"); // Especificar el encoding

// Usar replace para remplazar texto en un string
const newContent = data.replace(/React/gi, "Angular"); // Remplaza React por Angular

// Expresiones regulares: Global: g | Case-Insensitive: i

console.log(newContent);

fs.writeFileSync("README-Angular.md", newContent);
