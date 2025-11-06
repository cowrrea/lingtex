%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   lingtex class for linguistics papers
%   Gabriel Correa (gbcorrea@umass.edu) 
%   v0.2 -- October 30, 2025
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{lingtex}[2025-11-06 LingTex class for linguist(ic)s]

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   REQUIRED INITIAL PACKAGES
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\RequirePackage[]{silence} % disables warnings with package 'silence'
\WarningFilter{todonotes}{The length} % disables marginparwidth warning from todonotes
\WarningFilter{glossaries}{No} % disables no glossaries warning from glossaries (=leipzig)

\RequirePackage{etoolbox} 
\RequirePackage{xspace} % adds automatic spacing after macros
\RequirePackage{blindtext} % for testing purposes // provides \blindtext

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   Default values / Conditionals & ...
%   ... Class option handling
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% CLASS OPTIONS:
% article, handout, book (default=article)
% page=letterpaper
% margin=1in
% fontsize=12pt
% doublespacing (default=OFF)
% draftmode (default=OFF)
\RequirePackage{kvoptions} % provides key-value option handling

% DOCUMENT TYPE switches (bools)
\DeclareBoolOption[true]{article} % default: article=true
\DeclareBoolOption[false]{handout} % handout=false
\DeclareComplementaryOption{book}{article} % book=false (parent: article)

\DeclareStringOption[12pt]{fontsize} % fontsize=12pt (default)
\DeclareStringOption[letterpaper]{page} % page=letterpaper (default)
\DeclareStringOption[1in]{margin} % margin=1in (default)

\DeclareBoolOption[false]{doublespacing} % default: singlespacing (doublespacing=false)
\DeclareBoolOption[false]{draft} % default: draft=false
\DeclareComplementaryOption{final}{draft} % final=true (parent: draft)

\ProcessKeyvalOptions*

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   CLASS -- using KOMA-Script (scrbook, scrartcl)
%   PAGE FORMATTING -- using geometry
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   SPACING AND INDENTATION -- using setspace package and parskip (KOMA options)
%   Default = \singlespacing + skip=0pt, indent (default), parfill (default)
%   Else = \doublespacing + skip (default), parfill (default) [no indent]
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% (1) PASS OPTIONS TO CLASSES/PACKAGES BEFORE LOADING
% (a.) bool: pass doublespacing/singlespacing options:
\iflingtex@doublespacing % if doublespacing --> no indent
    \KOMAoptions{parskip=full}
    \PassOptionsToPackage{doublespacing}{setspace}
\else % if singlespacing --> indent
    \PassOptionsToPackage{singlespacing}{setspace}
\fi 

% (b.) bool: pass draft/final option to document classes:
\iflingtex@draft\KOMAoptions{draft=true}\fi

% (2) LOAD DOCUMENT CLASSES
% (a.) bool: load article/book classes
\iflingtex@article
    \LoadClass[%
        fontsize=\lingtex@fontsize
    ]{scrartcl} % provides the scrartcl class (from KOMA-Script)
\else\LoadClass[%
        fontsize=\lingtex@fontsize,
        oneside
    ]{scrbook} % provides the scrbook class (from KOMA-Script)
\fi

% (b.) bool: pass custom options for handout type
\iflingtex@handout
    \KOMAoptions{twocolumn=true} % twocolumn
    \PassOptionsToPackage{landscape}{geometry} % landscape
    % custom header
    \RequirePackage[headsepline]{scrlayer-scrpage}
    \lohead{\@author}
    \rohead{\@date}
    \pagestyle{scrheadings}
\fi

% (3) PAGE FORMATTING Settings (for all document types)
\RequirePackage[
    \lingtex@page, 
    margin=\lingtex@margin
]{geometry} % provides the geometry package with default settings

% adds more space before footnotes (DISABLED):
% \addtolength{\skip\footins}{1pc plus 5pt} 

% % DRAFT HEADER Settings:
% \iflingtex@draft % draftmode --> set marking on all headers
%     \RequirePackage{scrtime}
%     \setkomafont{pageheadfoot}{\color{UCmaroon}\large\bfseries\scshape}
%     \setkomafont{titlehead}{%
%         \usekomafont{pageheadfoot}}
%     \titlehead{draft -- \today{} -- \thistime}
%     \lohead*{draft -- \today{} -- \thistime}
% \fi

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   FONTS -- using XeLaTeX
%   Libertinus, Libertinus-Math (serif)
%   !!! important -- must be loaded after the class 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\RequirePackage{ifxetex} % provides \ifxetex conditional
\ifxetex\else\ClassError{lingtex}{Please use XeLaTeX!}{}\fi

\RequirePackage{amssymb} % typesetting of mathematical formulas and symbols
\RequirePackage{amsmath} % both must be loaded before other font packages
\RequirePackage{stmaryrd} % includes \llbracket and \rrbracket (semantic denotations)
% \RequirePackage{mathtools} % TODO: test this for \DeclarePairedDelimiter\denote\llbracket\rrbracket

\RequirePackage{fontspec} % provides \setmainfont
\RequirePackage{unicode-math} % provides \setmathfont
\setmathfont{LibertinusMath-Regular.otf}
\setmainfont[ % copied from: langscibook.cls
    Ligatures={TeX,Common},
    PunctuationSpace=0,
    Numbers={Proportional},
    BoldFont=LibertinusSerif-Semibold.otf,
    ItalicFont=LibertinusSerif-Italic.otf,
    BoldItalicFont=LibertinusSerif-SemiboldItalic.otf,
    BoldSlantedFont=LibertinusSerif-Semibold.otf,
    SlantedFont=LibertinusSerif-Regular.otf,
    SlantedFeatures={FakeSlant=0.25},
    BoldSlantedFeatures={FakeSlant=0.25},
    SmallCapsFeatures={FakeSlant=0},
]{LibertinusSerif-Regular.otf}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   TITLE PAGE AND SECTIONING
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% sets default formatting options for document title/headings
\addtokomafont{title}{\let\huge\LARGE}
\addtokomafont{author}{\let\huge\Large}

\setkomafont{disposition}{\normalcolor\bfseries} % uses serif + bf fonts at all section levels
\iflingtex@article\else % specific formatting for document type 'book'
    \KOMAoptions{%
        chapterprefix=true, % adds the word 'Chapter' before chapter numbers
        captions=tableheading, % typesets tables with captions above
    }
\fi

% the command below changes the  to serif + it for the optional \item label in the description environment (-> I don't think this is needed, so it's commented out for now)
% \setkomafont{descriptionlabel}{\normalfont\itshape} 

% provides continuous examples across chapters (if document type is 'book')
\iflingtex@article\else\counterwithout{equation}{chapter}\fi

\endinput