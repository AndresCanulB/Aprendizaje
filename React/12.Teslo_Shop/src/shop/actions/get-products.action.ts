import { tesloApi } from "@/api/tesloApi";
import type { ProductsResponse } from "@/interfaces/products.response";

// Codigo agnostico: No esta encadenado a React o Tanstack Query

interface Options {
  limit?: number | string;
  offset?: number | string;
  sizes?: string;
  gender?: string;
  maxPrice?: number;
  minPrice?: number;
  query?: string;
}

export const getProductsAction = async (options: Options): Promise<ProductsResponse> => {
  const { limit, offset, sizes, gender, maxPrice, minPrice, query } = options;

  const { data } = await tesloApi.get<ProductsResponse>("/products", {
    params: {
      limit,
      offset,
      sizes,
      gender,
      maxPrice,
      minPrice,
      q: query
    }
  });

  const productsWithImageUrls = data.products.map((product) => ({
    ...product,
    images: product.images.map((image) => `${import.meta.env.VITE_API_URL}/files/product/${image}`)
  }));

  return {
    ...data,
    products: productsWithImageUrls
  };
};
