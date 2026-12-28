import { yarg } from "./config/plugins/args.plugin";
import { ServerApp } from "./presentation/server-app";

// process posee argv (argument values) para mandar valores al sistema por consola.
// console.log(yarg.b);

(async () => {
  await main();
})();

async function main() {
  const { b: base, l: limit, s: showTable, n: fileName, d: fileDestination } = yarg;

  ServerApp.run({ base, limit, showTable, fileName, fileDestination });
}

/*

Cuando la flag es booleana, con solamente agregar la bandera, el valor sera true aunque por defecto sea false.

-t = true

*/
