import { StrictMode } from "react";
import { createRoot } from "react-dom/client";
import { TesloShopApp } from "./TesloShopApp";

import "./index.css";

createRoot(document.getElementById("root")!).render(
  <StrictMode>
    <TesloShopApp />
  </StrictMode>
);

/*

Autenticacion: Ver que usuarios han iniciado sesion en la aplicacion y quienes son

Autorizacion: Determinar si dichos usuarios tienen permitido ingresar a los modulos de la aplicacion

*/
