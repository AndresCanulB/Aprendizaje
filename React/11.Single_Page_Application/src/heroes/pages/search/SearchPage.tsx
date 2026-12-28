import { CustomJumbotrom } from "@/components/custom/CustomJumbotrom";
import { HeroStats } from "@/heroes/components/HeroStats";
import { SearchControls } from "./ui/SearchControls";
import { CustomBreadcrumbs } from "@/components/custom/CustomBreadcrumbs";
import { HeroGrid } from "@/heroes/components/HeroGrid";
import { useSearchData } from "@/heroes/hooks/useSearchData";
import { useSearchParams } from "react-router";

const SearchPage = () => {
  const [searchParams] = useSearchParams();

  const options = {
    name: searchParams.get("name") ?? undefined,
    team: searchParams.get("team") ?? undefined,
    category: searchParams.get("category") ?? undefined,
    universe: searchParams.get("universe") ?? undefined,
    status: searchParams.get("status") ?? undefined,
    strength: searchParams.get("strength") ?? undefined
  };

  const { data: searchData = [] } = useSearchData(options);

  if (searchData === undefined) {
    return <div>Cargando...</div>;
  }

  console.log(searchData);

  return (
    <>
      {/* BreadCrumbs */}
      <CustomBreadcrumbs currentPage="Buscador de supeheroes" breadcrumbs={[{ label: "Inicio", to: "/" }]} />

      {/* Header */}
      <CustomJumbotrom title="Busqueda de SuperHeroes" description="Descubre, explora y administra super heroes y villanos" />

      {/* Stats Dashboard */}
      <HeroStats />

      {/* Filter and Search */}
      <SearchControls />

      {/* TODO: Search hero grid */}
      <HeroGrid characters={searchData} />
    </>
  );
};

export default SearchPage;
