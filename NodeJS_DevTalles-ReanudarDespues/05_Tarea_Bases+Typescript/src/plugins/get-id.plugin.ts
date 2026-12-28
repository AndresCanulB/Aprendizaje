// getUUID is a function that returns a UUID

import { randomUUID } from "node:crypto";

export const getUUID = () => {
  return randomUUID();
};
