# FinalExamZ

**FinalExamZ** is a comprehensive $\LaTeX$ document class and toolkit designed for educators, lecturers, and institutions to efficiently create, format, and manage exams, quizzes, and tests.

---

## Key Features

* **Diverse Question Types:** Built-in environments and formatting for open-ended problems, short questions, multiple-choice (selective) tests, and fill-in-the-blank (placement) tests.
* **Automatic Point Calculation:** Automatically sums up the points assigned to each question and displays the total score at the end of exam pages.
* **Exam Variants:** Supports multiple versions/variants (e.g., Variant A, B, C) of the same exam.
* **Personalized Exam Sheets:** Supports automatic generation of exam materials pre-filled with each examinee's name.
* **Print Solution Mode:** Toggle between the student exam sheet and the instructor's answer key / solution manual with a single class option.
* **Cover Sheet:** Ready-to-use title page layout with fields for institution name, course title, date, duration, examinee's name and ID.
* **Scratch Sheets:** Automatically append blank scratch sheets at the end of the exam booklet for examinee calculations.
* **Multilingual Support:** Seamless compatibility with Cyrillic (Mongolian) and Latin scripts via XeLaTeX/LuaLaTeX or standard `babel` setups.

## Installation

Project-Local Installation (Recommended)

1. Download the latest release.
2. Extract `finalexamz.cls` into the same directory as your main `.tex` exam file.

## Quick Start

Here is a minimal working example demonstrating how to structure an exam using the class:

```latex
\documentclass[
	11pt,
	%solution,    % Add 'solution' option to print answers
	%mongolian,   % Add 'mongolian' option for Mongolian language support
]{finalexamz}

% Exam Metadata
\exam{Final Exam}
\course{Probability and Statistics}
\coursecode{STAT 201}
\date{December 14, 2026}
\duration{90 minutes}

\begin{document}

% Generate Cover Sheet
\makecover

% Variant 1
\begin{variant}

  \attention

  % Question 1
  \stest{5}
  Which of the following measures is most sensitive to outliers?
  \begin{choices}
    \choice Median
    \choice[correct] Mean
    \choice Mode
    \choice Interquartile Range
  \end{choices}

  % Question 2
  \question{15}
  Let $X \sim N(\mu, \sigma^2)$. Prove that $E[X] = \mu$.
  \answer[3]
  \begin{solution}
    Using the definition of expectation for a continuous random variable:
    $$E[X] = \int_{-\infty}^{\infty} x \frac{1}{\sqrt{2\pi}\sigma} e^{-\frac{(x-\mu)^2}{2\sigma^2}} \, dx = \mu$$
  \end{solution}

\end{variant}

% Append 2 Scratch Sheets
\makescratch[2]

\end{document}
```

## Compilation Note

You must compile your exam document at least twice to correctly count the number of exam pages per variant.

## Author

**Makhgal Ganbold**

* Website: [galaa.net](https://galaa.net/)
* GitHub: [@makhgal-ganbold](https://github.com/makhgal-ganbold)

## Contributing

Contributions, bug reports, and feature requests are welcome! Feel free to check the [issues page](https://github.com/makhgal-ganbold/FinalExamZ/issues) or submit a Pull Request.

## License

This project is licensed under the **$\LaTeX$ Project Public License (LPPL)** - see the [LPPL official text](http://www.latex-project.org/lppl.txt) for details.
