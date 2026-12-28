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

// module.exports = {
//   http: httpClientPlugin
// };

// Axios

const axios = require("axios");

const httpClientPlugin = {
  get: async (url) => {
    try {
      const response = await axios.get(url);
      return response.data;
    } catch (error) {
      console.error(error);
    }
  },
  post: async (url, body) => {},
  put: async (url, body) => {},
  delete: async (url) => {}
};

module.exports = {
  http: httpClientPlugin
};
