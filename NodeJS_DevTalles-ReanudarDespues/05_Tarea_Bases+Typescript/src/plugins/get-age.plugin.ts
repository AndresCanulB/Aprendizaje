// Patron adaptador, para encapsular dependencias en un solo archivo para evitar hacer refactorizaciones innecesarias

// import getAgePlugin from "get-age";

export const getAge = (birthdate: string) => {
  // if (!birthdate) return new Error("Birthdate is required");

  return new Date().getFullYear() - new Date(birthdate).getFullYear();
};
