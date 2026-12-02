# Diciembre mágico V4
React 18 + TypeScript + Vite + Tailwind + Framer Motion. Canvas para nieve y vaho. Recursos provisionales de V3. No es una villa 3D real: Three/R3F están declarados para una fase posterior, no utilizados. Mapa ilustrativo, no misiones funcionales. Día 1 provisional; editar src/main.tsx. Progreso local. No subir contenido privado.

## GitHub Pages
Subir index.html, package.json, tsconfig.json, vite.config.ts, tailwind.config.cjs, postcss.config.cjs, src y public a la raíz. En GitHub crear manualmente `.github/workflows/pages.yml` con el contenido incluido (el navegador puede omitir carpetas ocultas). Settings > Pages > Source > GitHub Actions. Actions > Publicar calendario > Run workflow si es necesario. La compilación instala dependencias en GitHub. No requiere terminal local. No se ha ejecutado build en este entorno.

## Supabase opcional
Ejecutar supabase/setup.sql en SQL Editor; insertar mensajes en advent_gifts. Configurar variables del repositorio VITE_SUPABASE_URL y VITE_SUPABASE_ANON_KEY (clave pública, nunca service role). Volver a ejecutar workflow. La función controla fecha en servidor, pero no autentica a Pau; no usar para contenido privado. Sin configuración solo hay contenido provisional local.
