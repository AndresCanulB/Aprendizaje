import { createContext, useEffect, useState, type PropsWithChildren } from "react";
import type { Hero } from "../types/hero.interface";

interface FavoriteHeroContext {
  // State
  favorites: Hero[];
  favoriteCount: number;

  // Methods
  isFavorite: (hero: Hero) => boolean;
  toggleFavorite: (hero: Hero) => void;
}

// eslint-disable-next-line react-refresh/only-export-components
export const FavoriteHeroContext = createContext({} as FavoriteHeroContext);

const getFavoritesFromLocalStorage = (): Hero[] => {
  const favorites = localStorage.getItem("favorites");
  return favorites ? JSON.parse(favorites) : [];
};

export const FavoriteHeroProvider = ({ children }: PropsWithChildren) => {
  const [favorites, setFavorites] = useState<Hero[]>(getFavoritesFromLocalStorage());

  const toggleFavorite = (hero: Hero) => {
    const heroExist = favorites.find((favorite) => favorite.id === hero.id);

    if (heroExist) {
      // Si el heroes es favorito, lo eliminamos de la lista y creamos una nueva
      const newFavorites = favorites.filter((favorite) => favorite.id !== hero.id);
      setFavorites(newFavorites);
      return;
    }

    // Si no existe el heroes no es favorito, lo añadimos a la lista
    setFavorites([...favorites, hero]);
  };

  const isFavorite = (hero: Hero) => {
    return favorites.some((favorite) => favorite.id === hero.id);
  };

  useEffect(() => {
    localStorage.setItem("favorites", JSON.stringify(favorites));
  }, [favorites]);

  return (
    <>
      {/* Provider */}
      <FavoriteHeroContext
        value={{
          // State
          favorites: favorites,
          favoriteCount: favorites.length,

          // Methods
          // Funcion para averiguar si un personaje se encuentra dentro de la lista de favoritos
          isFavorite: isFavorite,
          toggleFavorite: toggleFavorite
        }}
      >
        {children}
      </FavoriteHeroContext>
    </>
  );
};
