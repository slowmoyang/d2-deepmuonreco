set shell := ["bash", "-c"]

# help
default: setup png svg pdf

alias h := help
help:
    just -l -f {{justfile()}}

prefix := justfile_directory()
input_dir := (prefix) / "input"
output_dir := (prefix) / "output"

setup:
    mkdir -vp {{output_dir}}

png:
    fd . {{input_dir}} -t f -e .d2 -x d2 {} {{output_dir}}/{/.}.png

svg:
    fd . {{input_dir}} -t f -e .d2 -x d2 {} {{output_dir}}/{/.}.svg

pdf:
    fd . {{output_dir}} -t f -e .svg -x rsvg-convert {} -f pdf -o {{output_dir}}/{/.}.pdf

alias c := clean
clean:
    rm -rf {{output_dir}}/*
