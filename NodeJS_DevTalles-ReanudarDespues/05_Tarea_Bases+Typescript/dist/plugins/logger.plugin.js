"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.buildLogger = exports.logger = void 0;
const winston_1 = __importDefault(require("winston"));
const { combine, timestamp, json } = winston_1.default.format;
// Patron adaptador
exports.logger = winston_1.default.createLogger({
    level: "info",
    format: combine(timestamp(), json()),
    //   defaultMeta: { service: "user-service" },
    transports: [
        new winston_1.default.transports.File({ filename: "error.log", level: "error" }),
        //
        new winston_1.default.transports.File({ filename: "combined.log" })
    ]
});
exports.logger.add(new winston_1.default.transports.Console({
    format: winston_1.default.format.simple()
}));
// Factory function
const buildLogger = (service) => {
    return {
        log: (message) => {
            exports.logger.log("info", { message, service });
        },
        error: (message) => {
            exports.logger.error("error", { message, service, at: new Date().toISOString() });
        }
    };
};
exports.buildLogger = buildLogger;
