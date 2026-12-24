$pdf_mode = 5;          # XeLaTeX
$out_dir = 'build';
$aux_dir = 'build';
$bibtex_use = 2;
$xelatex = 'xelatex -interaction=nonstopmode -halt-on-error -file-line-error -synctex=1 %O %S';
# \include writes .aux files into matching sub-folders of build/.
for my $d ('build', 'build/chapters', 'build/appendices') { mkdir $d unless -d $d; }
