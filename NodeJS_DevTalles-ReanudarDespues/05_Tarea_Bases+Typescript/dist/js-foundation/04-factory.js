"use strict";
// const { getUUID } = require("../plugins/get-id.plugin");
// const { getAge } = require("../plugins/get-age.plugin");
Object.defineProperty(exports, "__esModule", { value: true });
exports.buildMakePerson = void 0;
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
exports.buildMakePerson = buildMakePerson;
// const object = { name: "John", birthdate: "2000-10-21" };
// const john = buildPerson(object);
// console.log(john);
