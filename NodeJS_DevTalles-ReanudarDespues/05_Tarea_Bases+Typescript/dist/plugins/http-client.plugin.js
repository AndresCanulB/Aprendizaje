"use strict";
// wrapper del patron adaptador
// const httpClientPlugin = {
//   get: async (url) => {
//     const response = await fetch(url);
//     return await response.json();
//   },
//   post: async (url, body) => {},
//   put: async (url, body) => {},
//   delete: async (url) => {}
// };
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.httpClientPlugin = void 0;
// module.exports = {
//   http: httpClientPlugin
// };
// Axios
const axios_1 = __importDefault(require("axios"));
exports.httpClientPlugin = {
    get: async (url) => {
        try {
            const response = await axios_1.default.get(url);
            return response.data;
        }
        catch (error) {
            console.error(error);
        }
    },
    post: async (url, body) => {
        throw new Error("Not implemented");
    },
    put: async (url, body) => {
        throw new Error("Not implemented");
    },
    delete: async (url) => {
        throw new Error("Not implemented");
    }
};
// ES Modules
// export const http = httpClientPlugin;
// ES Modules Default
// export default {
//   http: httpClientPlugin
// };
// CommonJS
// module.exports = {
//   http: httpClientPlugin
// };
