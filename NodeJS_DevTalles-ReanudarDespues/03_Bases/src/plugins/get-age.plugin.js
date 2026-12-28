// Patron adaptador, para encapsular dependencias en un solo archivo para evitar hacer refactorizaciones innecesarias

const getAgePlugin = require("get-age");

const getAge = (birthdate) => {
  if (!birthdate) return new Error("Birthdate is required");

  return getAgePlugin(birthdate);
};

module.exports = {
  getAge
};
