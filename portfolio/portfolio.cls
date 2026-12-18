% portfolio.cls -- shared look for the resume page and the portfolio pages.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{portfolio}[2026/12/17 Wolf Vierbergen resume + portfolio]
\LoadClass[10pt,a4paper]{article}

% ---------- Fonts & encoding (pdfLaTeX, ATS-friendly text) ----------
\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage{charter}               % body: Bitstream Charter
\RequirePackage[scaled=0.92]{helvet}   % headings: Helvetica
\RequirePackage{textcomp}
\RequirePackage[english]{babel}
\input{glyphtounicode}
\pdfgentounicode=1                     % copy/paste + ATS text extraction

% ---------- Page ----------
\RequirePackage[a4paper,top=1.3cm,bottom=1.2cm,left=1.6cm,right=1.6cm]{geometry}
\RequirePackage{xcolor}
\RequirePackage{graphicx}
\RequirePackage{enumitem}
\RequirePackage{titlesec}
\RequirePackage{tabularx}
\RequirePackage[hidelinks]{hyperref}
\pagestyle{empty}
\setlength{\parindent}{0pt}
\setlength{\parskip}{0pt}
\raggedbottom

% ---------- Colours (change here, used everywhere) ----------
\definecolor{accent}{HTML}{1F4E79}
\definecolor{muted}{HTML}{555555}

% ---------- Section heading ----------
\titleformat{\section}{\sffamily\bfseries\large\color{accent}}{}{0pt}{\MakeUppercase}[\vspace{-0.6ex}\color{accent}\titlerule]
\titlespacing*{\section}{0pt}{1.3ex}{0.9ex}
\newcommand{\cvsection}[1]{\section*{#1}}

% ---------- Bullets ----------
\newenvironment{cvitems}{%
  \begin{itemize}[leftmargin=1.2em,label={\color{accent}\textbullet},
                  topsep=0.3ex,itemsep=0.1ex,parsep=0pt,partopsep=0pt]}%
  {\end{itemize}}

% ---------- Entries ----------
% \cventry{title}{subtitle}{location}{dates}{bullets}
\newcommand{\cventry}[5]{%
  \begin{tabularx}{\linewidth}{@{}X r@{}}
    {\bfseries #1}\ifx\relax#2\relax\else\ \textendash\ #2\fi
    \ifx\relax#3\relax\else{\color{muted}, \textit{#3}}\fi
    & {\color{muted}\small #4}
  \end{tabularx}\par
  #5%
  \vspace{0.75ex}}

% \cvedu{degree}{institution}{location}{dates}
\newcommand{\cvedu}[4]{%
  \begin{tabularx}{\linewidth}{@{}X r@{}}
    {\bfseries #2}{\color{muted}, #3} \textendash\ \textit{#1} & {\color{muted}\small #4}
  \end{tabularx}\par\vspace{0.4ex}}

% \cvskill{label}{text}
\newcommand{\cvskill}[2]{%
  \begin{tabularx}{\linewidth}{@{}p{2.3cm}X@{}}
    {\bfseries #1} & #2
  \end{tabularx}\par\vspace{0.2ex}}

% ---------- Header ----------
\newif\ifshowphoto \showphototrue
\newcommand{\cvcontactsep}{\enspace{\color{accent}\textbullet}\enspace}
\newcommand{\cvheader}{%
  \begin{minipage}[c]{\dimexpr\linewidth-2.6cm\relax}
    {\sffamily\bfseries\fontsize{26}{30}\selectfont\color{accent}\cvname}\par\vspace{0.6ex}
    {\sffamily\large\color{muted}\cvtitle}\par\vspace{1.4ex}
    \cvlocation\cvcontactsep
    \href{tel:\cvphoneraw}{\cvphone}\cvcontactsep
    \href{mailto:\cvemailraw}{\cvemail}\cvcontactsep
    Born \cvbirthdate\par\vspace{0.3ex}
    \href{\cvlinkedinurl}{\cvlinkedin}\cvcontactsep
    \href{\cvgithuburl}{\cvgithub}\cvcontactsep
    \href{\cvwebsiteurl}{\cvwebsite}
  \end{minipage}%
  \hfill
  \ifshowphoto
    \begin{minipage}[c]{2.4cm}\raggedleft
      \includegraphics[width=2.4cm]{\cvphoto}
    \end{minipage}%
  \fi
  \par\vspace{0.5ex}}

% ---------- Section order (resume and portfolio) ----------
\newif\ifprojectsfirst \projectsfirstfalse

% =================== Portfolio pages ===================
\definecolor{factbg}{HTML}{EEF3F8}
\newcommand{\pfisempty}[3]{\if\relax\detokenize{#1}\relax #2\else #3\fi}

% \pfheader{kicker}{title}{subtitle}{dates}{link}
\newcommand{\pfheader}[5]{%
  {\sffamily\small\bfseries\color{accent}\MakeUppercase{#1}}\par\vspace{0.8ex}
  {\sffamily\bfseries\fontsize{24}{28}\selectfont\color{accent}#2}\par\vspace{1ex}
  {\color{muted}#3\pfisempty{#4}{}{\cvcontactsep#4}%
   \pfisempty{#5}{}{\cvcontactsep\href{#5}{More online}}}\par
  \vspace{0.8ex}{\color{accent}\rule{\linewidth}{0.6pt}}\par\vspace{2.5ex}}

% \pfimage{file}{width}{height}{caption}
\newcommand{\pfimage}[4]{%
  \begin{minipage}[t]{#2}\vspace{0pt}%
    \includegraphics[width=#2,height=#3]{#1}%
    \pfisempty{#4}{}{\par\vspace{0.5ex}{\footnotesize\itshape\color{muted}#4\par}}%
  \end{minipage}}

% \pfrow{images}: one centred row of pictures
\newcommand{\pfrow}[1]{\noindent\makebox[\linewidth][c]{#1}\par\vspace{2.5ex}}

% facts box
\newcommand{\pffact}[2]{{\sffamily\footnotesize\bfseries\color{accent}\MakeUppercase{#1}}\par
  {\small #2}\par\vspace{1.2ex}}
\newcommand{\pffacts}[1]{%
  \colorbox{factbg}{\begin{minipage}{\dimexpr\linewidth-2\fboxsep\relax}
    \vspace{1ex}#1\vspace{-1.2ex}\end{minipage}}}

\newcommand{\pftext}[1]{{\setlength{\parskip}{1ex}#1\par}}

% \pfbody{text}{facts}: text left, facts box right
\newcommand{\pfbody}[2]{%
  \pfisempty{#2}{\pftext{#1}}{%
    \begin{minipage}[t]{\dimexpr\linewidth-6.2cm\relax}\vspace{0pt}\pftext{#1}\end{minipage}%
    \hfill
    \begin{minipage}[t]{5.6cm}\vspace{0pt}\pffacts{#2}\end{minipage}}%
  \par\vspace{3ex}}

% \pfside{image}{image width}{text}{facts}: portrait picture left, text + facts right
\newcommand{\pfside}[4]{%
  \begin{minipage}[t]{#2}\vspace{0pt}#1\end{minipage}%
  \hfill
  \begin{minipage}[t]{\dimexpr\linewidth-#2-0.7cm\relax}\vspace{0pt}
    \pftext{#3}\pfisempty{#4}{}{\vspace{1.5ex}\pffacts{#4}}
  \end{minipage}\par\vspace{3ex}}

% \pfgallery{rows}: shrinks the gallery to the space left on the page,
% so each entry stays on one page.
\newsavebox{\pfbox}
\newlength{\pfroom}
\newcommand{\pfgallery}[1]{%
  \par
  \sbox{\pfbox}{\begin{minipage}{\linewidth}#1\end{minipage}}%
  \setlength{\pfroom}{\dimexpr\pagegoal-\pagetotal-1.2\baselineskip\relax}%
  \ifdim\dimexpr\ht\pfbox+\dp\pfbox\relax>\pfroom
    {\centering\resizebox*{!}{\pfroom}{\usebox{\pfbox}}\par}%
  \else
    \usebox{\pfbox}\par
  \fi}

% \pfcontinued{title}: small header on an entry's second page
\newcommand{\pfcontinued}[1]{%
  {\sffamily\small\bfseries\color{accent}#1\ \textendash\ continued}\par
  \vspace{0.6ex}{\color{accent}\rule{\linewidth}{0.6pt}}\par\vspace{2.5ex}}
