/** @type {import('tailwindcss').Config} */
module.exports = {
  // Only our own templates; a bare ./**/ glob would also scan .venv and node_modules.
  content: [
    './templates/**/*.html',
    './{games,players,scoring,stats}/templates/**/*.html',
  ],
  theme: {
    extend: {
      fontFamily: {
        sans: ['"Work Sans"', 'ui-sans-serif', 'system-ui', 'sans-serif'],
        display: ['Outfit', 'ui-sans-serif', 'system-ui', 'sans-serif'],
      },
    },
  },
  plugins: [],
}
