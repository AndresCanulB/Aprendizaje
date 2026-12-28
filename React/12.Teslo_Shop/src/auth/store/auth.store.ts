import type { User } from "@/interfaces/user.interface";
import { create } from "zustand";
import { loginAction } from "../actions/login.action";
import { checkAuthAction } from "../actions/check-auth.action";
import { registerAction } from "../actions/register.action";

type AuthStatus = "authenticated" | "not-authenticated" | "checking";

type AuthState = {
  // Properties: Valores
  user: User | null;
  token: string | null;
  authStatus: AuthStatus;

  // Getters: Valores computados
  isAdmin: () => boolean;

  // Actions: Funciones
  login: (email: string, password: string) => Promise<boolean>;
  register: (email: string, password: string, fullName: string) => Promise<boolean>;
  logout: () => void;
  checkAuthStatus: () => Promise<boolean>;
};

// create<Store>() Es la sintaxis que inicializa la funcion create de Zustand
export const useAuthStore = create<AuthState>()((set, get) => ({
  // Implementacion del Store
  user: null,
  token: null,
  authStatus: "checking",

  // Getters
  isAdmin: () => {
    const roles = get().user?.roles || [];

    return roles.includes("admin");

    // La doble negacion fuerza la conversion de cualquier valor a booleano estricto
    // return !!get().user?.roles.includes("admin")

    // (Nota: Escribir Boolean(...) hace exactamente lo mismo:
    // return Boolean(get().user?.roles.includes("admin"));
  },

  // Actions

  register: async (email: string, password: string, fullName: string) => {
    console.log({ email, password });

    try {
      const data = await registerAction(email, password, fullName);
      localStorage.setItem("token", data.token);
      set({ user: data.user, token: data.token, authStatus: "authenticated" });
      return true;
      // eslint-disable-next-line @typescript-eslint/no-unused-vars
    } catch (error) {
      localStorage.removeItem("token");
      set({ user: null, token: null, authStatus: "not-authenticated" });
      return false;
    }
  },

  login: async (email: string, password: string) => {
    console.log({ email, password });

    try {
      const data = await loginAction(email, password);
      localStorage.setItem("token", data.token);
      set({ user: data.user, token: data.token, authStatus: "authenticated" });
      return true;
      // eslint-disable-next-line @typescript-eslint/no-unused-vars
    } catch (error) {
      localStorage.removeItem("token");
      set({ user: null, token: null, authStatus: "not-authenticated" });
      return false;
    }
  },
  logout: () => {
    localStorage.removeItem("token");
    set({ user: null, token: null, authStatus: "not-authenticated" });
  },

  checkAuthStatus: async () => {
    try {
      const { user, token } = await checkAuthAction();

      set({
        user: user,
        token: token,
        authStatus: "authenticated"
      });

      return true;
      // eslint-disable-next-line @typescript-eslint/no-unused-vars
    } catch (error) {
      set({ user: undefined, token: undefined, authStatus: "not-authenticated" });
    }
    return false;
  }
}));

// Guia de Zustand

// Zustand utiliza Closures

// type Store = {
//   count: number;
//   inc: () => void;
//   dec: () => void;
//   incBy: (value: number) => void;
// };

// export const useStore = create<Store>()((set) => ({
//   count: 100,
//   inc: () => set((state) => ({ count: state.count + 1 })),
//   dec: () => set((state) => ({ count: state.count - 1 })),
//   incBy: (value: number) => set((state) => ({ count: state.count + value }))
// }));
