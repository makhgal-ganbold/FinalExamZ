%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% finalexamz - LaTeX Template & Tool for Exam Preparation
%
% Version 2.0.1
%
% Developed by Makhgal Ganbold (www.galaa.net)
% Copyright (c) 2015-2027 Makhgal Ganbold
% License: LATEX Project Public License (LPPL) (http://www.latex-project.org/lppl.txt)
% Project home page: https://github.com/makhgal-ganbold/FinalExamZ
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\ProvidesClass{finalexamz}[2027/01/01 FinalExamZ -- LaTeX class for Exam Preparation - Version 2.0.1]
\NeedsTeXFormat{LaTeX2e}

%% Base class options

\DeclareOption{draft}{
  \PassOptionsToClass{\CurrentOption}{article}
}

\DeclareOption{10pt}{
  \PassOptionsToClass{\CurrentOption}{article}
}

\DeclareOption{11pt}{
  \PassOptionsToClass{\CurrentOption}{article}
}

\DeclareOption{12pt}{
  \PassOptionsToClass{\CurrentOption}{article}
}

%% Class specific options

\DeclareOption{solution}{
  \def\@printsolution{yes}
}

\DeclareOption{mongolian}{
  \def\@mongolian{yes}
}

\DeclareOption{hidecopyright}{
  \def\@hidecopyright{yes}
}

%% Fallback
\DeclareOption*{
  \ClassWarning{finalexamz}{Unknown option '\CurrentOption'}
}

%% Execute default options
\ExecuteOptions{10pt}

%% Process given options
\ProcessOptions\relax

%% Load base class
\LoadClass[twoside]{article}

%% Required packages
\ifdefined\@mongolian
  \usepackage[utf8]{inputenc}
  \usepackage[mongolian]{babel}
\else
  % \@mongolian does not exists
\fi
\RequirePackage{amsmath,background,enumitem,environ,fancyhdr,graphicx,ifthen,xcolor}
\RequirePackage[a4paper,twoside,top=2.5cm,inner=3cm,outer=2cm,bottom=2.5cm]{geometry}
\RequirePackage[normalem]{ulem}

%% Meta Information

\def\@institution{}
\newcommand{\institution}[1]{\def\@institution{#1}}

\def\@logo{}
\newcommand{\logo}[1]{\def\@logo{#1}}

\def\@examtitle{}
\newcommand{\exam}[1]{\def\@examtitle{#1}}

\def\@examdate{}
\renewcommand{\date}[1]{\def\@examdate{#1}}

\def\@coursetitle{}
\newcommand{\course}[1]{\def\@coursetitle{#1}}

\def\@coursecode{}
\newcommand{\coursecode}[1]{\def\@coursecode{#1}}

\def\@teacher{}
\newcommand{\teacher}[1]{\def\@teacher{#1}}

\def\@totaltime{}
\newcommand{\duration}[1]{\def\@totaltime{#1}}

\def\@materials{}
\newcommand{\permittedmaterials}[1]{\def\@materials{#1}}

\def\@notice{}
\newcommand{\notice}[1]{\def\@notice{#1}}

%% Language definition

\ifdefined\@mongolian
  % Mongolian
  \def\@key{Бодолт, Хариу, Түлхүүр}
  \def\@studentinfo{Оюутны~мэдээлэл}
  \def\@fill{бүрэн гүйцэд бөглөнө үү}
  \def\@studentname{Нэр}
  \def\@studentfirstname{Овог}
  \def\@studentlastname{Нэр}
  \def\@studentid{ID}
  \def\@studentnameonheader{Оюутны овог болон нэр}
  \def\@studentidonheader{Оюутны ID}
  \def\@attention{Анхаарамж}
  \def\@time{Шалгалтын хугацаа}
  \def\@permittedmaterials{Ашиглах материал}
  \def\@goodluck{Амжилт хүсье!}
  \def\@variant{хувилбар}
  \def\@poweredby{}
  \def\@developer{Makhgal Ganbold}
  \def\@problem{Бодлого}
  \def\@solution{Хариу}
  \def\@question{Асуулт}
  \def\@answer{Хариулт}
  \def\@selectivetest{Сонгох тест}
  \def\@selection{Сонголт}
  \def\@rightselection{Зөв сонголт}
  \def\@placementtest{Нөхөх тест}
  \def\@score{оноо}
  \def\@totalscore{нийт оноо}
  \def\@theendofexamination{Шалгалтын материалын төгсгөл}
  \def\@page{хуудас}
  \def\@scratchsheetstamp{НООРОГ~ЦААС}
  \def\@scratchsheetdonotcheck{ШАЛГАХГҮЙ}
\else
  % English
  \def\@key{Solution}
  \def\@studentinfo{Student~Information}
  \def\@fill{fill completely}
  \def\@studentname{Name}
  \def\@studentfirstname{First Name}
  \def\@studentlastname{Last Name}
  \def\@studentid{ID}
  \def\@studentnameonheader{Full Name}
  \def\@studentidonheader{Student ID}
  \def\@attention{Attention}
  \def\@time{Exam Duration}
  \def\@permittedmaterials{Permitted Materials}
  \def\@goodluck{Good luck!}
  \def\@variant{variant}
  \def\@poweredby{}
  \def\@developer{Makhgal Ganbold}
  \def\@problem{Problem}
  \def\@solution{Solution}
  \def\@question{Question}
  \def\@answer{Answer}
  \def\@selectivetest{Selective Test}
  \def\@selection{Selection}
  \def\@rightselection{Key}
  \def\@placementtest{Placement Test}
  \def\@score{point}
  \def\@totalscore{Total point}
  \def\@theendofexamination{The End of Examination}
  \def\@page{page}
  \def\@scratchsheetstamp{SCRATCH~SHEET}
  \def\@scratchsheetdonotcheck{DO~NOT~CHECK}
\fi

%% Required commands

\ifdefined\@hidecopyright
  \SetBgContents{}
\else
  \SetBgContents{\textcolor{black!25}{\tiny FinalExamZ\ --\ \LaTeX\ documentclass \copyright\ 2015\ifthenelse{\equal{\the\year}{2015}}{}{--\the\year}\ \@developer\ \@poweredby}}
  \SetBgPosition{17.5cm,-20cm}
  \SetBgOpacity{1.0}
  \SetBgAngle{90.0}
  \SetBgScale{1.0}
\fi

\newcounter{variant}

\pagestyle{empty}

\ifdefined\@printsolution
  % \@printsolution exists
\else
  \lhead{\@studentnameonheader:
    \ifdefined\StudentName
      \StudentName
    \else
      $\ldots\ldots\ldots\ldots\ldots\ldots\ldots$
    \fi
  } \chead{} \rhead{\@studentidonheader:
    \ifdefined\StudentID
      \StudentID
    \else
      $\ldots\ldots\ldots\ldots\ldots\ldots\ldots$
    \fi
  }
\fi
\lfoot{}
\def\@currentfinalpagelabel{finalpageA-1}
\cfoot{\footnotesize{\@page\ $\dfrac{\thepage}{\pageref{\@currentfinalpagelabel}}$ $\ast$ \@coursetitle\ \ifthenelse{\equal{\@coursecode}{}}{}{(\@coursecode)\ }$\ast$ \@variant\ \arabic{variant}}}
\rfoot{}

\renewcommand{\headrulewidth}{0pt} %Do not print a rule below the header
\renewcommand{\footrulewidth}{0pt}

\newcommand{\blankpage}{
  \clearpage
  \thispagestyle{empty}
  \mbox{}
  \clearpage
}

% Cover Sheet

\newcommand{\makecover}{
\cleardoublepage
\thispagestyle{empty}
\ifthenelse{\equal{\@logo}{}}{
$\,$
\vspace{1.5cm}
}{
\begin{center}
\includegraphics[height=3cm]{\@logo}\\[1cm]
\end{center}
}
\begin{center}
\Large\textbf{\@institution}
\end{center}
\vspace{1.5cm}

\begin{center}
\Large\textit{\@examtitle\ifthenelse{\equal{\@examtitle}{}\OR\equal{\@examdate}{}}{}{\,\,--\,\,}\@examdate}
\end{center}
\vspace{1.5cm}

\begin{center}
\Huge\textbf{\@coursetitle}
\end{center}
\begin{center}
\large\textbf{\@coursecode}
\end{center}
\begin{center}
\Large\textbf{\@teacher}
\end{center}
\vspace{1.5cm}

\begin{center}
  \large
  \ifdefined\@printsolution
    \@key
  \else
    \renewcommand*{\arraystretch}{1.5}%
    \begin{tabular}{rl}
      \@studentinfo & \ifdefined\StudentName\else{\footnotesize(\textit{\@fill})}\fi \\
      \ifdefined\StudentName
        \@studentname & \StudentName \\
      \else
        \@studentfirstname & $\ldots\ldots\ldots\ldots\ldots\ldots\ldots$ \\
        \@studentlastname & $\ldots\ldots\ldots\ldots\ldots\ldots\ldots$ \\  
      \fi
      \@studentid &
        \ifdefined\StudentID%
          \StudentID%
        \else%
          $\ldots\ldots\ldots\ldots\ldots\ldots\ldots$%
        \fi \\
    \end{tabular}
  \fi
\end{center}
\clearpage
\blankpage
\clearpage
} % The End of Cover Sheet

% Scratch Sheet

\ExplSyntaxOn
\NewDocumentCommand{\makescratch}{ O{1} }{% Usage: \makescratch \makescratch[2] \makescratch[0]
  \int_step_inline:nn {#1} {%
    \clearpage%
    \thispagestyle{empty}%
    \vspace*{\fill}%
    \begin{center}%
      \scalebox{8}{\rotatebox[origin=ct]{54.74}{\color{black!7}\@scratchsheetstamp}}%
    \end{center}%
    \vspace*{\fill}%
    \clearpage%
    \thispagestyle{empty}%
    \vspace*{\fill}%
    \begin{center}%
      \scalebox{8}{\rotatebox[origin=ct]{54.74}{\color{black!7}\@scratchsheetdonotcheck}}%
    \end{center}%
    \vspace*{\fill}%
    \clearpage%
  }%
}
\ExplSyntaxOff % The End of Scratch Sheet

% Attention

\newcommand{\attention}{
  \ifdefined\@printsolution
    %
  \else%
   \paragraph{\@attention} \hfill {\small \@goodluck}
   \begin{itemize}
    \setlength{\itemsep}{0mm}
    \item \@time: \@totaltime
    \ifthenelse{\equal{\@materials}{}}{}{\item \@permittedmaterials: \@materials}
    \ifthenelse{\equal{\@notice}{}}{}{\item \@notice}
   \end{itemize}
   \vspace{-0.5em} \textcolor{black!50}{\hrulefill}%
  \fi%
}

% Variant

\newcounter{number}
\newcounter{totalpoint}
\newcounter{variantinstance}
\newif\if@skipvariant

\NewEnviron{variant}{%
  \@skipvariantfalse%
  \ifdefined\@printsolution%
    \ifdefined\Variant%
      \edef\@curvariant{\Variant}%
      \ifx\@curvariant\@empty\else%
        \@ifundefined{fz@seen@\@curvariant}{%
          \expandafter\xdef\csname fz@seen@\@curvariant\endcsname{1}%
        }{%
          \@skipvarianttrue%
        }%
      \fi%
    \fi%
  \fi%
  \if@skipvariant%
    % previously processed
  \else%
    \stepcounter{variantinstance}%
    \cleardoublepage%
    \pagestyle{fancy}%
    \setcounter{page}{1}%
    \ifdefined\Variant%
      \setcounter{variant}{\Variant}%
    \else%
      \addtocounter{variant}{1}%
    \fi%
    \xdef\@currentfinalpagelabel{finalpage\arabic{variant}-\thevariantinstance}%
    \setcounter{number}{1}%
    \setcounter{totalpoint}{0}%
    \BODY%
    \paragraph{} \hfill \@totalscore\ \arabic{totalpoint}%
    \begin{center}%
      $\ast\ast\ast$ \textit{\@theendofexamination}\ $\ast\ast\ast$%
      \label{\@currentfinalpagelabel}%
    \end{center}%
    \ifodd\value{page}%
      \blankpage%
    \else%
      \clearpage%
    \fi%
    \pagestyle{empty}%
  \fi%
}

% Non-breakable vertical space

\newdimen\totalh
\newdimen\steph
\newdimen\remh
\newcommand{\nbvspace}[1]{%
  \par\nobreak
  \setlength{\totalh}{#1}%
  \setlength{\steph}{0.5cm}%
  \setlength{\remh}{\totalh}%
  \loop
    \ifdim\remh > 0pt
      \ifdim\remh < \steph
        \noindent\rule{0pt}{\remh}\par
        \setlength{\remh}{0pt}%
      \else
        \noindent\rule{0pt}{\steph}\par
        \addtolength{\remh}{-\steph}%
      \fi
  \repeat
}

% Problem

\newcommand{\problem}[1]{%
  \paragraph{\textnumero\arabic{number}.} \hspace{-1em} {\small\textit{\@problem}}% 
  \addtocounter{number}{1} \hfill {\small\textit{#1 \@score}}%
  \addtocounter{totalpoint}{#1}%
  \medskip\par\noindent\ignorespaces%
}

% Question

\newcommand{\question}[1]{%
  \paragraph{\textnumero\arabic{number}.} \hspace{-1em} {\small\textit{\@question}}%
  \addtocounter{number}{1} \hfill {\small\textit{#1 \@score}}%
  \addtocounter{totalpoint}{#1}%
  \medskip\par\noindent\ignorespaces%
}

% Solution for Problem and Question

\NewEnviron{solution}{%
  \ifdefined\@printsolution%
    \par\addvspace{\medskipamount}%
    \noindent\textit{\@solution}:\par\nobreak
    \medskip\noindent\ignorespaces
    \BODY
    \par\addvspace{\medskipamount}%
  \else%
    % skip
  \fi%
}

% Answer box for Problem and Question

\newcommand{\answer}[1][1]{%
  \ifdefined\@printsolution%
    %
  \else%
    \vspace{2mm} \par\noindent \textit{\@answer}:% 
    \nbvspace{#1cm}%
  \fi%
}

% Selective Test

\newcommand{\stest}[1]{%
  \paragraph{\textnumero\arabic{number}.} \hspace{-1em} {\small\textit{\@selectivetest}}% 
  \addtocounter{number}{1} \hfill {\small\textit{#1 \@score}}%
  \addtocounter{totalpoint}{#1}%
  \medskip\par\noindent\ignorespaces%
}

\newcounter{choice}
\newboolean{choices@vertical}

\newenvironment{choices}[1][]{%
  \setcounter{choice}{1}%
  \setboolean{choices@vertical}{false}%
  \ifthenelse{\equal{#1}{vertical}}{%
    \setboolean{choices@vertical}{true}%
  }{}%
  \ifthenelse{\boolean{choices@vertical}}{%
    \begin{enumerate}%
  }{%
    \begin{center}%
  }%
}{%
  \ifthenelse{\boolean{choices@vertical}}{%
    \end{enumerate}%
  }{%
    \end{center}%
  }%
}

\newcommand{\choice}[1][incorrect]{%
  \ifthenelse{\boolean{choices@vertical}}{%
    \ifthenelse{\equal{#1}{incorrect}}{%
      \item[\Alph{choice}.]%
    }{%
      \ifdefined\@printsolution%
        \item[\textcircled{\Alph{choice}}.]%
      \else%
        \item[\Alph{choice}.]%
      \fi%
    }%
  }{%
    \ifthenelse{\equal{\value{choice}}{1}}{}{\quad}%
    \ifthenelse{\equal{#1}{incorrect}}{%
      \Alph{choice}.\nolinebreak\ \nolinebreak%
    }{%
      \ifdefined\@printsolution%
        \textcircled{\Alph{choice}}.\nolinebreak\ \nolinebreak%
      \else%
        \Alph{choice}.\nolinebreak\ \nolinebreak%
      \fi%
    }%
  }%
  \addtocounter{choice}{1}%
}

% Placement Test

\newcommand{\ptest}[1]{%
  \paragraph{\textnumero\arabic{number}.} \hspace{-1em} {\small\textit{\@placementtest}}% 
  \addtocounter{number}{1} \hfill {\small\textit{#1 \@score}}%
  \addtocounter{totalpoint}{#1}%
  \medskip\par\noindent\ignorespaces%
}

\newcommand{\ehide}[1]{%
  \ifdefined\@printsolution%
    \underline{#1}%
  \else%
    \underline{\phantom{#1}}%
  \fi%
}

\newcommand{\thide}[1]{%
  \ifdefined\@printsolution%
    \emph{#1}%
  \else%
    \uline{#1}%
  \fi%
}

\def\UL@putbox{\ifx\UL@start\@empty \else % not inner
  \vrule\@width\z@ \LA@penalty\@M
  {\UL@skip\wd\UL@box \UL@leaders \kern-\UL@skip}%
    \phantom{\box\UL@box}%
  \fi}

%% The End of Class