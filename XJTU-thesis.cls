%
%  Copyright 2016-2021 Obster-Y
%  Copyright 2025-2026 BangBangLab (2025 XJTU Master/Doctor Standard Upgrade)
%
%  This work may be distributed and/or modified under the
%  conditions of the LaTeX Project Public License, either version 1.3
%  of this license or (at your option) any later version.
%  The latest version of this license is in
%    http://www.latex-project.org/lppl.txt
%  and version 1.3 or later is part of all distributions of LaTeX
%  version 2005/12/01 or later.
%
%  This work has the LPPL maintenance status `maintained'.
%
%  Original Author: Obster-Y
%  2025 Standard Maintainer: BangBangLab
%
%  This work consists of the file XJTU-thesis.cls.
%

%%%%%%%%%%%% cls 结构 %%%%%%%%%%%%%%
%% BASIC            %% 基本设置   %%
%% UTILITIES        %% 必需组件   %%
%% MATH & SYMBOLS   %% 数学符号   %%
%% PAGES & GEOMETRY %% 页面和编号 %%
%% FONTS            %% 字体       %%
%% VARIABLES        %% 变量       %%
%% ENVIRONMENTS     %% 基本环境   %%
%% COMPONENTS       %% 文章结构   %%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%                         BASIC                             %%%%%%%%%%
%%%%%%%%%%                        基本设置                           %%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


%%% document class information %%%
%%% 文档类信息 %%%
\NeedsTeXFormat{LaTeX2e}
\RequirePackage{expl3}
\ProvidesClass{XJTU-thesis}[2026/12/13 2.2.0 Xi'an Jiaotong University Thesis Template (2025 Standard)]
\def\xjtuthesis{XJTU-thesis}
\def\meta@version{2.2.0}
\def\metaversion{\meta@version}


%%% cls options %%%
%%% 文档类参数 %%%
\newif\iftyp@report           \typ@reportfalse
\newif\iftyp@slide            \typ@slidefalse
\newif\iftyp@bachelor         \typ@bachelorfalse
\newif\iftyp@master           \typ@masterfalse
\newif\iftyp@doctor           \typ@doctorfalse
\newcommand{\xjtudegreechoice}[2]{\iftyp@doctor#1\else#2\fi}
\newif\ifthesis@blind         \thesis@blindfalse
\newif\ifthesis@english       \thesis@englishfalse
\newif\ifthesis@plgck         \thesis@plgckfalse
\newif\ifthesis@fancyemptypage \thesis@fancyemptypagefalse
\newif\ifthesis@chairnote     \thesis@chairnotefalse
\newif\ifthesis@profdegree    \thesis@profdegreefalse
\newif\ifthesis@demo          \thesis@demofalse

\DeclareOption{report}         {\typ@reporttrue}
\DeclareOption{bachelor}       {\typ@bachelortrue}
\DeclareOption{master}         {\typ@mastertrue}
\DeclareOption{doctor}         {\typ@doctortrue}
\DeclareOption{blind}          {\thesis@blindtrue}
\DeclareOption{english}        {\thesis@englishtrue}
\DeclareOption{plgck}          {\thesis@plgcktrue}
\DeclareOption{fancyemptypage} {\thesis@fancyemptypagetrue}
\DeclareOption{chairnote}      {\thesis@chairnotetrue}
\DeclareOption{example}        {\thesis@demotrue}
% 兼容旧名 demo，但避免该全局选项透传给 graphicx 导致插图被替换为黑块
\DeclareOption{demo}           {\thesis@demotrue}

\DeclareOption*{%
  \PassOptionsToClass{\CurrentOption}{book}
}
\ProcessOptions\relax

% 防止用户误写 demo 类选项时被 LaTeX2e 全局透传给 graphicx（graphicx 的 demo 选项会把所有插图画成黑块）
\ExplSyntaxOn
\clist_if_exist:NT \@classoptionslist
  { \clist_remove_all:Nn \@classoptionslist { demo } }
\clist_if_exist:NT \@raw@classoptionslist
  { \clist_remove_all:Nn \@raw@classoptionslist { demo } }
\ExplSyntaxOff

\LoadClass[12pt,twoside,openany]{book}
\iftyp@slide\relax\else
  \iftyp@report\relax\else
    \iftyp@bachelor\relax\else
      \iftyp@master\relax\else
        \iftyp@doctor\relax\else
          \ClassError{XJTU-thesis}%
            {You have to assign one of these options for this document: report, slide, bachelor, master or doctor.}{}
        \fi
      \fi
    \fi
  \fi
\fi


%%% compiler options %%%
%%% 编译器设置 %%%
\RequirePackage{ifxetex}
\RequireXeTeX


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%                        UTILITIES                          %%%%%%%%%%
%%%%%%%%%%                        必需组件                           %%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


%%% color %%%
%%% 颜色（轻量核心加载；如需 svgnames/table 等额外色表可在 main.tex 中 PassOptionsToPackage） %%%
\RequirePackage{xcolor}
\definecolor{codegreen}{rgb}{0,0.6,0}
\definecolor{codegray}{rgb}{0.5,0.5,0.5}
\definecolor{codepurple}{rgb}{0.58,0,0.82}
\definecolor{backcolour}{rgb}{0.95,0.95,0.92}
\definecolor{dimgray}{rgb}{0.9,0.9,0.9}
\definecolor{columbiablue}{rgb}{0.61, 0.87, 1.0}


%%% chinese characters %%%
%%% 定义一些中文字符 %%%
\newcommand{\chinesecolon}{\char"FF1A}
\newcommand{\chinesespace}{\char"3000}
\newcommand{\chineseperiod}{\char"3002}
\newcommand{\chinesequestion}{\char"FF1F}
\newcommand{\chineseexclamation}{\char"FF01}
\newcommand{\chinesecomma}{\char"FF0C}
\newcommand{\chinesesemicolon}{\char"FF1B}
\newcommand{\chineseleftparenthesis}{\char"FF08}
\newcommand{\chineserightparenthesis}{\char"FF09}


%%% misc %%%
%%% 杂项（仅加载论文必需轻量宏包，移除未使用的重型宏包以加速编译） %%%
\RequirePackage{zhnumber}       % 中文数字
\RequirePackage{indentfirst}    % 首行缩进
\RequirePackage{setspace}       % 行距控制
\RequirePackage{etoolbox}
\RequirePackage{calc}
\RequirePackage[normalem]{ulem}


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%                     MATH & SYMBOLS                        %%%%%%%%%%
%%%%%%%%%%                        数学符号                           %%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


%%% AMS & Unicode Math (mathtools must load BEFORE unicode-math) %%%
\RequirePackage[tbtags]{amsmath}
\RequirePackage{mathtools}
\RequirePackage[warnings-off={mathtools-colon,mathtools-overbracket}]{unicode-math}
\RequirePackage{amsthm}
\RequirePackage{thmtools}


%%% Symbols %%%
%%% 符号相关 %%%
\RequirePackage{pifont}
\RequirePackage{array}
\RequirePackage{siunitx}

\newcommand*{\diff}{\mathop{}\!\mathrm{d}}
\newcommand{\mbs}[1]{\boldsymbol{#1}}
\newcommand{\Exp}{\mathrm{E}}
\newcommand{\seq}[2]{#1_1,#1_2,\cdots,#1_#2}
\newcommand{\iprod}[2]{\langle #1,#2 \rangle}

% 英文选项仅作用于正文。标题、题注等在实际排版时选择语言。
\newif\ifxjtu@englishbody
\newcommand{\xjtu@bodytext}[2]{\ifxjtu@englishbody#2\else#1\fi}
\newcommand{\eqexplain}[1]{\par\noindent\xjtu@bodytext{式中：}{where }#1\par}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%                     PAGES & GEOMETRY                      %%%%%%%%%%
%%%%%%%%%%                        页面和编号                         %%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


%%% GEOMETRY %%%
%%% 页边距：对齐 2021/2025 官方 Word 模板 (top=3.0cm, bottom=2.5cm, left/right=2.6cm, header=2.0cm, footer=1.75cm) %%%
\RequirePackage[
  a4paper,
  left=26mm,
  right=26mm,
  top=30mm,
  bottom=25mm,
  headheight=15pt,
  headsep=4.73mm,
  footskip=7.5mm,
  asymmetric,
  bindingoffset=0cm,
]{geometry}

\predisplaypenalty=0
\allowdisplaybreaks[4]
\raggedbottom


%%% PAGE %%%
%%% 页面 %%%
\RequirePackage{ifoddpage}
\unless\ifthesis@fancyemptypage
  \RequirePackage{emptypage}
\fi

% 根据图书馆要求，电子版纸质版完全对应。要求标题页、答辩委员会、摘要、目录、主要符号表、第一章均从奇数页开始；之后所有页面不再区分奇偶页。声明页不编号，单独附在最后。
\newcommand\pagecheck{%
  \if@openright
    \cleardoublepage
  \else
    \clearpage
  \fi
}


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%                          FONTS                            %%%%%%%%%%
%%%%%%%%%%                          字体                             %%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


\RequirePackage[UTF8,fontset=none,zihao=-4,heading=false]{ctex}

\renewcommand{\CJKglue}{\hskip 0.56pt plus 0.08\baselineskip}

\setlength{\parindent}{2.1em}
\setlength{\parskip}{0pt}
\setlength{\extrarowheight}{2pt}

% 正文行距已含 linespread，避免 setspace 在进入公式时再次乘以行距倍数。
\setdisplayskipstretch{1}
\newcommand{\xjtu@displayskips}{%
  \abovedisplayskip=.5\baselineskip
  \belowdisplayskip=\abovedisplayskip
  \abovedisplayshortskip=\abovedisplayskip
  \belowdisplayshortskip=\abovedisplayskip
}
\AddToHook{cmd/normalsize/after}{\xjtu@displayskips}
\AddToHook{begindocument/end}{%
  \xjtu@displayskips
  \intextsep=.5\baselineskip
  \textfloatsep=\intextsep
  \dbltextfloatsep=\intextsep
  \LTpre=\intextsep
  \LTpost=\intextsep
}

\linespread{1.296}

%%% Cross-platform font auto-detection without ifplatform / -shell-escape %%%
%%% 零开销跨平台字体探测（通过纯 TeX 文件路径识别 OS，避免慢速 Fontconfig 失配扫描） %%%

\newif\ifxjtu@iswin  \xjtu@iswinfalse
\newif\ifxjtu@ismac  \xjtu@ismacfalse

\IfFileExists{C:/Windows/Fonts/simsun.ttc}{\xjtu@iswintrue}{%
  \IfFileExists{C:/Windows/Fonts/simsun.ttf}{\xjtu@iswintrue}{}%
}
\unless\ifxjtu@iswin
  \IfFileExists{/System/Library/CoreServices/SystemVersion.plist}{\xjtu@ismactrue}{}%
\fi

\ifxjtu@iswin
  % Windows 原生字体
  \setCJKmainfont[AutoFakeBold=2.5,AutoFakeSlant=0.2]{SimSun}
  \setCJKfamilyfont{zhsong}[AutoFakeBold=2.5,AutoFakeSlant=0.2]{SimSun}
  \setCJKsansfont[AutoFakeBold=2.5,AutoFakeSlant=0.2]{SimHei}
  \setCJKfamilyfont{zhhei}[AutoFakeBold=2.5,AutoFakeSlant=0.2]{SimHei}
  \setCJKfamilyfont{zhkai}[AutoFakeBold=2.5,AutoFakeSlant=0.2]{KaiTi}
  \setCJKfamilyfont{zhfs}[AutoFakeBold=2.5,AutoFakeSlant=0.2]{FangSong}
  \setCJKmonofont[AutoFakeBold=2.5,AutoFakeSlant=0.2]{FangSong}
  \setmainfont{Times New Roman}
\else
  \ifxjtu@ismac
    % macOS 原生字体
    \setCJKmainfont[AutoFakeBold=2.5,AutoFakeSlant=0.2]{Songti SC}
    \setCJKfamilyfont{zhsong}[AutoFakeBold=2.5,AutoFakeSlant=0.2]{Songti SC}
    \setCJKsansfont[AutoFakeBold=2.5,AutoFakeSlant=0.2]{STHeiti}
    \setCJKfamilyfont{zhhei}[AutoFakeBold=2.5,AutoFakeSlant=0.2]{STHeiti}
    \setCJKfamilyfont{zhkai}[AutoFakeBold=2.5,AutoFakeSlant=0.2]{STKaiti}
    \setCJKfamilyfont{zhfs}[AutoFakeBold=2.5,AutoFakeSlant=0.2]{STFangsong}
    \setCJKmonofont[AutoFakeBold=2.5,AutoFakeSlant=0.2]{STFangsong}
    \setmainfont{Times New Roman}
  \else
    % Linux / TeX Live 跨平台内置字体（直连 OTF 路径，零 Fontconfig 失配与零警告）
    \defaultCJKfontfeatures{}
    \setCJKmainfont[Extension=.otf,UprightFont=*-Regular,BoldFont=*-Bold,AutoFakeSlant=0.2]{FandolSong}
    \setCJKfamilyfont{zhsong}[Extension=.otf,UprightFont=*-Regular,BoldFont=*-Bold,AutoFakeSlant=0.2]{FandolSong}
    \setCJKsansfont[Extension=.otf,UprightFont=*-Regular,BoldFont=*-Bold,AutoFakeSlant=0.2]{FandolHei}
    \setCJKfamilyfont{zhhei}[Extension=.otf,UprightFont=*-Regular,BoldFont=*-Bold,AutoFakeSlant=0.2]{FandolHei}
    \setCJKfamilyfont{zhkai}[Extension=.otf,UprightFont=*-Regular,AutoFakeBold=2.5,AutoFakeSlant=0.2]{FandolKai}
    \setCJKfamilyfont{zhfs}[Extension=.otf,UprightFont=*-Regular,AutoFakeBold=2.5,AutoFakeSlant=0.2]{FandolFang}
    \setCJKmonofont[Extension=.otf,UprightFont=*-Regular,AutoFakeBold=2.5,AutoFakeSlant=0.2]{FandolFang}
    \IfFontExistsTF{XITS-Regular.otf}{%
      \setmainfont[Extension=.otf,UprightFont=*-Regular,BoldFont=*-Bold,ItalicFont=*-Italic,BoldItalicFont=*-BoldItalic]{XITS}%
    }{%
      \setmainfont{Liberation Serif}%
    }
  \fi
\fi

\providecommand{\songti}{\CJKfamily{zhsong}}
\providecommand{\heiti}{\CJKfamily{zhhei}}
\providecommand{\kaiti}{\CJKfamily{zhkai}}
\providecommand{\fangsong}{\CJKfamily{zhfs}}

% 等宽字体（优先直连系统/TeX Live 路径，避免多余字体搜索）
\IfFileExists{/usr/share/fonts/truetype/liberation/LiberationMono-Regular.ttf}{%
  \setmonofont[Path=/usr/share/fonts/truetype/liberation/,Extension=.ttf,UprightFont=*-Regular,BoldFont=*-Bold,ItalicFont=*-Italic,BoldItalicFont=*-BoldItalic]{LiberationMono}%
}{}

% 数学字体 (XITS Math)
\IfFontExistsTF{XITSMath-Regular.otf}{%
  \setmathfont[Extension=.otf,BoldFont=XITSMath-Bold]{XITSMath-Regular}%
  \setmathfont[Extension=.otf,BoldFont=XITSMath-Bold,range={\mathcal,\mathbfcal},StylisticSet=1]{XITSMath-Regular}%
}{%
  \setmathfont{Latin Modern Math}%
}


%%% Rename Chinese Font sizes %%%
%%% 定义中文字号 %%%
\newcommand{\sanhao}{\fontsize{16pt}{16pt}\selectfont}      % 三号, 1.0倍行距
\newcommand{\xiaosan}{\fontsize{15pt}{15pt}\selectfont}     % 小三, 1.0倍行距
\newcommand{\sihao}{\fontsize{14pt}{14pt}\selectfont}       % 四号, 1.0倍行距
\newcommand{\xiaosi}{\fontsize{12pt}{12pt}\selectfont}      % 小四, 1.0倍行距
\newcommand{\wuhao}{\fontsize{10.5pt}{10.5pt}\selectfont}   % 五号, 1.0倍行距
\newcommand{\xiaowu}{\fontsize{9pt}{9pt}\selectfont}        % 小五, 1.0倍行距


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%                          VARIABLES                        %%%%%%%%%%
%%%%%%%%%%                          变量                             %%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\makeatletter

%%% basic variables %%%
%%% 基本信息变量 %%%

%% 中文 %%
\newcommand{\zh@thetitle}{}
\newcommand{\zh@thedegree}{}
\newcommand{\zh@thecategory}{}
\newcommand{\zh@theauthor}{}
\newcommand{\zh@theadvisor}{}
\newcommand{\zh@theadvisorassociate}{}
\newcommand{\zh@theadvisorteam}{}
\newcommand{\zh@thesubmitdate}{}
\newcommand{\zh@thesubject}{}
\newcommand{\zh@UNIV}{西安交通大学}
\newcommand{\zh@themajor}{}
\newcommand{\zh@theadminclass}{}
\newcommand{\zh@theschool}{}

%% 英文 %%
\newcommand{\en@thetitle}{}
\newcommand{\en@thedegree}{}
\newcommand{\en@thecategory}{}
\newcommand{\en@theauthor}{}
\newcommand{\en@theadvisor}{}
\newcommand{\en@theadvisorassociate}{}
\newcommand{\en@theadvisorteam}{}
\newcommand{\en@thesubmitdate}{}
\newcommand{\en@thesubject}{}
\newcommand{\en@UNIV}{Xi'an Jiaotong University}
\newcommand{\en@themajor}{}
\newcommand{\en@theadminclass}{}
\newcommand{\en@theschool}{}

%% 不区分中英文或只有一种 %%
\newcommand{\zh@thedefensedate}{}
\newcommand{\zh@thedefenseloc}{}
\newcommand{\zh@thestuid}{}

%% 动态渲染学科名称 / 专业学位类别（领域） %%
\newcommand{\zh@thesubjectdisplay}{%
  \ifthesis@profdegree
    类别（领域）：%
    \ifdefempty{\zh@thecategory}{\zh@thedegree}{\zh@thecategory}%
    \ifdefempty{\zh@thesubject}{}{（\zh@thesubject）}%
  \else
    学科名称：\zh@thesubject
  \fi
}
\newcommand{\en@thesubjectdisplay}{%
  \ifthesis@profdegree
    \ifdefempty{\en@thecategory}{\en@thedegree}{\en@thecategory}%
    \ifdefempty{\en@thesubject}{}{ (\en@thesubject)}%
  \else
    \en@thesubject
  \fi
}

%% 输入基本信息 %%
% 统计直接输入的汉字，标题中的宏和数学内容仍需作者复核。
\ExplSyntaxOn
\cs_new_protected:Npn \xjtu@checktitle #1
  {
    \regex_count:nnN { [\x{3400}-\x{4DBF}\x{4E00}-\x{9FFF}] } { #1 } \l_tmpa_int
    \int_compare:nNnT { \l_tmpa_int } > { 35 }
      { \ClassWarning{XJTU-thesis}{Chinese~title~exceeds~35~Chinese~characters} }
  }
\ExplSyntaxOff
\renewcommand{\title}[2]{%
  \xjtu@checktitle{#1}%
  \renewcommand{\zh@thetitle}{#1}%
  \renewcommand{\en@thetitle}{#2}%
}
\newcommand{\degree}[3][A]{% 默认学术学位 [A]，专业学位请填 [P]
  \renewcommand{\zh@thedegree}{#2}%
  \renewcommand{\en@thedegree}{#3}%
  \ifstrequal{#1}{P}{%
    \thesis@profdegreetrue
  }{%
    \thesis@profdegreefalse
  }%
}
\newcommand{\category}[2]{% 2025 专业学位类别（与 \degree 和 \subject 解耦）
  \renewcommand{\zh@thecategory}{#1}%
  \renewcommand{\en@thecategory}{#2}%
}
\renewcommand{\author}[2]{%
  \renewcommand{\zh@theauthor}{#1}%
  \renewcommand{\en@theauthor}{#2}%
}
\newcommand{\advisor}[4]{%
  \renewcommand{\zh@theadvisor}{#1#2}%
  \renewcommand{\en@theadvisor}{#4~#3}%
}
\newcommand{\advisorassociate}[4]{%
  \renewcommand{\zh@theadvisorassociate}{#1#2}%
  \renewcommand{\en@theadvisorassociate}{#4~#3}%
}
\newcommand{\advisorteam}[2]{%
  \renewcommand{\zh@theadvisorteam}{#1}%
  \renewcommand{\en@theadvisorteam}{#2}%
}
\newcommand{\defensedate}[3]{%
  \renewcommand{\zh@thedefensedate}{#1年\monthnametwod{#2}月\monthnametwod{#3}日}%
}
\newcommand{\defenseloc}[1]{%
  \renewcommand{\zh@thedefenseloc}{#1}%
}
\newcommand{\subject}[2]{%
  \renewcommand{\zh@thesubject}{#1}%
  \renewcommand{\en@thesubject}{#2}%
}
\newcommand{\stumajor}[2]{%
  \renewcommand{\zh@themajor}{#1}%
  \renewcommand{\en@themajor}{#2}%
}
\newcommand{\adminclass}[2]{%
  \renewcommand{\zh@theadminclass}{#1}%
  \renewcommand{\en@theadminclass}{#2}%
}
\newcommand{\school}[2]{%
  \renewcommand{\zh@theschool}{#1}%
  \renewcommand{\en@theschool}{#2}%
}
\newcommand{\stuid}[1]{%
  \renewcommand{\zh@thestuid}{#1}%
}
\newcommand\monthnametwod[1]{%
  \ifnum \numexpr#1\relax < 10 0\fi
  \number\numexpr#1\relax
}
\newcommand{\monthname}[1]{%
  \ifcase#1\or January\or February\or March\or April\or May\or June%
  \or July\or August\or September\or October\or November\or December\fi
}
\NewDocumentCommand{\submitdate}{O{\the\year} O{\the\month}}{%
  \renewcommand{\zh@thesubmitdate}{#1年\monthnametwod{#2}月}%
  \renewcommand{\en@thesubmitdate}{\monthname{#2} #1}%
}


%%% variables based on class options %%%
%%% 定义不同选项下的变量 %%%

%% 学士 %%
\iftyp@bachelor
  \def\chinesedegreename{本科}
  \def\englishdegreename{Bachelor}
  \def\chinesebooktitle{本科毕业设计（论文）}
  \def\englishbooktitle{Bachelor Thesis}
  \def\englishthesistype{A thesis}
  \def\englishthesistypea{THESIS}
\fi

%% 硕士 %%
\iftyp@master
  \def\chinesedegreename{硕士}
  \def\englishdegreename{Master}
  \def\chinesebooktitle{硕士学位论文}
  \def\englishbooktitle{Master Thesis}
  \def\englishthesistype{A thesis}
  % 默认对齐 2021/2025 官方 Word 模板原文 TYPE OF DISSERTATION；可使用 \setengtypeofthesistitle{THESIS} 覆盖
  \def\englishthesistypea{DISSERTATION}
\fi

%% 博士 %%
\iftyp@doctor
  \def\chinesedegreename{博士}
  \def\englishdegreename{Doctor}
  \def\chinesebooktitle{博士学位论文}
  \def\englishbooktitle{Doctoral Dissertation}
  \def\englishthesistype{A dissertation}
  \def\englishthesistypea{DISSERTATION}
\fi

% 可选覆盖英文摘要论文类型标签（如 \setengtypeofthesistitle{THESIS} 或 \engtypeofthesistitle{TYPE OF THESIS}）
\newcommand{\setengtypeofthesistitle}[1]{\def\englishthesistypea{#1}}
\newcommand{\engtypeofthesistitle}[1]{%
  \renewcommand{\engtypeofthesis}{\fontsize{12pt}{12pt}\selectfont\bfseries #1:}%
}

%% 页眉变量 %%
\newcommand{\display@header}{%
  \xjtu@bodytext{\zh@UNIV\chinesebooktitle}{\englishbooktitle~of \en@UNIV}%
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%                          ENVIRONMENTS                     %%%%%%%%%%
%%%%%%%%%%                          基本环境                         %%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


%%% figures %%%
%%% 图片 %%%
\ifthesis@plgck
  \PassOptionsToPackage{draft}{graphicx}
\fi
\RequirePackage{graphicx}
\graphicspath{{./Figures/},{./Materials/VI/}}

%%% algorithm %%%
%%% 算法环境 %%%
\RequirePackage[chapter]{algorithm}
\RequirePackage{algpseudocode}
\floatname{algorithm}{\xjtu@bodytext{算法}{Algorithm}}


%%% codes %%%
%%% 代码环境 %%%
\RequirePackage{listings}
\lstset{basicstyle = \ttfamily}
\lstdefinestyle{sty_basic}{
    commentstyle=\color{codegreen},
    keywordstyle=\color{magenta},
    numberstyle=\tiny\color{codegray},
    stringstyle=\color{codepurple},
    basicstyle=\ttfamily\footnotesize,
    breakatwhitespace=false,
    breaklines=true,
    captionpos=t,
    keepspaces=true,
    numbers=left,
    numbersep=5pt,
    xleftmargin=10pt,
    framexleftmargin=10pt,
    showspaces=false,
    showstringspaces=false,
    showtabs=false,
    tabsize=2,
    frame=tb,
    morekeywords = {as},
    deletendkeywords = {},
}

%%% demo helpers (零 TikZ / 零 tcolorbox 极轻量实现，仅 demo 选项启用) %%%
\ifthesis@demo
  \lstdefinestyle{xjtu_demo_tex}{
    language=[LaTeX]TeX,
    basicstyle=\ttfamily\footnotesize,
    keywordstyle=\color{blue},
    commentstyle=\color{green!50!black},
    breaklines=true,
    keepspaces=true,
    columns=flexible,
    showstringspaces=false,
    frame=single,
    rulecolor=\color{black!25},
    backgroundcolor=\color{black!4},
    aboveskip=4pt,
    belowskip=4pt,
    xleftmargin=4pt,
    xrightmargin=4pt,
    framexleftmargin=4pt,
    framexrightmargin=4pt,
  }
  \ExplSyntaxOn
  \tl_new:N \l_xjtu_box_bg_tl
  \tl_new:N \l_xjtu_box_frame_tl
  \tl_new:N \l_xjtu_box_title_tl
  \keys_define:nn { xjtu / demobox }
    {
      colback  .tl_set:N = \l_xjtu_box_bg_tl,
      colframe .tl_set:N = \l_xjtu_box_frame_tl,
      title    .tl_set:N = \l_xjtu_box_title_tl,
      unknown  .code:n   = {},
    }
  \newsavebox{\xjtu@demobox@save}
  \newenvironment{xjtu@demobox}[1][]{%
    \tl_set:Nn \l_xjtu_box_bg_tl { black!5 }
    \tl_set:Nn \l_xjtu_box_frame_tl { black!55 }
    \tl_clear:N \l_xjtu_box_title_tl
    \keys_set:nn { xjtu / demobox } { #1 }
    \par\medskip\noindent
    \begingroup
      \fboxsep=6pt
      \fboxrule=0.8pt
      \begin{lrbox}{\xjtu@demobox@save}%
        \begin{minipage}{\dimexpr\linewidth - 2\fboxsep - 2\fboxrule\relax}%
          \tl_if_empty:NF \l_xjtu_box_title_tl
            {
              {\bfseries\color{\l_xjtu_box_frame_tl}\l_xjtu_box_title_tl}\par
              \smallskip
            }
  }{%
        \end{minipage}%
      \end{lrbox}%
      \fcolorbox{\l_xjtu_box_frame_tl}{\l_xjtu_box_bg_tl}{\usebox{\xjtu@demobox@save}}%
    \endgroup
    \par\medskip
  }
  \ExplSyntaxOff

  % 若用户未显式加载 tcolorbox，则由极轻量原生盒子承接 demo 说明框
  \AtBeginDocument{%
    \@ifpackageloaded{tcolorbox}{}{%
      \let\tcolorbox\xjtu@demobox
      \let\endtcolorbox\endxjtu@demobox
    }%
  }

  % 轻量演示代码框：直接复用 listings 内置写盘机制，通过 \aftergroup 在恢复标准 catcode 后渲染结果
  \def\xjtu@demo@file{\jobname.xjtudemo.tex}
  \lst@RequireAspects{writefile}

  \newcommand{\xjtu@demo@after}{%
    \par\noindent
    \begingroup
      \fboxsep=6pt
      \fboxrule=0.4pt
      \fcolorbox{black!20}{white}{%
        \begin{minipage}{\dimexpr\linewidth - 2\fboxsep - 2\fboxrule\relax}%
          \input{\xjtu@demo@file}%
        \end{minipage}%
      }%
    \endgroup
    \par\smallskip
  }

  \lstnewenvironment{texcodeonly}[2][]{%
    \lstset{style=xjtu_demo_tex}%
  }{}

  % 通栏表格在源码框外直接排版，避免 minipage 缩窄版心。
  \newcommand{\xjtu@demo@full}{\input{\xjtu@demo@file}}
  \lstnewenvironment{texcodefull}{%
    \lstset{style=xjtu_demo_tex}%
    \lst@BeginAlsoWriteFile{\xjtu@demo@file}%
  }{%
    \lst@EndWriteFile
    \aftergroup\xjtu@demo@full
  }

  \lstnewenvironment{texcode}[2][]{%
    \lstset{style=xjtu_demo_tex}%
    \lst@BeginAlsoWriteFile{\xjtu@demo@file}%
  }{%
    \lst@EndWriteFile
    \aftergroup\xjtu@demo@after
  }

  \DeclareDocumentCommand{\clist}{O{dimgray} v}{%
    \begingroup\fboxsep=1.5pt\colorbox{#1}{\ttfamily\small #2}\endgroup
  }
\else
  \DeclareDocumentCommand{\clist}{O{dimgray} v}{%
    \begingroup\fboxsep=1.5pt\colorbox{#1}{\ttfamily\small #2}\endgroup
  }
\fi

%%% enumerate %%%
%%% 枚举环境 %%%
\RequirePackage{enumitem}
\setitemize{leftmargin=3em,itemsep=0em,partopsep=0em,parsep=0em,topsep=0em}
\setenumerate{leftmargin=3.2em,itemsep=0em,partopsep=0em,parsep=0em,topsep=0em}


%%% theorem and proof %%%
%%% 定理与证明环境 %%%
\renewcommand{\qedsymbol}{$\symbol{"025FC}$}
\let\proof\undefined
\let\theorem\undefined
\declaretheoremstyle[%
  spaceabove=2pt, spacebelow=2pt,
  postheadspace=0.5em, headindent=0em,
  headpunct={},
]{style_theorem}
\declaretheoremstyle[%
  spaceabove=2pt, spacebelow=2pt,
  postheadspace=0.5em, headindent=2.2em,
  qed=\qedsymbol, headpunct={:},
]{style_proof}

% thmtools 在导言区展开 name 选项。将语种选择推迟到环境实际排版时。
\protected\def\xjtu@theoremname#1#2{\xjtu@bodytext{#1}{#2}}
\declaretheorem[name={\xjtu@theoremname{证明}{Proof}},style=style_proof,unnumbered,preheadhook={\setlength{\parindent}{\xjtu@bodytext{5.1em}{5.4em}}}]{proof}
\declaretheorem[name={\xjtu@theoremname{定理}{Theorem}},style=style_theorem,numberwithin=chapter]{theorem}
\declaretheorem[name={\xjtu@theoremname{公理}{Axiom}},style=style_theorem,numberwithin=chapter]{axiom}
\declaretheorem[name={\xjtu@theoremname{推论}{Corollary}},style=style_theorem,numberwithin=chapter]{corollary}
\declaretheorem[name={\xjtu@theoremname{引理}{Lemma}},style=style_theorem,numberwithin=chapter]{lemma}
\declaretheorem[name={\xjtu@theoremname{定义}{Definition}},style=style_theorem,numberwithin=chapter]{definition}
\declaretheorem[name={\xjtu@theoremname{例子}{Example}},style=style_theorem,numberwithin=chapter]{example}
\declaretheorem[name={\xjtu@theoremname{命题}{Proposition}},style=style_theorem,numberwithin=chapter]{proposition}
\declaretheorem[name={\xjtu@theoremname{假设}{Assumption}},style=style_theorem,numberwithin=chapter]{assumption}
\declaretheorem[name={\xjtu@theoremname{注}{Remark}},style=style_theorem,numberwithin=chapter]{remark}
\declaretheorem[name={\xjtu@theoremname{问题}{Problem}},style=style_theorem,numberwithin=chapter]{problem}
\declaretheorem[name={\xjtu@theoremname{猜想}{Conjecture}},style=style_theorem,numberwithin=chapter]{conjecture}


%%% footnote %%%
%%% 脚注（1/4 版面宽细线 + 零 TikZ 跨平台无上限带圈编号 + 摘要五号资助脚注） %%%
\RequirePackage[flushmargin,bottom,perpage]{footmisc}

\DeclareRobustCommand{\xjtu@circlednum@fallback}[1]{%
  \begingroup
    \setlength{\unitlength}{1pt}%
    \raisebox{-1.2pt}{%
      \begin{picture}(10,10)%
        \put(5,5){\circle{9.2}}%
        \put(5,5){\makebox(0,0){\fontsize{6pt}{6pt}\selectfont\rmfamily\upshape\mdseries #1}}%
      \end{picture}%
    }%
  \endgroup
}
\DeclareRobustCommand{\xjtu@circlednum}[1]{%
  \ifnum#1<11
    {\songti\char\numexpr"245F+#1\relax}%
  \else
    \xjtu@circlednum@fallback{#1}%
  \fi
}
\renewcommand{\thefootnote}{\xjtu@circlednum{\arabic{footnote}}}

% 版面宽度 1/4 细线分隔符
\renewcommand{\footnoterule}{%
  \kern-3\p@
  \hrule \@width 0.25\textwidth \@height 0.4\p@
  \kern2.6\p@
}

\addtolength{\footnotesep}{0pt}
\setlength{\footnotemargin}{13.5pt}

\renewcommand{\footnotesize}{\fontsize{10.5pt}{10.5pt}\selectfont}
\renewcommand{\small}{\fontsize{10.5pt}{12.6pt}\selectfont}
\renewcommand\footnotelayout{\fontsize{9pt}{11.7pt}\selectfont}

% 摘要首页基金资助声明（五号 10.5pt，无星号）与自拟关键词说明（*表示非汉语主题词）
\newcommand{\abstractfunding}[1]{%
  \begingroup
    \renewcommand{\thefootnote}{}%
    \renewcommand{\footnotelayout}{\fontsize{10.5pt}{13pt}\selectfont}%
    \setlength{\footnotemargin}{0pt}%
    \footnotetext{#1}%
  \endgroup
}
% 将说明暂存至关键词排版时。脚注插在 minipage 外、同一行内，跟随整块换页。
\newcommand{\xjtu@nontermnote}{}
\newcommand{\abstractnontermnote}[1]{%
  \renewcommand{\xjtu@nontermnote}{\abstractfunding{#1}}%
}

\def\@makefntext#1{%
  \ifx\@thefnmark\@empty
    \noindent\footnotelayout #1\par
  \else
    \ifFN@hangfoot
      \bgroup\setbox\@tempboxa\hbox{%
        \ifdim\footnotemargin >0pt
          \hb@xt@\footnotemargin{\hbox{\normalfont\@thefnmark}\hss}%
        \else
          \hbox{\normalfont\@thefnmark}%
        \fi
      }%
      \leftmargin\wd\@tempboxa
      \rightmargin\z@\linewidth\columnwidth
      \advance\linewidth-\leftmargin\parshape\@ne
      \leftmargin\linewidth\footnotesize\@setpar{{\@@par}}%
      \leavevmode\llap{\box\@tempboxa}\parskip\hangfootparskip\relax
      \parindent\hangfootparindent\relax
    \else
      \parindent 1em\noindent
      \ifdim\footnotemargin >\z@
        \hb@xt@\footnotemargin{\hss\hbox{\normalfont\@thefnmark}\hspace{0.25em}}%
      \else
        \ifdim\footnotemargin =\z@
          \llap{\hbox{\normalfont\@thefnmark}}%
        \else
          \llap{\hb@xt@-\footnotemargin{\hbox{\normalfont\@thefnmark}\hss}}%
        \fi
      \fi
    \fi
    \footnotelayout #1\ifFN@hangfoot\par\egroup\fi
  \fi
}


%%% head & foot %%%
%%% 页眉页脚 %%%
\RequirePackage{fancyhdr}

\setlength{\headheight}{15pt}
\renewcommand{\headrule}{\hrule height 0.5pt \vspace{0.8pt}\hrule height 0.5pt}
\renewcommand{\headrulewidth}{0.65pt}
\renewcommand{\footrulewidth}{0pt}

\fancyhf{}
\fancyfoot[LE,RO]{\fontsize{9pt}{10.8pt}\selectfont\Roman{page}}


%%% title %%%
%%% 各级标题 %%%
\RequirePackage{titlesec}

% 根据官方模板，正文共有 7 级标题
\setcounter{secnumdepth}{7}
\titleclass{\subsubparagraph}{straight}[\subparagraph]
\newcounter{subsubparagraph}
\renewcommand{\thesubsubparagraph}{\Alph{subsubparagraph}}

\titleformat{\chapter}[block]
  {\centering\fontsize{16pt}{16pt}\selectfont\thispagestyle{fancy}}{\arabic{chapter}}{1em}{}
\titleformat{\section}[block]
  {\fontsize{15pt}{15pt}\selectfont}{\arabic{chapter}.\arabic{section}}{3pt}{}
\titleformat{\subsection}[block]
  {\fontsize{14pt}{14pt}\selectfont}{\arabic{chapter}.\arabic{section}.\arabic{subsection}}{3pt}{}
\titleformat{\subsubsection}[block]
  {\fontsize{12pt}{12pt}\selectfont}{\arabic{subsubsection}）}{3pt}{}
\titleformat{\paragraph}[block]
  {\fontsize{12pt}{12pt}\selectfont}{（\arabic{paragraph}）}{3pt}{}
\titleformat{\subparagraph}[block]
  {\fontsize{12pt}{12pt}\selectfont}{\alph{subparagraph}）}{3pt}{}
\titleformat{\subsubparagraph}[block]
  {\fontsize{12pt}{12pt}\selectfont}{（\alph{subsubparagraph}）}{3pt}{}

\titlespacing{\chapter}{0pt}{11pt}{14pt}
\titlespacing{\section}{0pt}{12pt}{6pt}
\titlespacing{\subsection}{2em}{6pt}{0pt}
\titlespacing{\subsubsection}{2em}{4pt}{0pt}
\titlespacing{\paragraph}{2em}{4pt}{0pt}
\titlespacing{\subparagraph}{2em}{4pt}{0pt}
\titlespacing{\subsubparagraph}{2em}{4pt}{0pt}


%%% float & tables %%%
%%% 浮动体与高性能标准三线表（默认使用 booktabs + tabularx + longtable，较 tabularray 快 10 倍以上） %%%
\RequirePackage{float}
\RequirePackage{booktabs}
\RequirePackage{tabularx}
\RequirePackage{multirow}
\RequirePackage{longtable}

% 自适应通栏列类型：Y 居中，L 左对齐，R 右对齐
\newcolumntype{Y}{>{\centering\arraybackslash}X}
\newcolumntype{L}{>{\raggedright\arraybackslash}X}
\newcolumntype{R}{>{\raggedleft\arraybackslash}X}

% 三线表样式：严格对齐 2021/2025 官方规范（顶底线 1.5pt，中线 1.0pt，辅助线 0.5pt）
\setlength{\heavyrulewidth}{1.5pt}
\setlength{\lightrulewidth}{1.0pt}
\setlength{\cmidrulewidth}{0.5pt}
\setlength{\arrayrulewidth}{0.5pt}

% 跨页长三线表表头/续表头快捷宏（自动按规范生成「表 X-X（续）」并重复表头）
\newcommand{\xjtulongtableconthead}[2]{%
  \multicolumn{#1}{c}{\small\tablename~\thetable（续）}\\[4pt]%
  \toprule
  #2 \\
  \midrule
}
\newcommand{\xjtulongtablecontfoot}[1]{%
  \midrule
  \multicolumn{#1}{r}{\footnotesize 表格待续}\\
}

% 向后兼容：若用户在 main.tex 手动加载了 tabularray，自动挂载 xjtu_std 主题与五号字号
\AtBeginDocument{%
  \@ifpackageloaded{tabularray}{%
    \NewTblrTheme{xjtu_std}{%
      \SetTblrStyle{width}{\linewidth}%
      \DefTblrTemplate{conthead-text}{normal}{（续）}%
      \SetTblrTemplate{conthead-text}{normal}%
      \DefTblrTemplate{contfoot-text}{normal}{表格待续}%
      \SetTblrTemplate{contfoot-text}{normal}%
    }%
    \DeclareTblrTemplate{caption-sep}{default}{ }%
    \AtBeginEnvironment{tblr}{\wuhao}%
    \AtBeginEnvironment{longtblr}{\wuhao}%
  }{}%
}

\AtBeginEnvironment{figure}{%
  \def\@floatboxreset{\centering}%
}
% setspace 在普通浮动体初始化末尾会再次调用 \normalsize。
% 只在表格环境内将默认字号绑定为五号，兼容普通浮动和 float 的 [H]。
\newcommand{\xjtu@tablefont}{%
  \let\normalsize\wuhao
  \appto\@floatboxreset{\centering}%
}
\AtBeginEnvironment{table}{\xjtu@tablefont}
\AtBeginEnvironment{table*}{\xjtu@tablefont}
\AtBeginEnvironment{longtable}{\wuhao}


%%% caption %%%
%%% 浮动体标题（图题在下、表题在上，规范间距） %%%
\RequirePackage{caption}
\RequirePackage[labelformat=simple]{subcaption}

\captionsetup{
  figurewithin   = chapter,
  justification  = centerlast,
  width          = \textwidth - 42pt,
  font           = {stretch=1.2,small},
  labelsep       = space,
  aboveskip      = 4pt,
  belowskip      = 4pt,
  figureposition = bottom,
  tableposition  = top,
}

\captionsetup[figure]{aboveskip=4pt,belowskip=0pt}
\captionsetup[table]{aboveskip=4pt,belowskip=0pt}
\captionsetup[sub]{aboveskip=2pt,belowskip=2pt}
\captionsetup[lstlisting]{labelfont=bf,singlelinecheck=off,aboveskip=4pt,belowskip=4pt}

\newcommand{\floatcontinue}[1]{\end{figure}\clearpage\begin{figure}[#1]\ContinuedFloat}

\renewcommand{\thetable}{\arabic{chapter}-\arabic{table}}
\renewcommand{\theequation}{\arabic{chapter}-\arabic{equation}}
\renewcommand{\thefigure}{\arabic{chapter}-\arabic{figure}}
\renewcommand{\thesubfigure}{(\alph{subfigure})}

\AddToHook{begindocument/end}{%
  \providecommand\thelstlisting{}%
  \renewcommand\thelstlisting{\arabic{chapter}-\arabic{lstlisting}}%
}
\renewcommand{\thealgorithm}{\arabic{chapter}-\arabic{algorithm}}

\renewcommand{\figurename}{\xjtu@bodytext{图}{Figure}}
\renewcommand{\tablename}{\xjtu@bodytext{表}{Table}}
\renewcommand{\listfigurename}{\xjtu@bodytext{图目录}{List of Figures}}
\renewcommand{\listtablename}{\xjtu@bodytext{表目录}{List of Tables}}
\renewcommand{\lstlistingname}{\xjtu@bodytext{源码}{Code}}
\renewcommand{\listofalgorithms}{\xjtu@bodytext{算法列表}{List of Algorithms}}


%%% CROSSREF & HYPERLINK %%%
%%% 交叉引用和超链接 %%%
\setlist{noitemsep}
\setlist{nolistsep}

\RequirePackage[hyphens]{xurl}
\urlstyle{rm}

\RequirePackage[
    hyperfootnotes=false,
    bookmarksnumbered=true,
    bookmarksopen=true,
    bookmarksdepth=2,
    breaklinks=true,
    pdfborder={0 0 0},
    citebordercolor={0 0 1},
    colorlinks=false,
    citecolor=black,
    linkcolor=black,
    urlcolor=black,
    psdextra=true,
]{hyperref}
\RequirePackage{bookmark}
\pdfstringdefDisableCommands{\let\backslash\textbackslash}
\hypersetup{bookmarksdepth=2}

% Cleveref and its configuration
\RequirePackage{cleveref}
% 每个伪代码环境都会重新从第 1 行计数，超链接需区分不同环境。
\newcounter{xjtualgorithmic}
\AtBeginEnvironment{algorithmic}{\stepcounter{xjtualgorithmic}}
\def\theHALG@line{\arabic{xjtualgorithmic}.\arabic{ALG@line}}
\newcommand{\xjtu@chineserefs}{%
  \crefformat{chapter}{第~##2##1##3~章}
  \crefformat{section}{第~##2##1##3~节}
  \crefformat{subsection}{第~##2##1##3~节}
  \crefformat{equation}{式~(##2##1##3)}
  \crefrangeformat{equation}{式~(##3##1##4)$\sim$(##5##2##6)}
  \crefmultiformat{equation}{式~(##2##1##3)}{与式~(##2##1##3)}{，式~(##2##1##3)}{与式~(##2##1##3)}
  \crefname{figure}{图}{图}
  \crefname{subfigure}{子图}{子图}
  \crefname{table}{表}{表}
  \crefname{subtable}{子表}{子表}
  \crefname{algorithm}{算法}{算法}
  \crefname{listing}{源码}{源码}
  \crefname{proof}{证明}{证明}
  \crefname{theorem}{定理}{定理}
  \crefname{axiom}{公理}{公理}
  \crefname{corollary}{推论}{推论}
  \crefname{lemma}{引理}{引理}
  \crefname{definition}{定义}{定义}
  \crefname{example}{例子}{例子}
  \crefname{proposition}{命题}{命题}
  \crefname{assumption}{假设}{假设}
  \crefname{remark}{注}{注}
  \crefname{problem}{问题}{问题}
  \crefname{conjecture}{猜想}{猜想}
}
\ifthesis@english
  \crefname{figure}{Figure}{Figures}
  \crefname{subfigure}{Sub-figure}{Sub-figures}
  \crefname{table}{Table}{Tables}
  \crefname{subtable}{Sub-table}{Sub-tables}
  \crefname{algorithm}{Algorithm}{Algorithms}
  \crefname{listing}{Code}{Codes}
  \crefname{proof}{Proof}{Proofs}
  \crefname{theorem}{Theorem}{Theorems}
  \crefname{axiom}{Axiom}{Axioms}
  \crefname{corollary}{Corollary}{Corollaries}
  \crefname{lemma}{Lemma}{Lemmas}
  \crefname{definition}{Definition}{Definitions}
  \crefname{example}{Example}{Examples}
  \crefname{proposition}{Proposition}{Propositions}
  \crefname{assumption}{Assumption}{Assumptions}
  \crefname{remark}{Remark}{Remarks}
  \crefname{problem}{Problem}{Problems}
  \crefname{conjecture}{Conjecture}{Conjectures}
\else
  \xjtu@chineserefs
\fi

\AtBeginDocument{%
  \def\ltx@label#1{\cref@label{#1}}%
  \def\label@in@display@noarg#1{\cref@old@label@in@display{#1}}%
  \def\label@in@mmeasure@noarg#1{%
    \begingroup%
      \measuring@false%
      \cref@old@label@in@display{#1}%
    \endgroup}%
}


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%                        COMPONENTS                         %%%%%%%%%%
%%%%%%%%%%                        文章结构                           %%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


\newcommand{\thesistitles}{}
\newcommand{\thesiscommittes}{}
\newcommand{\thesisabstract}{}
\newcommand{\thesistableofcontens}{}
\newcommand{\thesisglossaries}{}
\newcommand{\thesisbody}{}
\newcommand{\thesisbodybegin}{}
\newcommand{\thesisbodyend}{}
\newcommand{\thesisacknowledegment}{}
\newcommand{\thesisbibliography}{}
\newcommand{\thesisappendix}{}
\newcommand{\thesisachivements}{}
\newcommand{\thesisdecision}{}
\newcommand{\thesisreviewers}{}
\newcommand{\thesisdeclarations}{}


%%% title page %%%
%%% 题名页 %%%
\newcommand{\zhasscociateinfo}{%
  \ifdefempty{\zh@theadvisorassociate}{%
    \ifdefempty{\zh@theadvisorteam}{}{%
      导师团队：\zh@theadvisorteam\\%
    }%
  }{%
    合作导师：\zh@theadvisorassociate\\%
  }%
}
\newcommand{\enasscociateinfo}{%
  \ifdefempty{\en@theadvisorassociate}{%
    \ifdefempty{\en@theadvisorteam}{}{%
      Supervisor Team: \en@theadvisorteam\\%
    }%
  }{%
    Associate Supervisor: \en@theadvisorassociate\\%
  }%
}

\ifthesis@plgck\else
\renewcommand{\thesistitles}{%
  \unless\if@partsw
  \thispagestyle{empty}%
  \pdfbookmark{题名页}{Title Page (Chinese)}%
  \ifthesis@blind
    \renewcommand{\zh@theauthor}{}%
    \renewcommand{\zh@theadvisor}{}%
    \renewcommand{\zh@theadvisorassociate}{}%
    \renewcommand{\zh@theadvisorteam}{}%
    \renewcommand{\en@theauthor}{\mbox{}}%
    \renewcommand{\en@theadvisor}{}%
    \renewcommand{\en@theadvisorassociate}{}%
    \renewcommand{\en@theadvisorteam}{}%
  \fi
  \parbox[t][1.0cm]{2.5cm}{}%
  \begin{center}
    \includegraphics[width=8cm]{Materials/VI/xjtu.pdf} \\[0.8cm]
    \fontsize{22pt}{22pt}\selectfont \chinesedegreename 学位论文\\
    \vskip 3.2cm
    \sanhao {\bfseries \zh@thetitle}\\
    \vfill
    \begin{spacing}{2.5}\sanhao
      学位申请人：\zh@theauthor\\
      指导教师：\zh@theadvisor\\
      \zhasscociateinfo
      \zh@thesubjectdisplay\\
      \zh@thesubmitdate\\
    \end{spacing}
  \end{center}
  \begingroup\pagestyle{empty}\cleardoublepage\endgroup
  \thispagestyle{empty}%
  \pdfbookmark{Title Page}{Title Page (English)}%
  \parbox[t][0.6cm]{2.5cm}{}%
  \begin{center}
    \sanhao {\bfseries \en@thetitle}\\
    \vskip 3.0cm
    \begin{spacing}{1.8}\sanhao
      \englishthesistype~submitted to\\
      \en@UNIV\\
      in partial fulfillment of the requirements\\
      for the degree of\\
      \en@thedegree\\
    \end{spacing}
    \vskip 3.5cm
    \begin{spacing}{1.8}\sanhao
      By\\
      \en@theauthor\\
      Supervisor: \en@theadvisor\\
      \enasscociateinfo
      \en@thesubjectdisplay\\
      \en@thesubmitdate\\
    \end{spacing}
  \end{center}
  \begingroup\pagestyle{empty}\cleardoublepage\endgroup
  \fi
}
\fi


%%% Defense Committee Pages %%%
%%% 答辩委员会页（原生 tabularx 实现，零 tabularray 开销，对齐《答辩委员会页范例.pdf》及盲审要求） %%%
\ExplSyntaxOn
\seq_new:N \g_defense_committee_seq
\seq_clear:N \g_defense_committee_seq
\tl_new:N \g_dc_tabular_tl
\tl_new:N \l_xjtu_dc_item_tl
\clist_new:N \l_xjtu_dc_first_clist
\int_new:N \l_xjtu_dc_idx_int

\NewDocumentCommand \addcommitteemember {m}{
  \seq_set_split:Nnn \l_tmpa_seq {,} {#1}
  \clist_set_from_seq:NN \l_tmpb_clist \l_tmpa_seq
  \seq_gput_right:NV \g_defense_committee_seq \l_tmpb_clist
}

\NewDocumentCommand \gencommitteelist {}{
  \tl_gclear:N \g_dc_tabular_tl
  \tl_gput_right:Nn \g_dc_tabular_tl {\begingroup\sanhao\renewcommand{\arraystretch}{1.85}}

  \ifthesis@blind
    \tl_gput_right:Nn \g_dc_tabular_tl {%
      \begin{tabularx}{\textwidth}{@{}L@{}}
      答辩人： \\[0.6ex]
      答辩委员会委员： \\[0.6ex]
      答辩时间： \\[0.6ex]
      答辩地点： \\
      \end{tabularx}\endgroup
    }
  \else
    \ifthesis@chairnote
      \tl_gput_right:Nn \g_dc_tabular_tl {%
        \begin{tabularx}{\textwidth}{@{}Rl@{\hspace{0.5em}}l@{}}
        \multicolumn{3}{@{}l@{}}{答辩人：\zh@theauthor} \\
        \multicolumn{3}{@{}l@{}}{答辩委员会委员：} \\
      }
      \int_zero:N \l_xjtu_dc_idx_int
      \seq_map_inline:Nn \g_defense_committee_seq {
        \int_incr:N \l_xjtu_dc_idx_int
        \int_compare:nNnTF {\l_xjtu_dc_idx_int} = {1} {
          \tl_gput_right:Nx \g_dc_tabular_tl {
            {\clist_item:nn {##1} {1}\clist_item:nn {##1} {3}}：&
            \exp_not:N\underline{\exp_not:N\makebox[8.5em][l]{\exp_not:N\hspace{1em}\clist_item:nn {##1} {2}}} &
            \exp_not:N\xiaowu（注：主席）\\
          }
        }{
          \tl_gput_right:Nx \g_dc_tabular_tl {
            {\clist_item:nn {##1} {1}\clist_item:nn {##1} {3}}：&
            \exp_not:N\underline{\exp_not:N\makebox[8.5em][l]{\exp_not:N\hspace{1em}\clist_item:nn {##1} {2}}} & \\
          }
        }
      }
      \tl_gput_right:Nn \g_dc_tabular_tl {%
        \multicolumn{3}{@{}l@{}}{答辩时间：\zh@thedefensedate} \\
        \multicolumn{3}{@{}l@{}}{答辩地点：\zh@thedefenseloc} \\
        \end{tabularx}\endgroup
      }
    \else
      \tl_gput_right:Nn \g_dc_tabular_tl {%
        \begin{tabularx}{\textwidth}{@{}Rl@{}}
        \multicolumn{2}{@{}l@{}}{答辩人：\zh@theauthor} \\
        \multicolumn{2}{@{}l@{}}{答辩委员会委员：} \\
      }
      \seq_map_inline:Nn \g_defense_committee_seq {
        \tl_gput_right:Nx \g_dc_tabular_tl {
          {\clist_item:nn {##1} {1}\clist_item:nn {##1} {3}}：&
          \exp_not:N\underline{\exp_not:N\makebox[9.5em][l]{\exp_not:N\hspace{1.2em}\clist_item:nn {##1} {2}}} \\
        }
      }
      \tl_gput_right:Nn \g_dc_tabular_tl {%
        \multicolumn{2}{@{}l@{}}{答辩时间：\zh@thedefensedate} \\
        \multicolumn{2}{@{}l@{}}{答辩地点：\zh@thedefenseloc} \\
        \end{tabularx}\endgroup
      }
    \fi
  \fi
}

\NewDocumentCommand \defencecommittelist {}{
  \tl_use:N \g_dc_tabular_tl
}
\ExplSyntaxOff

\ifthesis@plgck\else
\renewcommand{\thesiscommittes}{%
  \unless\if@partsw
  \gencommitteelist
  \thispagestyle{empty}%
  \pdfbookmark{答辩委员会}{Defense Committee-zh}%
  \parbox[t][5mm][t]{\textwidth}{}%
  \begin{center}
    \sanhao \bfseries \chinesedegreename 学位论文答辩委员会
  \end{center}
  \vspace{2\baselineskip}
  \begin{spacing}{2.0}\begin{center}
    \sanhao \bfseries \zh@thetitle
  \end{center}\end{spacing}
  \ifthesis@blind
    \vspace{1.5\baselineskip}
    \begin{center}
      {\sihao\kaiti （盲审论文以下内容不填写）}
    \end{center}
  \fi
  \vfill
  \begin{center}
    \defencecommittelist
  \end{center}
  \begingroup\pagestyle{empty}\cleardoublepage\endgroup
  \fi
}
\fi


%%% abstract %%%
%%% 摘要 %%%
% 前置无页码页与摘要使用不同的 PDF 页锚点。
\AtBeginEnvironment{document}{\pagenumbering{roman}}
\newenvironment{chineseabstract}{%
  \pdfbookmark{摘~~~~要}{ABSTRACT (Chinese)}%
  \chapter*{摘~~~~要}%
  \hypersetup{bookmarksdepth=-2}%
  \addcontentsline{toc}{chapter}{摘~~~~要}%
  \addcontentsline{toe}{chapter}{ABSTRACT (Chinese)}%
  \hypersetup{bookmarksdepth=2}%
  \markboth{摘~~~~要}{摘~~~~要}%
}{\clearpage}

\newenvironment{englishabstract}{%
  \let\xjtu@nontermnote\@empty
  \pdfbookmark{ABSTRACT}{ABSTRACT (English)}%
  \chapter*{ABSTRACT}%
  \hypersetup{bookmarksdepth=-2}%
  \addcontentsline{toc}{chapter}{ABSTRACT}%
  \addcontentsline{toe}{chapter}{ABSTRACT (English)}%
  \hypersetup{bookmarksdepth=2}%
  \markboth{ABSTRACT}{ABSTRACT}%
  \setlength{\parindent}{0em}%
  \setstretch{1.2}%
  \setlength{\parskip}{1\baselineskip}% 英文摘要段首不缩进，段间空一行
}{}

\newcommand{\keywordswithtype}[4]{%
  \par\noindent
  \begin{minipage}[t]{\linewidth}%
    \vspace{0.1\baselineskip}%
    \noindent\parbox[t]{\widthof{#1}}{#1}%
    \parbox[t]{\linewidth - \widthof{#1}}{\fontsize{12pt}{15pt}\selectfont #3}%
    \par\vspace{0.6\baselineskip}%
    \noindent\parbox[t]{\widthof{#2}}{#2}%
    \parbox[t]{\linewidth - \widthof{#2}}{\fontsize{12pt}{15pt}\selectfont #4}%
  \end{minipage}\xjtu@nontermnote\par
  \let\xjtu@nontermnote\@empty
}

\newcommand{\chskeywords}{\fontsize{12pt}{15pt}\selectfont\bfseries 关~~键~~词：}
\newcommand{\chstypeofthesis}{\fontsize{12pt}{15pt}\selectfont\bfseries 论文类型：}
\newcommand{\engkeywords}{\fontsize{12pt}{15pt}\selectfont\bfseries KEY WORDS:~}
\newcommand{\engtypeofthesis}{\fontsize{12pt}{15pt}\selectfont\bfseries TYPE OF \englishthesistypea:~}
\newcommand{\chinesekeywordstype}[2]{\keywordswithtype{\chskeywords}{\chstypeofthesis}{#1}{#2}}
\newcommand{\englishkeywordstype}[2]{\keywordswithtype{\engkeywords}{\engtypeofthesis}{#1}{#2}}

\renewcommand{\thesisabstract}{%
  \pagestyle{fancy}%
  \fancyhf{}%
  \pagenumbering{Roman}%
  \fancyhead[CE]{\fontsize{10.5pt}{12.6pt}\selectfont\display@header}%
  \fancyhead[CO]{\fontsize{10.5pt}{12.6pt}\selectfont\nouppercase\leftmark}%
  \fancyfoot[LE,RO]{\fontsize{9pt}{10.8pt}\selectfont\Roman{page}}%
  \unless\if@partsw
    \input{Main_Miscellaneous/abstract_chs}%
    \cleardoublepage
    \input{Main_Miscellaneous/abstract_eng}%
    \cleardoublepage
  \fi
}


%%% table of contents %%%
%%% 目录 %%%
\RequirePackage{tocloft}
\setcounter{tocdepth}{2}

% 点间距
\renewcommand*\cftdotsep{0.75}
% 添加第 7 级标题目录项
\newcommand*\l@subsubparagraph{\@dottedtocline{6}{14em}{7em}}
\newcommand{\toclevel@subsubparagraph}{6}
% 给章加点
\renewcommand{\cftchapleader}{\cftdotfill{\cftdotsep}}
% 目录字体
\renewcommand{\cftchapfont}{}
\renewcommand{\cftchappagefont}{}
% 取消点与页码间的距离
\renewcommand{\cftchapfillnum}[1]{%
  {\cftchapleader}\nobreak
  {\cftchappagefont #1}\cftchapafterpnum\par
}
\renewcommand{\cftsecfillnum}[1]{%
  {\cftsecleader}\nobreak
  {\cftsecpagefont #1}\cftsecafterpnum\par
}
\renewcommand{\cftsubsecfillnum}[1]{%
  {\cftsubsecleader}\nobreak
  {\cftsubsecpagefont #1}\cftsubsecafterpnum\par
}

\setlength{\cftbeforechapskip}{4pt}
\setlength{\cftbeforesecskip}{4pt}
\setlength{\cftbeforesubsecskip}{4pt}

% 加宽章号宽度至 1.6em，避免第 10 章及以上碰撞
\cftsetindents{chap}{0em}{1.6em}
\cftsetindents{sec}{1em}{1.8em}
\cftsetindents{subsec}{2em}{2.6em}
\cftsetindents{subsubsec}{3em}{3.4em}

\renewcommand\contentsname{目~~~~录}
\newcommand\tableofchinesecontents{%
  \if@twocolumn
    \@restonecoltrue\onecolumn
  \else
    \@restonecolfalse
  \fi
  \chapter*{%
    \contentsname
    \vspace{2.4mm}%
    \@mkboth{\MakeUppercase\contentsname}{\MakeUppercase\contentsname}%
  }%
  \pdfbookmark{目~~~~录}{CONTENTS-zh}%
  \edef\xjtu@savedtocdepth{\arabic{tocdepth}}%
  \@starttoc{toc}%
  \setcounter{tocdepth}{\xjtu@savedtocdepth}%
  \if@restonecol\twocolumn\fi
  \ifthesis@plgck\else
    \vspace{\cftbeforechapskip}%
    \noindent 声明%
  \fi
}

\newcommand\engcontentsname{CONTENTS}
\newcommand\tableofengcontents{%
  \if@twocolumn
    \@restonecoltrue\onecolumn
  \else
    \@restonecolfalse
  \fi
  \chapter*{%
    \engcontentsname
    \vspace{1.4mm}%
    \@mkboth{\MakeUppercase\engcontentsname}{\MakeUppercase\engcontentsname}%
  }%
  \pdfbookmark{\engcontentsname}{\engcontentsname}%
  \@starttoc{toe}%
  \if@restonecol\twocolumn\fi
  \ifthesis@plgck\else
    \vspace{\cftbeforechapskip}%
    \noindent Declarations%
  \fi
}
\newcommand\addengcontents[2]{%
  \addcontentsline{toe}{#1}{\protect\numberline{\csname the#1\endcsname}#2}%
}
\newcommand\addchscontents[2]{%
  \addcontentsline{toc}{#1}{\protect\numberline{\csname the#1\endcsname}#2}%
}

\renewcommand{\thesistableofcontens}{%
  \unless\if@partsw
  \fancyfoot[LE,RO]{\fontsize{9pt}{10.8pt}\selectfont\Roman{page}}%
  \begin{spacing}{1}%
    \tableofchinesecontents
    \clearpage
    \tableofengcontents
    \cleardoublepage
  \end{spacing}%
  \fi
}

\def\temp{\relax}
\let\temp\addcontentsline
\gdef\addcontentsline{\phantomsection\temp}
\gdef\hitempty{}


%%% Major Symbols Table (Pure LaTeX3, ZERO xindy dependency) %%%
%%% 主要符号表（纯 LaTeX3 排序与 longtable 渲染，无需 xindy，严格四段排序 + 缩进 1 字符） %%%
\ExplSyntaxOn
\seq_new:N \g_xjtu_sym_grp_i_seq    % 1: Latin Upper (A-Z)
\seq_new:N \g_xjtu_sym_grp_ii_seq   % 2: Latin Lower (a-z)
\seq_new:N \g_xjtu_sym_grp_iii_seq  % 3: Greek Upper (Α-Ω)
\seq_new:N \g_xjtu_sym_grp_iv_seq   % 4: Greek Lower (α-ω)
\seq_new:N \g_xjtu_sym_grp_v_seq    % 5: Acronyms / Abbreviations

\prop_new:N \g_xjtu_gls_short_prop
\prop_new:N \g_xjtu_gls_long_prop
\prop_new:N \g_xjtu_gls_name_prop
\tl_new:N \l_xjtu_sym_table_tl
\str_new:N \l_xjtu_sym_key_str

% Unicode 码点顺序与希腊字母表一致。只查首个控制词，不展开数学排版命令。
\prop_const_from_keyval:Nn \c_xjtu_greek_prop
  {
    Alpha=Α,Beta=Β,Gamma=Γ,Delta=Δ,Epsilon=Ε,Zeta=Ζ,Eta=Η,Theta=Θ,
    Iota=Ι,Kappa=Κ,Lambda=Λ,Mu=Μ,Nu=Ν,Xi=Ξ,Omicron=Ο,Pi=Π,
    Rho=Ρ,Sigma=Σ,Tau=Τ,Upsilon=Υ,Phi=Φ,Chi=Χ,Psi=Ψ,Omega=Ω,
    alpha=α,beta=β,gamma=γ,delta=δ,epsilon=ε,zeta=ζ,eta=η,theta=θ,
    iota=ι,kappa=κ,lambda=λ,mu=μ,nu=ν,xi=ξ,omicron=ο,pi=π,
    rho=ρ,sigma=σ,tau=τ,upsilon=υ,phi=φ,chi=χ,psi=ψ,omega=ω,
    varepsilon=ε,vartheta=θ,varkappa=κ,varpi=π,varrho=ρ,varsigma=σ,varphi=φ
  }
\seq_new:N \l_xjtu_sym_parts_seq
\cs_new_protected:Npn \xjtu_sym_normalize_key:Nn #1 #2
  {
    \str_set:Nn #1 { #2 }
    \str_remove_all:Nn #1 { $ }
    \str_remove_all:Nn #1 { \ensuremath }
    \exp_args:NNV \str_remove_all:Nn #1 \c_left_brace_str
    \exp_args:NNV \str_remove_all:Nn #1 \c_right_brace_str
    \str_if_eq:eeT { \str_head:N #1 } { \c_backslash_str }
      {
        \seq_set_split:NnV \l_xjtu_sym_parts_seq { ~ } #1
        \seq_pop_left:NN \l_xjtu_sym_parts_seq \l_tmpa_tl
        \tl_set:Nx \l_tmpa_tl { \str_tail:N \l_tmpa_tl }
        \prop_get:NVNT \c_xjtu_greek_prop \l_tmpa_tl \l_tmpb_tl
          { \str_set:Nx #1 { \l_tmpb_tl \seq_use:Nn \l_xjtu_sym_parts_seq {} } }
      }
    \str_remove_all:Nn #1 { ~ }
  }
\cs_generate_variant:Nn \xjtu_sym_normalize_key:Nn { NV }

\cs_new:Npn \xjtu_sym_key_of:nnn #1#2#3 { #1 }

\cs_new:Npn \xjtu_sym_str_gt:nnTF #1#2#3#4
  {
    \str_compare:nNnTF { #1 } > { #2 } { #3 } { #4 }
  }
\cs_generate_variant:Nn \xjtu_sym_str_gt:nnTF { ee }

\cs_new_protected:Npn \xjtu_sym_sort_seq:N #1
  {
    \seq_sort:Nn #1
      {
        \xjtu_sym_str_gt:eeTF
          { \xjtu_sym_key_of:nnn ##1 }
          { \xjtu_sym_key_of:nnn ##2 }
          { \sort_return_swapped: }
          { \sort_return_same: }
      }
  }

\cs_new_protected:Npn \xjtu_sym_push:nnnn #1#2#3#4
  {
    % #1=group (1..5 or name), #2=sortkey, #3=symbol, #4=desc
    \str_case:nnF { #1 }
      {
        { 1 }           { \seq_gput_right:Nn \g_xjtu_sym_grp_i_seq   { {#2}{#3}{#4} } }
        { latin-upper } { \seq_gput_right:Nn \g_xjtu_sym_grp_i_seq   { {#2}{#3}{#4} } }
        { 2 }           { \seq_gput_right:Nn \g_xjtu_sym_grp_ii_seq  { {#2}{#3}{#4} } }
        { latin-lower } { \seq_gput_right:Nn \g_xjtu_sym_grp_ii_seq  { {#2}{#3}{#4} } }
        { 3 }           { \seq_gput_right:Nn \g_xjtu_sym_grp_iii_seq { {#2}{#3}{#4} } }
        { greek-upper } { \seq_gput_right:Nn \g_xjtu_sym_grp_iii_seq { {#2}{#3}{#4} } }
        { 4 }           { \seq_gput_right:Nn \g_xjtu_sym_grp_iv_seq  { {#2}{#3}{#4} } }
        { greek-lower } { \seq_gput_right:Nn \g_xjtu_sym_grp_iv_seq  { {#2}{#3}{#4} } }
        { 5 }           { \seq_gput_right:Nn \g_xjtu_sym_grp_v_seq   { {#2}{#3}{#4} } }
        { acronym }     { \seq_gput_right:Nn \g_xjtu_sym_grp_v_seq   { {#2}{#3}{#4} } }
      }
      {
        \seq_gput_right:Nn \g_xjtu_sym_grp_i_seq { {#2}{#3}{#4} }
      }
  }
\cs_generate_variant:Nn \xjtu_sym_push:nnnn { nVnn, VVVV, nVnV }

% 推荐新接口：\addsymbol[<group>]{<symbol>}{<description>}[<optional sortkey>]
% <group>: 1=拉丁大写, 2=拉丁小写, 3=希腊大写, 4=希腊小写, 5=缩略词
\NewDocumentCommand \addsymbol { O{1} m m o }
  {
    \IfNoValueTF { #4 }
      { \xjtu_sym_normalize_key:Nn \l_xjtu_sym_key_str { #2 } }
      { \xjtu_sym_normalize_key:Nn \l_xjtu_sym_key_str { #4 } }
    \xjtu_sym_push:nVnn { #1 } \l_xjtu_sym_key_str { #2 } { #3 }
  }

% 向后兼容 glossaries 常用宏：\newglossaryentry, \newacronym, \gls, \glsentryshort, \glsentrylong
\keys_define:nn { xjtu / glossary }
  {
    name        .tl_set:N = \l_xjtu_gls_name_tl,
    description .tl_set:N = \l_xjtu_gls_desc_tl,
    sort        .tl_set:N = \l_xjtu_gls_sort_tl,
    group       .tl_set:N = \l_xjtu_gls_group_tl,
    plural      .tl_set:N = \l_xjtu_gls_plural_tl,
    unknown     .code:n   = {},
  }

\NewDocumentCommand \newglossaryentry { m m }
  {
    \tl_clear:N \l_xjtu_gls_name_tl
    \tl_clear:N \l_xjtu_gls_desc_tl
    \tl_clear:N \l_xjtu_gls_sort_tl
    \tl_clear:N \l_xjtu_gls_group_tl
    \keys_set:nn { xjtu / glossary } { #2 }
    \prop_gput:NnV \g_xjtu_gls_name_prop { #1 } \l_xjtu_gls_name_tl
    \xjtu_sym_normalize_key:NV \l_xjtu_sym_key_str \l_xjtu_gls_name_tl
    \tl_if_empty:NT \l_xjtu_gls_group_tl
      {
        % 分组依据符号本身，显式 sort 仅控制组内顺序。
        \tl_set:Nn \l_xjtu_gls_group_tl { 1 }
        \exp_args:NnV \regex_match:nnT { ^[a-z] } \l_xjtu_sym_key_str
          { \tl_set:Nn \l_xjtu_gls_group_tl { 2 } }
        \exp_args:NnV \regex_match:nnT { ^[Α-Ω] } \l_xjtu_sym_key_str
          { \tl_set:Nn \l_xjtu_gls_group_tl { 3 } }
        \exp_args:NnV \regex_match:nnT { ^[α-ω] } \l_xjtu_sym_key_str
          { \tl_set:Nn \l_xjtu_gls_group_tl { 4 } }
      }
    \tl_if_empty:NF \l_xjtu_gls_sort_tl
      { \xjtu_sym_normalize_key:NV \l_xjtu_sym_key_str \l_xjtu_gls_sort_tl }
    \xjtu_sym_push:VVVV \l_xjtu_gls_group_tl \l_xjtu_sym_key_str \l_xjtu_gls_name_tl \l_xjtu_gls_desc_tl
  }

\keys_define:nn { xjtu / acronym }
  {
    description .tl_set:N = \l_xjtu_acr_desc_tl,
    unknown     .code:n   = {},
  }

\NewDocumentCommand \newacronym { O{} m m m }
  {
    \tl_clear:N \l_xjtu_acr_desc_tl
    \keys_set:nn { xjtu / acronym } { #1 }
    \prop_gput:Nnn \g_xjtu_gls_short_prop { #2 } { #3 }
    \prop_gput:Nnn \g_xjtu_gls_long_prop  { #2 } { #4 }
    \prop_gput:Nnn \g_xjtu_gls_name_prop  { #2 } { #3 }
    \tl_if_empty:NTF \l_xjtu_acr_desc_tl
      { \tl_set:Nn \l_tmpa_tl { #4 } }
      {
        \tl_set:Nn \l_tmpa_tl { #4， }
        \tl_put_right:NV \l_tmpa_tl \l_xjtu_acr_desc_tl
      }
    \str_set:Nn \l_xjtu_sym_key_str { #3 }
    \xjtu_sym_push:nVnV { 5 } \l_xjtu_sym_key_str { #3 } \l_tmpa_tl
  }

\NewDocumentCommand \gls { m }
  {
    \prop_get:NnNTF \g_xjtu_gls_name_prop { #1 } \l_tmpa_tl
      { \tl_use:N \l_tmpa_tl }
      { #1 }
  }
\NewDocumentCommand \glsentryshort { m }
  {
    \prop_get:NnNTF \g_xjtu_gls_short_prop { #1 } \l_tmpa_tl
      { \tl_use:N \l_tmpa_tl }
      { #1 }
  }
\NewDocumentCommand \glsentrylong { m }
  {
    \prop_get:NnNTF \g_xjtu_gls_long_prop { #1 } \l_tmpa_tl
      { \tl_use:N \l_tmpa_tl }
      { #1 }
  }
\providecommand{\makeglossaries}{}
\providecommand{\glsaddall}{}

\cs_new_protected:Npn \xjtu_sym_append_row:nnn #1#2#3
  {
    \tl_put_right:Nn \l_xjtu_sym_table_tl { #2 & #3 \\ }
  }

\cs_new_protected:Npn \xjtu_sym_emit_group:N #1
  {
    \seq_if_empty:NF #1
      {
        \xjtu_sym_sort_seq:N #1
        \seq_map_inline:Nn #1 { \xjtu_sym_append_row:nnn ##1 }
      }
  }

\NewDocumentCommand \xjtuprintsymbols {}
  {
    \bool_set_false:N \l_tmpa_bool
    \seq_if_empty:NF \g_xjtu_sym_grp_i_seq   { \bool_set_true:N \l_tmpa_bool }
    \seq_if_empty:NF \g_xjtu_sym_grp_ii_seq  { \bool_set_true:N \l_tmpa_bool }
    \seq_if_empty:NF \g_xjtu_sym_grp_iii_seq { \bool_set_true:N \l_tmpa_bool }
    \seq_if_empty:NF \g_xjtu_sym_grp_iv_seq  { \bool_set_true:N \l_tmpa_bool }
    \seq_if_empty:NF \g_xjtu_sym_grp_v_seq   { \bool_set_true:N \l_tmpa_bool }
    \bool_if:NT \l_tmpa_bool
      {
        \tl_set:Nn \l_xjtu_sym_table_tl
          {
            \begingroup
            \xiaosi
            \renewcommand{\arraystretch}{1.25}
            \setlength{\LTleft}{0pt}
            \setlength{\LTright}{0pt}
            \setlength{\LTpre}{0pt}
            \setlength{\LTpost}{0pt}
            \begin{longtable}{@{\hspace{1em}}p{0.20\textwidth}@{\hspace{0.5em}}p{\dimexpr\textwidth-1.5em-0.20\textwidth\relax}@{}}
          }
        \xjtu_sym_emit_group:N \g_xjtu_sym_grp_i_seq
        \xjtu_sym_emit_group:N \g_xjtu_sym_grp_ii_seq
        \xjtu_sym_emit_group:N \g_xjtu_sym_grp_iii_seq
        \xjtu_sym_emit_group:N \g_xjtu_sym_grp_iv_seq
        \xjtu_sym_emit_group:N \g_xjtu_sym_grp_v_seq
        \tl_put_right:Nn \l_xjtu_sym_table_tl { \end{longtable}\endgroup }
        \tl_use:N \l_xjtu_sym_table_tl
      }
  }
\ExplSyntaxOff

\newcommand{\thesisglossarylist}{%
  \unless\if@partsw
  \newcommand{\glsmark}{主要符号表}%
  \pdfbookmark{\glsmark}{Glossary}%
  \fancyfoot[LE,RO]{\fontsize{9pt}{10.8pt}\selectfont\Roman{page}}%
  \chapter*{\glsmark}%
  \markboth{\glsmark}{\glsmark}%
  \hypersetup{bookmarksdepth=-2}%
  \addcontentsline{toc}{chapter}{主要符号表}%
  \addcontentsline{toe}{chapter}{Glossary}%
  \hypersetup{bookmarksdepth=2}%
  \xjtuprintsymbols
  \cleardoublepage
  \fi
}

\IfFileExists{Main_Miscellaneous/glossary.tex}{%
  \input{Main_Miscellaneous/glossary.tex}%
}{}


%%% Bilingual Chapter / Section / Subsection %%%
%%% 双语标题命令 %%%
\newcommand{\itemi}{}

\newcommand{\xchapter}[2]{%
  \renewcommand{\itemi}{#1}%
  \ifxjtu@englishbody
    \renewcommand{\itemi}{#2}%
  \fi
  \stoptocwriting
  \chapter{\itemi}%
  \resumetocwriting
  \addchscontents{chapter}{#1}%
  \addengcontents{chapter}{#2}%
  \pdfbookmark[0]{\thechapter~~\itemi}{\thechapter #2}%
}

\newcommand{\xsection}[2]{%
  \renewcommand{\itemi}{#1}%
  \ifxjtu@englishbody
    \renewcommand{\itemi}{#2}%
  \fi
  \stoptocwriting
  \section{\itemi}%
  \resumetocwriting
  \addchscontents{section}{#1}%
  \addengcontents{section}{#2}%
  \pdfbookmark[1]{\thesection~~\itemi}{\thesection #2}%
}

\newcommand{\xsubsection}[2]{%
  \renewcommand{\itemi}{#1}%
  \ifxjtu@englishbody
    \renewcommand{\itemi}{#2}%
  \fi
  \stoptocwriting
  \subsection{\itemi}%
  \resumetocwriting
  \addchscontents{subsection}{#1}%
  \addengcontents{subsection}{#2}%
  \pdfbookmark[2]{\thesubsection~~\itemi}{\thesubsection #2}%
}


%%% Body %%%
%%% 正文部分 %%%
\ExplSyntaxOn
\RenewDocumentCommand {\thesisbody} { m } {
  \thesisbodybegin
  \clist_map_inline:nn { #1 } { \input{##1} }
  \thesisbodyend
}
\ExplSyntaxOff

\renewcommand{\thesisbodybegin}{%
  \ifthesis@english\xjtu@englishbodytrue\fi
  \setcounter{page}{1}%
  \pagenumbering{arabic}%
  \fancyfoot[LE,RO]{\fontsize{9pt}{10.8pt}\selectfont\arabic{page}}%
  \pagestyle{fancy}%
  \renewcommand{\chaptermark}[1]{\markboth{{\thechapter}\hspace{0.5em}##1}{}}%
  \hypersetup{bookmarksdepth=-2}%
}

\renewcommand{\thesisbodyend}{%
  \pagecheck
  \ifxjtu@englishbody\xjtu@chineserefs\fi
  \xjtu@englishbodyfalse
  \renewcommand{\chaptermark}[1]{\markboth{##1}{}}%
  \hypersetup{bookmarksdepth=2}%
}


%%% acknowledgement %%%
%%% 致谢 %%%
\renewcommand{\thesisacknowledegment}{%
  \unless\if@partsw
  \renewcommand{\thechapter}{}%
  \begin{acknowledgement}
  \ifthesis@blind\else
    \input{Main_Miscellaneous/acknowledegment}%
  \fi
  \end{acknowledgement}
  \pagecheck
  \fi
}

\newenvironment{acknowledgement}{%
  \newcommand{\thesisacknowledgementstitle}{致~~~~谢}%
  \pdfbookmark{\thesisacknowledgementstitle}{Acknowledgements}%
  \hypersetup{bookmarksdepth=-2}%
  \addcontentsline{toc}{chapter}{致谢}%
  \addcontentsline{toe}{chapter}{Acknowledgements}%
  \hypersetup{bookmarksdepth=2}%
  \chapter*{\thesisacknowledgementstitle}%
  \chaptermark{\thesisacknowledgementstitle}%
}{}


%%% bibliography %%%
%%% 参考文献（GB/T 7714-2015：中文条目全角标点、英文条目半角标点；主文献使用默认 refsection 0 免 defernumbers 额外遍次） %%%
\RequirePackage[
  hyperref=true,
  backend=biber,
  style=gb7714-2015,
  gbalign=left,
  gbpub=false,
  gbnamefmt=lowercase,
]{biblatex}

% 清理 Zotero/EndNote 导出的大体积非排版字段，显著缩小 .bbl 体积与解析时间
\DeclareSourcemap{
  \maps[datatype=bibtex]{
    \map{
      \step[fieldset=abstract, null]
      \step[fieldset=file, null]
      \step[fieldset=annotation, null]
      \step[fieldset=review, null]
    }
  }
}

% 防止 biblatex 内部临时计数器污染 \include 章节的 .aux checkpoint（避免 latexmk 误触发多余第 4 遍）
\AddToHook{include/end}{%
  \ifcsname c@cbx@tempcnta\endcsname\setcounter{cbx@tempcnta}{0}\fi
  \ifcsname c@cbx@tempcntb\endcsname\setcounter{cbx@tempcntb}{0}\fi
  \ifcsname c@cbx@tempcntc\endcsname\setcounter{cbx@tempcntc}{0}\fi
}

% logreq 在写 \jobname.run.xml 前默认先 \openin 检查旧文件，会在 -recorder(.fls) 中留下伪 INPUT 依赖，
% 导致 Pass 3 将 active="1" 置为 "0" 后 latexmk 误判输入变化而白跑 Pass 4。直接覆写即可保留完整 run.xml 并消除多余遍次。
\AtBeginDocument{%
  \ifcsname lrq@writeout\endcsname
    \def\lrq@writeout{%
      \begingroup
      \lrq@xml@setup
      \immediate\openout\@mainaux\@reqoutput\relax
      \immediate\write\@mainaux{\lrq@hook@data}%
      \immediate\closeout\@mainaux
      \endgroup
    }%
  \fi
}

\renewcommand{\bibfont}{\zihao{5}}
\setlength{\bibitemsep}{0ex}
\setlength{\bibnamesep}{0ex}
\setlength{\bibinitsep}{0ex}

% 中文条目全角标点 / 英文条目半角标点自适应规则
\newcommand{\xjtu@bibcomma}{\iffieldequalstr{userd}{chinese}{，}{\addcomma\space}}
\newcommand{\xjtu@bibperiod}{\iffieldequalstr{userd}{chinese}{．}{\addperiod\space}}
\newcommand{\xjtu@bibcolon}{\iffieldequalstr{userd}{chinese}{：}{\addcolon\space}}
\newcommand{\xjtu@bibpagescolon}{\iffieldequalstr{userd}{chinese}{：}{\addcolon\addthinspace}}

\renewcommand*{\newunitpunct}{\xjtu@bibperiod}
\renewcommand*{\labelnamepunct}{\xjtu@bibperiod}
\renewcommand*{\finentrypunct}{\iffieldequalstr{userd}{chinese}{．}{\addperiod}}
\renewcommand*{\subtitlepunct}{\xjtu@bibcolon}
\renewcommand*{\bibpagespunct}{\xjtu@bibpagescolon}
\renewcommand*{\publocpunct}{\xjtu@bibcolon}
\renewcommand*{\pubdatadelim}{\setunit*{\xjtu@bibcomma}}
\renewcommand*{\locnopubdelim}{\setunit*{\xjtu@bibcomma}}

\DeclareFieldFormat{title}{#1\iffieldequalstr{userd}{chinese}{}{\adddot\addthinspace}}
\DeclareFieldFormat[article,patent,thesis,unpublished]{title}{#1\iffieldequalstr{userd}{chinese}{}{\adddot\addthinspace}}

\DeclareDelimFormat[bib,biblist]{multinamedelim}{\iffieldequalstr{userd}{chinese}{，}{\addcomma\space}}
\DeclareDelimFormat[bib,biblist]{andothersdelim}{\iffieldequalstr{userd}{chinese}{，}{\addcomma\space}}
\DeclareDelimFormat[bib,biblist]{finalnamedelim}{\iffieldequalstr{userd}{chinese}{，}{\addcomma\space}}

\renewbibmacro*{journal+issuetitle}{\bibpubfont%
  \usebibmacro{journal}%
  \iffieldundef{journaltitle}{}{\setunit*{\xjtu@bibcomma}}%
  \iffieldundef{series}{}{%
    \newunit
    \printfield{series}%
    \setunit{\addspace}%
  }%
  \printtext{\usebibmacro{issue+date}}%
  \iffieldundef{volume}{}{\setunit*{\xjtu@bibcomma}}%
  \usebibmacro{issue}%
  \usebibmacro{volume+number+eid}%
}

\newif\ifxjtu@achievements
\AtEveryBibitem{%
  \ifxjtu@achievements
    \iffieldequalstr{pubstate}{published}{\clearfield{pubstate}}{}%
  \fi
  \iffieldequalstr{userd}{chinese}{%
    \def\gbleftbracket{［}%
    \def\gbrightbracket{］\nobreak}%
    \def\CharParenLeft{（}%
    \def\CharParenRight{）}%
  }{%
    \def\gbleftbracket{[}%
    \def\gbrightbracket{]}%
    \def\CharParenLeft{(}%
    \def\CharParenRight{)}%
  }%
}

\newcommand{\addreferenceresource}[1]{%
  \addbibresource{#1.bib}%
}

\newcommand{\thesisbibname}{}
\RenewDocumentCommand {\thesisbibliography} { o } {%
  \unless\if@partsw
  \renewcommand{\thesisbibname}{参考文献}%
  \pdfbookmark{\thesisbibname}{References}%
  \hypersetup{bookmarksdepth=-2}%
  \addcontentsline{toc}{chapter}{参考文献}%
  \addcontentsline{toe}{chapter}{References}%
  \hypersetup{bookmarksdepth=2}%
  \printbibliography[heading=bibliography,title=\thesisbibname]%
  \pagecheck
  \IfNoValueTF {#1} {}{%
    \newpage
    \edef\hmm{\pdfpagewidth=\the\pdfpagewidth \pdfpageheight=\the\pdfpageheight\relax}%
    \pdfpagewidth=80cm
    \pdfpageheight=130cm
    \newgeometry{top=1in,left=1in,textwidth=70cm,textheight=120cm}%
    \printbibliography[heading=bibliography,title=\thesisbibname]%
    \restoregeometry
    \hmm
  }%
  \fi
}


%%% Appendix %%%
%%% 附录（统一宋体小节标题、「附录A-1」图表公式编号与官方「附  录」页眉） %%%
\RequirePackage{appendix}

\newcommand{\stoptocwriting}{%
  \addtocontents{toc}{\protect\setcounter{tocdepth}{-5}}}
\newcommand{\resumetocwriting}{%
  \addtocontents{toc}{\protect\setcounter{tocdepth}{\arabic{tocdepth}}}}

\ExplSyntaxOn
\int_new:N \l_xjtu_app_count_int
\str_new:N \l_xjtu_app_eng_str

\RenewDocumentCommand {\thesisappendix} { m } {
  \unless\if@partsw
  \seq_set_split:Nnn \l_tmpa_seq { , } { #1 }
  \int_set:Nn \l_xjtu_app_count_int { \seq_count:N \l_tmpa_seq }
  \int_compare:nNnTF {\l_xjtu_app_count_int} < {2}
    {\str_set:Nn \l_xjtu_app_eng_str {Appendix}}
    {\str_set:Nn \l_xjtu_app_eng_str {Appendices}}

  \use:n {
    \newcommand{\appdname}{附录}
    \newcommand{\appdhead}{附~~~~录}
    \pdfbookmark{\appdname}{Appendix}
    \renewcommand{\chaptermark}[1]{\markboth{\appdhead}{}}

    \titleformat{\chapter}[block]
      {\centering\fontsize{16pt}{16pt}\selectfont\thispagestyle{fancy}}{\appdname\Alph{chapter}}{1em}{}
    \titleformat{\section}[block]
      {\fontsize{15pt}{15pt}\selectfont}{\Alph{chapter}.\arabic{section}}{3pt}{}
    \titleformat{\subsection}[block]
      {\fontsize{14pt}{14pt}\selectfont}{\Alph{chapter}.\arabic{section}.\arabic{subsection}}{3pt}{}

    \renewcommand{\thetable}{附录\Alph{chapter}-\arabic{table}}
    \renewcommand{\theequation}{附录\Alph{chapter}-\arabic{equation}}
    \renewcommand{\thefigure}{附录\Alph{chapter}-\arabic{figure}}
    \renewcommand{\thelstlisting}{附录\Alph{chapter}-\arabic{lstlisting}}
    \renewcommand{\thealgorithm}{附录\Alph{chapter}-\arabic{algorithm}}

    \appendix
    \renewcommand{\thechapter}{\appdname\Alph{chapter}}
    \hypersetup{bookmarksdepth=-2}
    \addcontentsline{toc}{chapter}{附录}
    \addcontentsline{toe}{chapter}{\l_xjtu_app_eng_str}
    \stoptocwriting
  }

  \seq_map_variable:NNn \l_tmpa_seq \i {\use:nn { \input } { { \i } }}

  \use:n {
    % 恢复目录深度的写入需随附录末页一起输出，查重稿可能没有后续页面。
    \resumetocwriting
    \pagecheck
    \renewcommand{\theequation}{\arabic{equation}}
    \renewcommand{\thechapter}{}
    \renewcommand{\chaptermark}[1]{\markboth{##1}{}}
    \restoreapp
    \titleformat{\chapter}[block]
      {\centering\fontsize{16pt}{16pt}\selectfont\thispagestyle{fancy}}{}{1em}{}
    \hypersetup{bookmarksdepth=2}
  }
  \fi
}
\ExplSyntaxOff


%%% Achievement %%%
%%% 攻读学位期间取得的研究成果（独立 refsection 载入成果 bib，不污染主参考文献编号） %%%
\newenvironment{achievelist}{%
  \wuhao\selectfont
  \begin{enumerate}[label={[\arabic*]},itemsep=1ex,align=left]
}{\end{enumerate}}

\newcommand{\xjtu@achbib}{}
\newcommand{\addachivementresource}[1]{%
  \renewcommand{\xjtu@achbib}{#1.bib}%
}

% 加粗标注指定作者
\renewcommand*{\mkbibnamegiven}[1]{\ifitemannotation{highlight}{\textbf{#1}}{#1}}
\renewcommand*{\mkbibnamefamily}[1]{\ifitemannotation{highlight}{\textbf{#1}}{#1}}

% 独立的盲审列表只渲染白名单字段，既不调用完整著录驱动，也不暴露引用键。
\ifthesis@blind
  \DeclareBiblistFilter{xjtublind}{\filter[type=field,filter=journaltitle]}
  \defbibcheck{xjtublind}{%
    \ifentrytype{article}{}{\skipentry}%
    \iffieldundef{title}{\skipentry}{}%
    \iffieldequalstr{pubstate}{published}{}{\skipentry}%
  }
  \defbibenvironment{xjtublind}{\begin{achievelist}}{\end{achievelist}}{\item}
  \DeclareFieldFormat{xjtublind}{#1}
  \DeclareBibliographyDriver{xjtublind}{%
    \printfield[xjtublind]{title}%
    \setunit{\xjtu@bibperiod}%
    \printfield[xjtublind]{journaltitle}%
    \finentry
  }
\fi

\RenewDocumentCommand {\thesisachivements} { o } {%
  \ifthesis@plgck\else
  \unless\if@partsw
    \renewcommand{\thesisbibname}{攻读学位期间取得的研究成果}%
    \pagecheck
    \pdfbookmark{\thesisbibname}{Achievements}%
    \hypersetup{bookmarksdepth=-2}%
    \chapter*{\thesisbibname}%
    \chaptermark{\thesisbibname}%
    \addcontentsline{toc}{chapter}{攻读学位期间取得的研究成果}%
    \addcontentsline{toe}{chapter}{Achievements}%
    \hypersetup{bookmarksdepth=2}%
    \IfNoValueTF{#1}{%
      \ifthesis@blind
        \InputIfFileExists{Main_Miscellaneous/achievement_blind.tex}{}{%
          \ClassWarning{XJTU-thesis}{Missing achievement_blind.tex. Blind list left empty}%
        }%
      \else
        \input{Main_Miscellaneous/achievement.tex}%
      \fi
    }{%
      \begin{refsection}[\xjtu@achbib]
        \nocite{*}%
        \ifthesis@blind
          \printbiblist[heading=none]{xjtublind}%
        \else
          \xjtu@achievementstrue
          \printbibliography[heading=none]%
        \fi
      \end{refsection}%
    }%
    \pagecheck
  \fi
  \fi
}


%%% Decision %%%
%%% 答辩委员会会议决议（与正文行距保持统一） %%%
\ifthesis@plgck\else
\renewcommand{\thesisdecision}{%
  \unless\if@partsw
  \newcommand{\thesisdecisiontitle}{答辩委员会会议决议}%
  \pdfbookmark{\thesisdecisiontitle}{Decision of Defense Committee}%
  \hypersetup{bookmarksdepth=-2}%
  \addcontentsline{toc}{chapter}{答辩委员会会议决议}%
  \addcontentsline{toe}{chapter}{Decision of Defense Committee}%
  \hypersetup{bookmarksdepth=2}%
  \chapter*{\sanhao \thesisdecisiontitle}%
  \chaptermark{\thesisdecisiontitle}%
  \fancyhead[CO]{\fontsize{10.5pt}{12.6pt}\selectfont 答辩委员会决议}%
  \ifthesis@blind\else
    \input{Main_Miscellaneous/decision.tex}%
  \fi
  \pagecheck
  \fancyhead[CO]{\fontsize{10.5pt}{12.6pt}\selectfont\nouppercase\leftmark}%
  \fi
}
\fi


%%% General Reviewers List %%%
%%% 常规评阅人名单（原生 tabularx 实现；盲审模式下仅保留标题，严格隐去人数与名单） %%%
\ExplSyntaxOn
\seq_new:N \g_general_reviewer_seq
\seq_clear:N \g_general_reviewer_seq
\tl_new:N \g_gr_tabular_tl

\NewDocumentCommand \addgeneralreviewer {m}{
  \seq_set_split:Nnn \l_tmpa_seq {,} {#1}
  \clist_set_from_seq:NN \l_tmpb_clist \l_tmpa_seq
  \seq_gput_right:NV \g_general_reviewer_seq \l_tmpb_clist
}

\NewDocumentCommand \genreviewerlist {}{
  \tl_gclear:N \g_gr_tabular_tl
  \tl_gput_right:Nn \g_gr_tabular_tl {%
    \begingroup\xiaosi
    \begin{tabularx}{0.863\textwidth}{@{}>{\hsize=0.75\hsize}Y>{\hsize=0.75\hsize}Y>{\hsize=1.5\hsize}Y@{}}}
  \seq_map_inline:Nn \g_general_reviewer_seq {
    \tl_gput_right:Nx \g_gr_tabular_tl {\clist_item:nn {##1} {2} & \clist_item:nn {##1} {3} & \clist_item:nn {##1} {1} \\}
  }
  \tl_gput_right:Nn \g_gr_tabular_tl {\end{tabularx}\endgroup}
}

\def \generalreviewerlist {\tl_use:N \g_gr_tabular_tl}
\ExplSyntaxOff

\renewcommand{\thesisreviewers}[2]{%
  \ifthesis@plgck\else
  \unless\if@partsw
    \genreviewerlist
    \newcommand{\thesisreviewerlisttitle}{常规评阅人名单}%
    \pdfbookmark{\thesisreviewerlisttitle}{General Reviewers List}%
    \chapter*{\sanhao \thesisreviewerlisttitle}%
    \chaptermark{\thesisreviewerlisttitle}%
    \hypersetup{bookmarksdepth=-2}%
    \addcontentsline{toc}{chapter}{常规评阅人名单}%
    \addcontentsline{toe}{chapter}{General Reviewers List}%
    \hypersetup{bookmarksdepth=2}%
    \ifthesis@blind\else
      本学位论文共接受 #1 位专家评阅，其中常规评阅人 #2 名%
      \ifnum#2=0
        。
      \else
        ，名单如下：
      \fi
      \renewcommand{\arraystretch}{1.5}%
      \begin{table}[H]
        \centering
        \generalreviewerlist
      \end{table}
      \renewcommand{\arraystretch}{1}%
      \vfill
    \fi
    \pagecheck
  \fi
  \fi
}


%%% Declarations %%%
%%% 声明页（无页眉页脚，对齐官方 Word 文本与列表缩进） %%%
\newcommand{\signline}[2]{%
  \vspace{#1\baselineskip}%
  \noindent #2（签名）：\hspace{4.5cm}日期：\hspace{1.8cm}年\hspace{0.9cm}月\hspace{0.9cm}日\par
}
\newcommand{\declareline}[2]{%
  \begin{center}
    \vspace*{#1pt}%
    \sanhao #2
  \end{center}
}
\ifthesis@plgck\else
\renewcommand{\thesisdeclarations}{%
  \unless\if@partsw
  \newcommand{\thesisoriginalitytitle}{声明}%
  \pdfbookmark{\thesisoriginalitytitle}{Declarations}%
  \thispagestyle{empty}%

  \declareline{0}{学位论文独创性声明（1）}

  本人声明：所呈交的学位论文系在导师指导下本人独立完成的研究成果。文中依法引用他人的成果，均已做出明确标注或得到许可。论文内容未包含法律意义上已属于他人的任何形式的研究成果，也不包含本人已用于其他学位申请的论文或成果。

  本人如违反上述声明，愿意承担以下责任和后果：
  \begin{enumerate}[leftmargin=0pt, itemindent=3.2em]
  \item 交回学校授予的学位证书；
  \item 学校可在相关媒体上对作者本人的行为进行通报；
  \item 本人按照学校规定的方式，对因不当取得学位给学校造成的名誉损害，进行公开道歉。
  \item 本人负责因论文成果不实产生的法律纠纷。
  \end{enumerate}

  \signline{0.5}{论文作者}

  \declareline{4}{学位论文独创性声明（2）}

  本人声明：研究生所提交的本篇学位论文已经本人审阅，确系在本人指导下由该生独立完成的研究成果。

  本人如违反上述声明，愿意承担以下责任和后果：
  \begin{enumerate}[leftmargin=0pt, itemindent=3.2em]
  \item 学校可在相关媒体上对本人的失察行为进行通报；
  \item 本人按照学校规定的方式，对因失察给学校造成的名誉损害，进行公开道歉。
  \item 本人接受学校按照有关规定做出的任何处理。
  \end{enumerate}

  \signline{0.5}{指导教师}

  \declareline{4}{学位论文知识产权权属声明}

  我们声明，我们提交的学位论文及相关的职务作品，知识产权归属学校。学校享有以任何方式发表、复制、公开阅览、借阅以及申请专利等权利。学位论文作者离校后，或学位论文导师因故离校后，发表或使用学位论文或与该论文直接相关的学术论文或成果时，署名单位仍然为西安交通大学。

  \signline{0.5}{论文作者}

  \signline{0.1}{指导教师}

  \vspace{0.6\baselineskip}

  \noindent （本声明的版权归西安交通大学所有，未经许可，任何单位及任何个人不得擅自使用）
  \clearpage
  \fi
}
\fi

\makeatother

% EOF: XJTU-thesis.cls
