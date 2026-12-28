// const { getUUID } = require("../plugins/get-id.plugin");
// const { getAge } = require("../plugins/get-age.plugin");

// const { getAge, getUUID } = require("../plugins");

// Un factory function es una funcion que genera otra funcion

const buildMakePerson = ({ getUUID, getAge }) => {
  return ({ name, birthdate }) => {
    return {
      id: getUUID(),
      name: name,
      birthdate: birthdate,
      age: getAge(birthdate)
    };
  };
};

// const object = { name: "John", birthdate: "2000-10-21" };

// const john = buildPerson(object);

// console.log(john);

module.exports = {
  buildMakePerson
};
