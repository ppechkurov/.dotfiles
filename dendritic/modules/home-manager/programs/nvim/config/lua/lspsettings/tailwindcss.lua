return {
  filetypes = { 'templ', 'html', 'css' },
  settings = {
    tailwindCSS = {
      experimental = {
        classRegex = {
          -- Match strings following Class: or Classes:, e.g.: Class: "text-right"
          'Class(?:es)?:\\s*"([^"]*)"',
          -- Also match the case of passing strings directly in function calls (optional)
          'Class(?:es)?\\(\\s*"([^"]*)"',
        },
      },
      includeLanguages = {
        templ = 'html',
      },
    },
  },
}
