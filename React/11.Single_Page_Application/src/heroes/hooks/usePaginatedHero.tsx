import { useQuery } from "@tanstack/react-query";
import { getHeroesByPageAction } from "../actions/get-heroes-by-page-action";

// Cuando la QueryFn recibe argumentos, dichos argumentos deben estar dentro de queryKey
export const usePaginatedHero = (page: number, limit: number, category = "all") => {
  return useQuery({
    queryKey: ["heroes", { page, limit, category }], // Cuando deseo que los argumentos no sean posicionales se envuelve dentro de un arreglo
    queryFn: () => getHeroesByPageAction(page, limit, category),
    staleTime: 1000 * 60 * 5 // 5 minutos
  });
};
