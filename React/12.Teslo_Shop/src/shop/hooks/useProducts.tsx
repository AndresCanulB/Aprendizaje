import { useQuery } from "@tanstack/react-query";
import { getProductsAction } from "../actions/get-products.action";
import { useParams, useSearchParams } from "react-router";

export const useProducts = () => {
  // Todo: viene logica
  const [searchParams] = useSearchParams();

  // El useParams se utiliza para obtener valores de segmentos de ruta
  const { gender } = useParams();

  // El searchParams se utiliza para obtener los QueryParameters
  const limit = searchParams.get("limit") || 9;
  const page = searchParams.get("page") || 1;
  const sizes = searchParams.get("sizes") || undefined;
  const query = searchParams.get("query") || undefined;

  const offset = (Number(page) - 1) * Number(limit);

  const priceTag = searchParams.get("price") || "any";
  let minPrice = undefined;
  let maxPrice = undefined;

  switch (priceTag) {
    case "0-50":
      minPrice = 0;
      maxPrice = 50;
      break;
    case "50-100":
      minPrice = 50;
      maxPrice = 100;
      break;
    case "100-200":
      minPrice = 100;
      maxPrice = 200;
      break;
    case "200+":
      minPrice = 200;
      break;
  }

  console.log({ priceTag });

  return useQuery({
    queryKey: ["products", { limit, offset, sizes, gender, maxPrice, minPrice, query }],
    queryFn: () =>
      getProductsAction({
        limit: isNaN(+limit) ? 9 : limit,
        offset: isNaN(offset) ? 0 : offset,
        sizes,
        gender,
        maxPrice,
        minPrice,
        query
      }),
    staleTime: 1000 * 60 * 5
  });
};
