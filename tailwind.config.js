/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        primary: '#f85606', // Daraz-like primary orange color
        'primary-dark': '#d44804',
        background: '#f5f5f5',
      }
    },
  },
  plugins: [],
}
