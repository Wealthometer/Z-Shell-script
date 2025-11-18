#!/usr/bin/env zsh
# Zsh Practice Script
# Run: zsh zsh_practice.zsh

print "--- ZSH BASICS ---"
print "Current directory: $(pwd)"
print

# Listing files
print "Listing files:"
ls -la
print

# --- VARIABLES ---
print "--- VARIABLES ---"
name="Wealth"
print "Your name is: $name"
print

# --- ARRAYS (Zsh has strong array support) ---
print "--- ARRAYS ---"
colors=(red blue green yellow)
print "Colors: $colors"
print "Third color: $colors[3]"
print

# --- LOOPS ---
print "--- LOOPS ---"
for c in $colors; do
    print "Color: $c"
done
print

# --- FUNCTIONS ---
print "--- FUNCTIONS ---"
greet() {
    print "Yo $1, welcome to Zsh!"
}
greet "Wealth"
print

# --- CONDITIONALS ---
age=20
print "--- CONDITIONALS ---"
if [[ $age -ge 18 ]]; then
    print "You're legally allowed to run elite shell scripts."
else
    print "You're a minor. Step away from the command line, soldier."
fi
print

# --- COMMAND SUBSTITUTION ---
print "--- COMMAND SUBSTITUTION ---"
today=$(date +%A)
print "Today is: $today"
print

# --- PATTERN MATCHING (Zsh is cracked at this) ---
print "--- PATTERN MATCHING ---"
filelist=( *.zsh )
print "Zsh files in folder: $filelist"
print

# --- USER INPUT ---
print "--- USER INPUT ---"
read "lang?Enter your favorite programming language: "
print "You picked: $lang"
print

# --- ZSH SPECIFIC FEATURE: GLOB QUALIFIERS ---
print "--- GLOB QUALIFIERS ---"
print "Showing only files larger than 1KB (if any):"
for f in *(.Lk+1); do
    print "Big file: $f"
done
print

# --- END ---
print "All done! Zsh script executed like a champ."