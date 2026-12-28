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

import axios from "axios";

export const httpClientPlugin = {
  get: async (url: string) => {
    try {
      const response = await axios.get(url);
      return response.data;
    } catch (error) {
      console.error(error);
    }
  },
  post: async (url: string, body: Object) => {
    throw new Error("Not implemented");
  },
  put: async (url: string, body: Object) => {
    throw new Error("Not implemented");
  },
  delete: async (url: string) => {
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
