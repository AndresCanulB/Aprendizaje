import { useQuery } from "@tanstack/react-query";
import { getSummaryAction } from "../actions/get-summary-action";

// Custom hook para obtener los datos estadisticos de los heroes
// Se puede devolver directamente el useQuery creando un wrapper
export const useHeroSummary = () => {
  return useQuery({
    queryKey: ["summary-information"],
    queryFn: getSummaryAction,
    staleTime: 1000 * 60 * 5 // 5 minutos
  });
};
