# List available recipes
default:
    @just --list

# Install Ruby gem dependencies
install:
    bundle install

# Build the Jekyll site
build: install
    bundle exec jekyll build

# Clean generated Jekyll site and cache files
clean:
    bundle exec jekyll clean

# Clean and serve the Jekyll site locally with live reload
run: install clean
    bundle exec jekyll serve --livereload --livereload_port 8888 --draft --host 0.0.0.0
