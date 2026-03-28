// https://nuxt.com/docs/api/configuration/nuxt-config
export default defineNuxtConfig({
  compatibilityDate: "2025-07-15",
  modules: ["@nuxtjs/supabase", "@nuxtjs/tailwindcss"],
  supabase: {
    redirect: true,
    redirectOptions: {
      login: '/login',
      callback: '/confirm',
      include: ['/admin(/*)?', '/client(/*)?', '/confirm' ],
      exclude: ['/login', '/shapa', '/']
    }
  },
  devtools: { enabled: true },
});
