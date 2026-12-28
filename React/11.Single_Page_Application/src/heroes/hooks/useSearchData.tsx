import { useQuery } from "@tanstack/react-query";
import { searchHeroesAction } from "../actions/search-heroes.action";

interface Options {
  name?: string;
  team?: string;
  category?: string;
  universe?: string;
  status?: string;
  strength?: string;
}

export const useSearchData = ({ name, team, category, universe, status, strength }: Options) => {
  return useQuery({
    queryKey: ["search-information", { name, team, category, universe, status, strength }],
    queryFn: () => searchHeroesAction({ name, team, category, universe, status, strength }),
    staleTime: 1000 * 60 * 5
  });
};
