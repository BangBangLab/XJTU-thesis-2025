"""Compile scratch copies and check the actual pages, links and font sizes.

Run with Python 3.10+, PyMuPDF, latexmk, Biber and XeLaTeX or BangTex.
"""

import argparse
import re
import shutil
import subprocess
import tempfile
from pathlib import Path

import fitz


ROOT = Path(__file__).resolve().parents[1]
ACHIEVEMENTS = "攻读学位期间取得的研究成果"
PROBE = r"""
\newglossaryentry{b}{name={$b$},description={LowerB}}
\newglossaryentry{z}{name={$Z$},description={UpperZ}}
\newglossaryentry{a}{name={\ensuremath{a}},description={LowerA}}
\newglossaryentry{k}{name={$K$},description={KeyD},sort=D,group=1}
\newglossaryentry{d}{name={$D$},description={KeyK},sort=K,group=1}
\newglossaryentry{w}{name={$\omega$},description={OmegaLower}}
\newglossaryentry{g}{name={$\Gamma$},description={GammaUpper}}
\newglossaryentry{al}{name={\ensuremath{\alpha}},description={AlphaLower}}
\newglossaryentry{o}{name={$\Omega$},description={OmegaUpper}}
\newglossaryentry{B}{name={$B$},description={UpperB}}
"""
BODY = r"""
\newcommand{\checkgap}[1]{%
  \ifdim#1=.5\baselineskip\else\errmessage{Incorrect gap: \string#1}\fi}
\checkgap{\intextsep}\checkgap{\textfloatsep}
\begin{equation}
  \checkgap{\abovedisplayskip}\checkgap{\belowdisplayskip}
  \checkgap{\abovedisplayshortskip}\checkgap{\belowdisplayshortskip}
  f(x)=x
\end{equation}
\begin{table}[htbp]\begin{tabular}{c}ProbeFloat\end{tabular}\end{table}
\begin{table}\begin{tabularx}{\linewidth}{Y}ProbeDefault\end{tabularx}\end{table}
\begin{table}[H]\begin{tabular}{c}ProbeFixed\end{tabular}\end{table}
\begin{longtable}{c}ProbeLong\\\end{longtable}
ProbeBody
"""


def prepare(folder, case):
    for name in ("Codes", "Figures", "Main_Spine", "Main_Miscellaneous", "Materials", "References"):
        shutil.copytree(ROOT / name, folder / name, ignore=shutil.ignore_patterns("*.aux"))
    shutil.copy2(ROOT / "XJTU-thesis.cls", folder)
    main = (ROOT / "main.tex").read_text(encoding="utf-8")
    if case == "blind":
        main = main.replace("    master,", "    doctor,english,blind,", 1)
        main = main.replace(r"\degree[A]{硕士}{Master of Engineering}",
                            r"\degree[A]{博士}{Doctor of Philosophy}")
        abstract = folder / "Main_Miscellaneous/abstract_chs.tex"
        text = abstract.read_text(encoding="utf-8").replace(r"% \abstractnontermnote", r"\abstractnontermnote")
        abstract.write_text(text.replace("；负载平衡}", "；负载平衡$^*$}"), encoding="utf-8")
        (folder / "Main_Miscellaneous/glossary.tex").write_text(PROBE, encoding="utf-8")
        with (folder / "Main_Spine/c6.tex").open("a", encoding="utf-8") as chapter:
            chapter.write(BODY)
        bib = folder / "References/achievement.bib"
        data = bib.read_text(encoding="utf-8").replace("  VOLUME = {58},", "  NOTE = {PrivateNote},")
        data = data.replace("@ARTICLE{Meyer2000,", """@article{pending, title={PrivateDraft},
  journal={PrivateJournal}, pubstate={inpress}, year={2025}}
@ARTICLE{Meyer2000,""")
        bib.write_text(data, encoding="utf-8")
    elif case == "manual":
        main = main.replace("    master,", "    master,blind,", 1)
        main = main.replace(r"\thesisachivements[auto]", r"\thesisachivements")
        main = re.sub(r"\\thesisappendix\{[^}]+\}", "", main)
    elif case == "plgck":
        main = main.replace("    master,", "    master,plgck,", 1)
    (folder / "main.tex").write_text(main, encoding="utf-8")


def compile_pdf(folder, engine):
    cmd = ["latexmk", "-xelatex", "-interaction=nonstopmode", "-halt-on-error"]
    if engine == "bangtex":
        cmd += ["-e", '$xelatex = "bangtex %O %S";']
    run = subprocess.run(cmd + ["main.tex"], cwd=folder, stdout=subprocess.PIPE,
                         stderr=subprocess.STDOUT, encoding="utf-8", errors="replace")
    assert run.returncode == 0, run.stdout[-2200:]
    log = (folder / "main.log").read_text(encoding="utf-8", errors="replace")
    issues = [line for line in log.splitlines()
              if re.search(r"Warning:|Overfull|Missing character|^! ", line)]
    assert not issues, issues
    assert "xdvipdfmx:warning:" not in run.stdout
    assert run.stdout.count("of rule 'xelatex'") <= 3, "Unexpected extra typesetting pass"


def check_pdf(folder, case):
    with fitz.open(folder / "main.pdf") as pdf:
        pages = ["".join(page.get_text().split()) for page in pdf]
        bookmarks = {"".join(title.split()): page - 1
                     for level, title, page in pdf.get_toc() if level == 1}
        toc = (folder / "main.toc").read_text(encoding="utf-8")
        assert "绪论" in pages[bookmarks["目录"]]
        if case == "plgck":
            assert ACHIEVEMENTS not in bookmarks and "声明" not in bookmarks
            assert "参考文献" in toc and "附录" in toc
            return

        index = bookmarks[ACHIEVEMENTS]
        results = pages[index]
        assert ACHIEVEMENTS in results
        number = re.search(r"(\d+)$", results).group(1)
        for suffix, label in (("toc", ACHIEVEMENTS), ("toe", "Achievements")):
            contents = (folder / f"main.{suffix}").read_text(encoding="utf-8")
            assert f"{{chapter}}{{{label}}}{{{number}}}" in contents
            assert any(link.get("page") == index and label in page.get_textbox(link["from"])
                       for page in pdf.pages(bookmarks["目录"], bookmarks["主要符号表"])
                       for link in page.get_links()), label

        if case == "normal":
            assert "郑正正" in results and "ObjectOrientedPerl" in results
            assert "published" not in results
            return

        assert not pdf.metadata.get("author")
        for secret in ("郑正正", "白秀秀", "Zhengzheng", "Xiuxiu", "张长长", "E座303室",
                       "Private", "本学位论文共接受", "000350930600051"):
            assert all(secret not in page for page in pages), secret
        assert not re.search(r"2000|2003|2024|SCI|ObjectOrientedPerl|EMNLP|Zheng", results)
        if case == "manual":
            assert "RPJournal" in results and "农业工程学报" in results
            return

        assert "西安交通大学学报" in results and "JournalofLogicProgramming" in results
        assert re.findall(r"\[(\d+)\]", results) == ["1", "2", "3"]
        assert {"致谢", "附录", "答辩委员会会议决议", "常规评阅人名单"} <= bookmarks.keys()
        assert "1Introduction" in bookmarks and "表附录B-1" in pages[index - 1]
        assert any("Theorem1.1(勾股定理)" in page for page in pages)
        assert "定理附录A.1" in pages[index - 2]
        assert "62000000" in pages[6] and "非汉语主题词" not in pages[6]
        assert "关键词：" in pages[7] and "表示非汉语主题词" in pages[7]
        glossary = pages[bookmarks["主要符号表"]]
        expected = "UpperB KeyD KeyK UpperZ LowerA LowerB GammaUpper OmegaUpper AlphaLower OmegaLower"
        positions = [glossary.index(label) for label in expected.split()]
        assert positions == sorted(positions), glossary
        sizes = {span["text"].strip(): span["size"] for page in pdf
                 for block in page.get_text("dict")["blocks"] for line in block.get("lines", [])
                 for span in line["spans"] if "Probe" in span["text"]}
        for name in ("ProbeFloat", "ProbeDefault", "ProbeFixed", "ProbeLong", "ProbeBody"):
            assert abs(sizes[name] - (12 if name == "ProbeBody" else 10.5)) < 0.1, sizes


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--engine", choices=("xelatex", "bangtex"), default="xelatex")
    engine = parser.parse_args().engine
    for case in ("blind", "normal", "manual", "plgck"):
        with tempfile.TemporaryDirectory(prefix="xjtu-test-") as temp:
            folder = Path(temp)
            prepare(folder, case)
            compile_pdf(folder, engine)
            check_pdf(folder, case)
            print(f"{engine} {case} passed", flush=True)
