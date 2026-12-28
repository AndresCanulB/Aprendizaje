import { NavigationMenu, NavigationMenuItem, NavigationMenuLink, NavigationMenuList } from "@/components/ui/navigation-menu";
import { cn } from "cn";
import { Link, useLocation } from "react-router";

export const CustomMenu = () => {
  // useLocation permite saber en que ruta se encuentra el usuario actualmente
  const { pathname } = useLocation();

  const isActive = (path: string) => {
    return pathname === path;
  };

  return (
    <NavigationMenu className="py-5">
      <NavigationMenuList>
        <NavigationMenuItem>
          {/* cn permite implementar logica para mezclar estilos. */}
          <NavigationMenuLink asChild className={cn(isActive("/") && "bg-slate-200", "p-2 rounded-md")}>
            <Link to="/">Inicio</Link>
          </NavigationMenuLink>
        </NavigationMenuItem>
        <NavigationMenuItem>
          <NavigationMenuLink asChild className={cn(isActive("/search") && "bg-slate-200", "p-2 rounded-md")}>
            <Link to="/search">Buscar superheroes</Link>
          </NavigationMenuLink>
        </NavigationMenuItem>
      </NavigationMenuList>
    </NavigationMenu>
  );
};
