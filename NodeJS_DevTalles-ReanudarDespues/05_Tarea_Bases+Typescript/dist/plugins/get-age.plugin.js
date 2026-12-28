"use strict";
// Patron adaptador, para encapsular dependencias en un solo archivo para evitar hacer refactorizaciones innecesarias
Object.defineProperty(exports, "__esModule", { value: true });
exports.getAge = void 0;
// import getAgePlugin from "get-age";
const getAge = (birthdate) => {
    // if (!birthdate) return new Error("Birthdate is required");
    return new Date().getFullYear() - new Date(birthdate).getFullYear();
};
exports.getAge = getAge;
