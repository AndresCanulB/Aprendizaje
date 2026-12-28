// const { getAge, getUUID } = require("./plugins");

// import { buildLogger } from "./plugins/logger.plugin";

// const { emailTemplate } = require("./js-foundation/01-template");

// require("./js-foundation/02-destructuring");

// const { buildMakePerson } = require("./js-foundation/04-factory");

// const { getUserById } = require("./js-foundation/03-callbacks.js");

// console.log(emailTemplate);

// const id = 1;

// getUserById(id, (error, user) => {
//   if (error) throw new Error(error);

//   getUserById(2, (error, user2) => {
//     if (error) throw new Error(error);

//     console.log({ user, user2 });
//   });
// });

// Creamos una variable que alberga una funcion y devuelve el objeto
// const makePerson = buildMakePerson({ getUUID, getAge }); // Al llamar a la factory function le pasamos las dependencias como parametros

// const object = { name: "John", birthdate: "2000-10-21" };

// const john = makePerson(object);

// console.log(john);

// const getPokemonById = require("./js-foundation/05-promises");

// getPokemonById(1).then((pokemon) => console.log({ pokemon }));

// const logger = buildLogger("app.js");

// logger.log("Hola mundo");
// logger.error("Esto es algo malo");
