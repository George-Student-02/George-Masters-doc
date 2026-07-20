# latexmk configuration for this thesis.
# Ensures the full build cycle (pdflatex -> bibtex -> pdflatex x2) runs every
# time, plus the nomenclature step, so citations/refs never go stale.

# Use pdflatex and stop on first error noisily (but keep going for warnings).
$pdf_mode = 1;
$pdflatex = 'pdflatex -interaction=nonstopmode -synctex=1 %O %S';

# Use BibTeX (this template uses \bibliography + natbib, not biber).
$bibtex_use = 2;   # always run bibtex when a .bib is present

# --- Nomenclature support (makeindex on the .nlo file) ---
# Tell latexmk how to turn thesis.nlo into thesis.nls, and that .nls is a
# product .nlo depends on, so it gets built/rebuilt automatically.
add_cus_dep('nlo', 'nls', 0, 'makenomenclature');
sub makenomenclature {
    system("makeindex -s nomencl.ist -t \"$_[0].nlg\" -o \"$_[0].nls\" \"$_[0].nlo\"");
}

# Clean up the nomenclature aux files with `latexmk -c`.
push @generated_exts, 'nlo', 'nls', 'nlg';
