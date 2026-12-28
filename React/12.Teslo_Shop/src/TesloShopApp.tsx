import { RouterProvider } from "react-router";
import type { PropsWithChildren } from "react";
import { appRouter } from "./app.router";

import { QueryClient, QueryClientProvider, useQuery } from "@tanstack/react-query";
import { ReactQueryDevtools } from "@tanstack/react-query-devtools";
import { Toaster } from "sonner";
import { CustomFullScreenLoading } from "./components/custom/CustomFullScreenLoading";
import { useAuthStore } from "./auth/store/auth.store";

const queryClient = new QueryClient();

function CheckAuthProvider({ children }: PropsWithChildren) {
  const { checkAuthStatus } = useAuthStore();

  const { isLoading } = useQuery({
    queryKey: ["auth"],
    queryFn: checkAuthStatus,
    refetchOnWindowFocus: true,
    refetchInterval: 1000 + 60 + 1.5, // Esperar por una hora y media hasta hacer otra peticion
    retry: false
  });

  if (isLoading) return <CustomFullScreenLoading />;

  return children;
}

export const TesloShopApp = () => {
  return (
    <QueryClientProvider client={queryClient}>
      <Toaster />
      {/* Custom Provider */}
      <CheckAuthProvider>
        <RouterProvider router={appRouter} />
      </CheckAuthProvider>
      <ReactQueryDevtools initialIsOpen={false} />
    </QueryClientProvider>
  );
};
