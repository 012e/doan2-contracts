TYPESPEC_OUTPUT_DIR := 'dist/'

# npm install -g @typespec/compiler
generate:
    @echo "Converting typespec to openapi 3"
    npm run generate
