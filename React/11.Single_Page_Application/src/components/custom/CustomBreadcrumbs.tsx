import { Breadcrumb, BreadcrumbItem, BreadcrumbLink, BreadcrumbList, BreadcrumbPage, BreadcrumbSeparator } from "@/components/ui/breadcrumb";
import { Fragment } from "react";
import { Link } from "react-router";

interface Breadcrumb {
  label: string;
  to: string;
}

interface Props {
  currentPage?: string;
  breadcrumbs?: Breadcrumb[];
}

export const CustomBreadcrumbs = ({ currentPage, breadcrumbs }: Props) => {
  return (
    <Breadcrumb className="my-5">
      <BreadcrumbList>
        {/* asChild es un patron de RadixUI que hace que el componente se fusione con el componente que esta envolviendo */}
        {/* En este caso se necesita que se use la navegacion de Link de React Router */}
        {breadcrumbs.map((breadcrumb) => (
          // Al usar .map cada elemento dentro debe tener una key unica.
          // Dentro de un .map no se puede usar un fragmento corto <> ya que no acepta props.
          // Para esto se debe usar un fragmento explicito que si acepta key.
          <Fragment key={breadcrumb.to}>
            <BreadcrumbItem>
              <BreadcrumbLink asChild>
                <Link to={breadcrumb.to}>{breadcrumb.label}</Link>
              </BreadcrumbLink>
            </BreadcrumbItem>
            <BreadcrumbSeparator />
          </Fragment>
        ))}

        {currentPage && (
          <BreadcrumbItem>
            <BreadcrumbPage className="text-black">{currentPage}</BreadcrumbPage>
          </BreadcrumbItem>
        )}
      </BreadcrumbList>
    </Breadcrumb>
  );
};
