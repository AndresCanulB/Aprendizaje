import type { Hero } from "../types/hero.interface";
import { HeroGridCard } from "./HeroGridCard";

interface Props {
  characters: Hero[];
}

export const HeroGrid = ({ characters }: Props) => {
  return (
    <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8 mb-8">
      {characters.map((character) => (
        <HeroGridCard
          key={character.id}
          // Existen muchas formas de pasar las props: En este caso se puede mandar el objeto entero o las propiedades individuales

          // Se pasa el objeto completo:

          character={character}

          // Se pasan las propiedades individuales:

          // status={character.status}
          // universe={character.universe}
          // alias={character.alias}
          // name={character.name}
          // category={character.category}
          // team={character.team}
          // durability={character.durability}
          // powers={character.powers}
          // image={character.image}
          // speed={character.speed}
          // intelligence={character.intelligence}
          // strength={character.strength}
          // description={character.description}
          // firstAppearance={character.firstAppearance}
        />
      ))}
    </div>
  );
};
