// const { getUUID } = require("../plugins/get-id.plugin");
// const { getAge } = require("../plugins/get-age.plugin");

interface BuildMakerPersonOptions {
  getUUID: () => string;
  getAge: (birthdate: string) => number;
}

interface PersonOptions {
  name: string;
  birthdate: string;
}

// Un factory function es una funcion que genera otra funcion

export const buildMakePerson = ({ getUUID, getAge }: BuildMakerPersonOptions) => {
  return ({ name, birthdate }: PersonOptions) => {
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
