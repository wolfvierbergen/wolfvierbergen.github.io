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
\titlespacing*{\section}{0pt}{1.6ex}{1.1ex}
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
  \vspace{0.9ex}}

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
