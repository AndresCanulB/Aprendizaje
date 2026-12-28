// console.log(process.env.PORT ?? 3000);

const { OS, USERNAME, npm_lifecycle_script } = process.env;

// console.table({ OS, USERNAME, npm_lifecycle_script });

const characters = ["Flash", "Superman", "Green Lantern", "Batman"];

const [, , , batman] = characters;

// console.log(batman);
