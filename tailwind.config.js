/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    "./components/**/*.{js,vue,ts}",
    "./layouts/**/*.vue",
    "./pages/**/*.vue",
    "./plugins/**/*.{js,ts}",
    "./app.vue",
    "./error.vue",
  ],
  theme: {
    extend: {
      colors: {
        // Nuevo esquema solicitado para MatoShop (palette: graphite, watermelon, pumpkin_spice, willow_green, emerald)
        graphite: {
          DEFAULT: '#363537',
          100: '#0b0a0b',
          200: '#151516',
          300: '#201f21',
          400: '#2b2a2c',
          500: '#363537',
          600: '#5e5c60',
          700: '#868489',
          800: '#aeadb0',
          900: '#d7d6d8'
        },
        watermelon: {
          DEFAULT: '#ef2d56',
          100: '#35040f',
          200: '#6a081d',
          300: '#9f0c2c',
          400: '#d4103b',
          500: '#ef2d56',
          600: '#f25879',
          700: '#f6829b',
          800: '#f9acbc',
          900: '#fcd5de'
        },
        pumpkin_spice: {
          DEFAULT: '#ed7d3a',
          100: '#361705',
          200: '#6c2e0a',
          300: '#a2450f',
          400: '#d95c14',
          500: '#ed7d3a',
          600: '#f09662',
          700: '#f4b189',
          800: '#f8cbb1',
          900: '#fbe5d8'
        },
        willow_green: {
          DEFAULT: '#8cd867',
          100: '#1a330d',
          200: '#34661a',
          300: '#4d9928',
          400: '#68cb36',
          500: '#8cd867',
          600: '#a5e087',
          700: '#bbe8a5',
          800: '#d2f0c3',
          900: '#e8f7e1'
        },
        emerald: {
          DEFAULT: '#2fbf71',
          100: '#092717',
          200: '#134d2d',
          300: '#1c7444',
          400: '#259a5a',
          500: '#2fbf71',
          600: '#51d58c',
          700: '#7cdfa9',
          800: '#a8eac6',
          900: '#d3f4e2'
        },
        // Colores anteriores mantenidos para compatibilidad de archivos ya generados
        canary_yellow: {
          DEFAULT: '#f2f230',
          100: '#373703',
          200: '#6d6d07',
          300: '#a4a40a',
          400: '#dbdb0e',
          500: '#f2f230',
          600: '#f4f45a',
          700: '#f7f783',
          800: '#fafaad',
          900: '#fcfcd6'
        },
        green_yellow: {
          DEFAULT: '#c2f261',
          100: '#2b3e05',
          200: '#567d0a',
          300: '#82bb0f',
          400: '#a9ed20',
          500: '#c2f261',
          600: '#cdf57f',
          700: '#daf79f',
          800: '#e6fabf',
          900: '#f3fcdf'
        },
        light_green: {
          DEFAULT: '#91f291',
          100: '#084508',
          200: '#108b10',
          300: '#18d018',
          400: '#4cea4c',
          500: '#91f291',
          600: '#a7f5a7',
          700: '#bdf7bd',
          800: '#d3fad3',
          900: '#e9fce9'
        },
        aquamarine: {
          DEFAULT: '#61f2c2',
          100: '#053e2b',
          200: '#0a7d56',
          300: '#0fbb82',
          400: '#20eda9',
          500: '#61f2c2',
          600: '#7ff5cd',
          700: '#9ff7da',
          800: '#bffae6',
          900: '#dffcf3'
        },
        neon_ice: {
          DEFAULT: '#30f2f2',
          100: '#033737',
          200: '#076d6d',
          300: '#0aa4a4',
          400: '#0edbdb',
          500: '#30f2f2',
          600: '#5af4f4',
          700: '#83f7f7',
          800: '#adfafa',
          900: '#d6fcfc'
        },
        // Mantener colores legacy para compatibilidad
        primary: {
          50: '#f0f9ff',
          100: '#e0f2fe',
          200: '#bae6fd',
          300: '#7dd3fc',
          400: '#38bdf8',
          500: '#0ea5e9',
          600: '#0284c7',
          700: '#0369a1',
          800: '#075985',
          900: '#0c3d66',
        },
        accent: {
          50: '#fef3c7',
          100: '#fde68a',
          200: '#fcd34d',
          300: '#fbbf24',
          400: '#f59e0b',
          500: '#f97316',
          600: '#ea580c',
          700: '#c2410c',
          800: '#92400e',
          900: '#78350f',
        },
        success: {
          50: '#f0fdf4',
          500: '#10b981',
          600: '#059669',
        },
        danger: {
          50: '#fef2f2',
          500: '#ef4444',
          600: '#dc2626',
        },
      },
      fontFamily: {
        sans: ['Inter', 'system-ui', 'sans-serif'],
        'mono': ['JetBrains Mono', 'monospace'],
        'display': ['Clash Display', 'system-ui', 'sans-serif'],
      },
      animation: {
        'glow': 'glow 2s ease-in-out infinite alternate',
        'float': 'float 6s ease-in-out infinite',
        'pulse-slow': 'pulse 4s cubic-bezier(0.4, 0, 0.6, 1) infinite',
        'bounce-slow': 'bounce 3s infinite',
      },
      keyframes: {
        glow: {
          '0%': { boxShadow: '0 0 20px rgba(27, 231, 255, 0.5)' },
          '100%': { boxShadow: '0 0 30px rgba(27, 231, 255, 0.8)' }
        },
        float: {
          '0%, 100%': { transform: 'translateY(0px)' },
          '50%': { transform: 'translateY(-10px)' }
        }
      }
    },
  },
  plugins: [],
}