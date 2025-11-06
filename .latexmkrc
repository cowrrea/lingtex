# FILENAME: .latexmkrc
# GABRIEL CORREA (gbcorrea@umass.edu)
# October 2025

# custom settings to compile files with latexmk
# include this file in the same folder as your latex main file
# to run: use latexmk (in the terminal: latexmk filename.tex)

# $silent = 1; # silent mode (DISABLED)
$pdf_mode = 5; # using xelatex as default engine
$postscript_mode = $dvi_mode = 0; # no dvi output

# add search path for subfolder with custom dependencies
# create a folder named "customfiles" in the same directory 
# as the main file and include any custom files in it
ensure_path( 'TEXINPUTS', './customfiles//' );

$aux_dir = 'build'; # save aux files to dir 'build'
set_tex_cmds( '-synctex=1 %O %S'); # create synctex file

# =============================
# =============================
# settings below for the glossaries package (makeglossaries):
add_cus_dep( 'acn', 'acr', 0, 'makeglossaries' );
add_cus_dep( 'glo', 'gls', 0, 'makeglossaries' );
$clean_ext .= " acr acn alg glo gls glg";

sub makeglossaries {
    my ($base_name, $path) = fileparse( $_[0] );
    my @args = ( "-q", "-d", $path, $base_name );
    if ($silent) { unshift @args, "-q"; }
    return system "makeglossaries", "-d", $path, $base_name; 
}
