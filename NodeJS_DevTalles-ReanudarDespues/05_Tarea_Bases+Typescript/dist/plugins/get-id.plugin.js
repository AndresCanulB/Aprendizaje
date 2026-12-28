"use strict";
// getUUID is a function that returns a UUID
Object.defineProperty(exports, "__esModule", { value: true });
exports.getUUID = void 0;
const node_crypto_1 = require("node:crypto");
const getUUID = () => {
    return (0, node_crypto_1.randomUUID)();
};
exports.getUUID = getUUID;
