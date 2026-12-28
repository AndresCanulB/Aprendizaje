// getUUID is a function that returns a UUID

const { v4: uuidv4 } = require("uuid");

const getUUID = () => {
  return uuidv4();
};

module.exports = {
  getUUID
};
