# build-xelatex.bat 使用说明

## 作用

`build-xelatex.bat` 是一个用于本地 LaTeX 项目的一键编译脚本。

它的作用是：

- 自动切换到脚本所在的项目目录
- 使用 `latexmk + XeLaTeX` 编译指定的 `.tex` 文件
- 适合需要中文支持的项目
- 统一输出到指定目录（默认 `out`）

脚本文件位置：

```text
latexzero/build-xelatex.bat
```

## 前提条件

使用前请先确保本机已安装：

- `TeX Live` 或等价 LaTeX 发行版
- `xelatex`
- `latexmk`

本项目当前环境已验证可用。

## 基本用法

```bat
build-xelatex.bat <tex文件> [输出目录]
```

参数说明：

- `<tex文件>`：必填，要编译的 `.tex` 文件路径
- `[输出目录]`：可选，PDF 和中间文件输出目录，默认是 `out`

## 示例

### 编译当前 beamer 示例

```bat
build-xelatex.bat beamer\beamer-quickstart.tex
```

输出目录默认是：

```text
beamer/out
```

### 指定输出目录

```bat
build-xelatex.bat beamer\beamer-quickstart.tex build
```

此时输出目录为：

```text
beamer/build
```

### 编译其他项目中的主文件

```bat
build-xelatex.bat main.tex
```

或：

```bat
build-xelatex.bat slides\talk.tex out
```

## 主题选择说明

脚本本身**不决定 Beamer 主题**。

它只负责编译你传入的 `.tex` 文件。实际使用哪个主题，取决于 `.tex` 文件里的 `\input{...}` 或其它主题设置。

例如：

```latex
\input{./beamer-setup}
```

表示使用 `beamer-setup`。

如果改成：

```latex
\input{./beamer-setup-plain}
```

则会改为 `beamer-setup-plain`。

也就是说：

- 脚本决定“如何编译”
- `.tex` 文件决定“使用什么主题”

## 中文支持说明

脚本默认通过 `latexmk -pdfxe` 调用 XeLaTeX，因此适合中文文档。

如果你的文档需要中文，建议在导言区加入：

```latex
\usepackage[UTF8]{ctex}
```

例如：

```latex
\documentclass{beamer}
\usepackage[UTF8]{ctex}
\input{./beamer-setup}
```

## 实际执行的编译方式

脚本内部使用的核心命令等价于：

```bat
latexmk -cd -pdfxe -file-line-error -halt-on-error -interaction=nonstopmode -outdir="输出目录" "目标tex文件"
```

其中：

- `-cd`：切换到目标 `.tex` 文件所在目录再编译，避免相对路径失效
- `-pdfxe`：使用 XeLaTeX 生成 PDF
- `-halt-on-error`：出错时停止
- `-interaction=nonstopmode`：输出完整日志
- `-outdir`：指定输出目录

## 推荐目录结构

脚本适合如下项目结构：

```text
your-project/
├─ build-xelatex.bat
├─ main.tex
├─ figure/
├─ sections/
└─ .vscode/
```

或者：

```text
your-project/
├─ build-xelatex.bat
├─ beamer/
│  ├─ beamer-quickstart.tex
│  ├─ beamer-setup.tex
│  └─ out/
└─ .vscode/
```

## 如何复用到其他项目

你可以直接把下面两个文件复制到其他项目中：

- `build-xelatex.bat`
- `.vscode/settings.json`

常见做法：

1. 把 `build-xelatex.bat` 放到项目根目录
2. 把主文件命名为 `main.tex` 或你自己的文件名
3. 中文项目使用 `ctex`
4. 用以下方式编译：

```bat
build-xelatex.bat main.tex
```

## 常见问题

### 1. 为什么脚本不能自动选择 `beamer-setup`？

因为主题属于文档内容配置，不属于编译器配置。

脚本只知道“编译哪个文件”，不知道你想让这个文件用哪个主题。

### 2. 为什么建议 XeLaTeX？

因为中文文档通常更适合使用 XeLaTeX，字体处理更稳定，也更方便配合 `ctex`。

### 3. 如果编译失败，优先检查什么？

优先检查：

- 是否安装了 `xelatex`
- 是否安装了 `latexmk`
- `.tex` 文件路径是否写对
- 文档里的 `\input{...}` 路径是否正确
- 图片、参考文献、子文件路径是否存在

## 当前项目中的已验证示例

以下命令已经在当前项目中测试通过：

```bat
build-xelatex.bat beamer\beamer-quickstart.tex
```

对应输出 PDF：

```text
latexzero/beamer/out/beamer-quickstart.pdf
```
