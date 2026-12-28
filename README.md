# Academic & AI Skills Hub

统一整合 **GitHub 开源精选技能** 与 **本地现有技能库**（Antigravity / PilotDeck / DeepSeek Harness），按 6 大研究与写作场景分类管理，支持一键同步安装到所有本地 Agent 客户端。

- **技能总数**：**87** 个（含 **10** 个来自 GitHub 的新增技能）
- **核心覆盖**：PPT 生成、多源论文检索（含中文 NSSD/知网检索式）、论文去 AI 风格 / 降 AI 率、AI 率法证检测、多审稿人模拟审稿、计量经济学与科研绘图

## 一键安装到本机 4 大平台

在仓库根目录执行：

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

默认同步目标：
1. **Antigravity**：`%USERPROFILE%\.gemini\config\skills`
2. **Qwen4 本地工作站**：`%USERPROFILE%\.gemini\antigravity\scratch\qwen4-workstation\skills`
3. **DeepSeek Harness**：`%USERPROFILE%\.dsh\skills`
4. **PilotDeck**：`%USERPROFILE%\.pilotdeck\skills`

## 分类目录

### 01 · 论文检索、文献综述与数据获取（20）

| 技能 ID | 中文名称 | 简介 | 来源 |
| :--- | :--- | :--- | :--- |
| [`api-data-fetcher`](skills/01-paper-search-and-review/api-data-fetcher) | API 数据抓取 | 调用公开 API 获取并整理结构化研究数据 | PilotDeck 本地 |
| [`citation-management`](skills/01-paper-search-and-review/citation-management) | 文献引用管理 | 搜索 Google Scholar 与 PubMed 查找论文、提取元数据、校验引用信息并生成规范 BibTeX 条目。 | PilotDeck 本地 |
| [`datacommons-client`](skills/01-paper-search-and-review/datacommons-client) | Data Commons 客户端 | 通过 Data Commons 平台以编程方式查询全球公开统计数据，涵盖人口、经济、健康与环境等公共数据集。 | PilotDeck 本地 |
| [`deep-research`](skills/01-paper-search-and-review/deep-research) | 深度研究 | 多智能体文献检索、系统性综述、Meta 分析与事实核查 | Antigravity 本地 |
| [`hypothesis-generation`](skills/01-paper-search-and-review/hypothesis-generation) | 假设生成 | 依据科学方法框架，从观察或实验数据中提炼可检验的假设、预测与机制，并设计验证实验。 | PilotDeck 本地 |
| [`lit-review-assistant`](skills/01-paper-search-and-review/lit-review-assistant) | lit-review-assistant |  | PilotDeck 本地 |
| [`literature-review`](skills/01-paper-search-and-review/literature-review) | literature-review |  | PilotDeck 本地 |
| [`literature-review-tools`](skills/01-paper-search-and-review/literature-review-tools) | 文献综述工具集 | 辅助文献检索、去重、筛选与综述整理的配套工具 | PilotDeck 本地 |
| [`notion-research-documentation`](skills/01-paper-search-and-review/notion-research-documentation) | notion-research-documentation |  | PilotDeck 本地 |
| [`openalex-api`](skills/01-paper-search-and-review/openalex-api) | openalex-api |  | PilotDeck 本地 |
| [`paper-pdf`](skills/01-paper-search-and-review/paper-pdf) | paper-pdf |  | PilotDeck 本地 |
| [`paper-search-mcp`](skills/01-paper-search-and-review/paper-search-mcp) | 多源学术论文检索 (20+库) | 覆盖 arXiv、PubMed、Semantic Scholar、CrossRef 等 20+ 数据库的论文搜索与阅读 | [GitHub (3.3k★ MIT)](https://github.com/openags/paper-search-mcp) |
| [`paper-search-pro`](skills/01-paper-search-and-review/paper-search-pro) | 中英文论文检索 Pro | 支持 OpenAlex/arXiv/OpenReview 及中文 NSSD/知网布尔检索式、JCR/中科院分区筛选与 BibTeX 导出 | [GitHub (306★ Apache-2.0)](https://github.com/O0000-code/paper-search-pro) |
| [`research-ideation`](skills/01-paper-search-and-review/research-ideation) | 研究选题构思 | 辅助形成研究问题、假说与研究设计 | PilotDeck 本地 |
| [`research-lookup`](skills/01-paper-search-and-review/research-lookup) | 学术文献检索 | 检索论文、期刊与引用信息 | PilotDeck 本地 |
| [`scientific-brainstorming`](skills/01-paper-search-and-review/scientific-brainstorming) | scientific-brainstorming |  | PilotDeck 本地 |
| [`sec-edgar`](skills/01-paper-search-and-review/sec-edgar) | SEC 财报抓取 | 查询与解析美股上市公司 SEC EDGAR 财报数据 | PilotDeck 本地 |
| [`sr-screener`](skills/01-paper-search-and-review/sr-screener) | 系统综述文献筛选 | 依据纳入排除标准进行题目/摘要与全文双盲筛选 | Antigravity 本地 |
| [`web-scrape`](skills/01-paper-search-and-review/web-scrape) | 网页数据抓取 | 抓取并解析网页结构化信息 | PilotDeck 本地 |
| [`wrds`](skills/01-paper-search-and-review/wrds) | WRDS 金融数据库 | 查询 Wharton Research Data Services 金融与会计数据 | PilotDeck 本地 |

### 02 · 学术写作、去 AI 风格 / 降 AI 率与 AI 率检测（21）

| 技能 ID | 中文名称 | 简介 | 来源 |
| :--- | :--- | :--- | :--- |
| [`academic-humanizer`](skills/02-writing-and-de-ai/academic-humanizer) | 学术文本润色 | 优化 AI 辅助学术论文与基金申请书的表达与学术语气 | Antigravity 本地 |
| [`academic-letter-architect`](skills/02-writing-and-de-ai/academic-letter-architect) | 学术推荐信架构师 | 为撰写学生、博士后或同事的推荐信、证明材料及奖项提名提供结构与论证支持。 | PilotDeck 本地 |
| [`academic-paper`](skills/02-writing-and-de-ai/academic-paper) | 学术论文全流程 | 12 智能体学术写作流水线：规划、大纲、修改、审稿回复与引用核查 | Antigravity 本地 |
| [`academic-paper-writer`](skills/02-writing-and-de-ai/academic-paper-writer) | 学术论文写作 | 撰写与打磨学术论文各章节与文献综述 | PilotDeck 本地 |
| [`academic-pipeline`](skills/02-writing-and-de-ai/academic-pipeline) | 学术研究到论文流水线 | 从选题研究、写作、查重核验到多轮审稿的完整学术工作流 | Antigravity 本地 |
| [`ai-check`](skills/02-writing-and-de-ai/ai-check) | AI 率法证检测 | 基于静态规则多维度分析文本的 AI 生成特征并给出检测报告 | [GitHub (686★ MIT)](https://github.com/harshaneel/humanize) |
| [`career-document-architect`](skills/02-writing-and-de-ai/career-document-architect) | 学术求职文书架构师 | 撰写或审阅研究陈述、教学陈述、多元化陈述、简历及生物简介等学术求职材料时使用。 | PilotDeck 本地 |
| [`econ-humanizer`](skills/02-writing-and-de-ai/econ-humanizer) | 经济写作去 AI 化 | 去除经济学、金融与会计学术写作中的 AI 痕迹，按 John Cochrane 风格改写为平实、简短、主动语态、论断具体的清晰文风。 | PilotDeck 本地 |
| [`econ-humanizer-plus`](skills/02-writing-and-de-ai/econ-humanizer-plus) | 经管写作去AI味增强版 | 在 econ-humanizer 基础上补充更详尽的经管类论文专用规则，用于清除 AI 生成痕迹。 | PilotDeck 本地 |
| [`econ-write`](skills/02-writing-and-de-ai/econ-write) | 经济写作 | 撰写经济学相关的文章、报告与分析内容。 | PilotDeck 本地 |
| [`econ-writing-plus`](skills/02-writing-and-de-ai/econ-writing-plus) | econ-writing-plus |  | PilotDeck 本地 |
| [`humanize-forensic`](skills/02-writing-and-de-ai/humanize-forensic) | 句式突发性降 AI 率 | 配合 ai-check 优化句长变化（burstiness）与表达自然度以降低 AI 特征 | [GitHub (686★ MIT)](https://github.com/harshaneel/humanize) |
| [`humanize-ml-paper`](skills/02-writing-and-de-ai/humanize-ml-paper) | ML/AI 论文去 AI 风格 | 专为机器学习与顶会（ICLR/NeurIPS/ICML）论文设计的自然学术化改写技能 | [GitHub (80★ MIT)](https://github.com/LehengTHU/humanize-ml-paper) |
| [`humanizer-blader`](skills/02-writing-and-de-ai/humanizer-blader) | 去 AI 味改写 (blader) | 消除 AI 写作痕迹（对比句、模板开头、破折号滥用、夸张措辞等）而不改变原意 | [GitHub (85k★ MIT)](https://github.com/blader/humanizer) |
| [`humanizer-score-55`](skills/02-writing-and-de-ai/humanizer-score-55) | 55 项 AI 特征检测与 0-100 评分 | 检测 55 种 AI 写作模式、输出 0-100 AI 味评分并按 5 种语气风格改写 | [GitHub (353★ MIT)](https://github.com/Aboudjem/humanizer-skill) |
| [`latex-econ-model`](skills/02-writing-and-de-ai/latex-econ-model) | latex-econ-model |  | PilotDeck 本地 |
| [`latex-tables`](skills/02-writing-and-de-ai/latex-tables) | latex-tables |  | PilotDeck 本地 |
| [`market-research-reports`](skills/02-writing-and-de-ai/market-research-reports) | market-research-reports |  | PilotDeck 本地 |
| [`scientific-critical-thinking`](skills/02-writing-and-de-ai/scientific-critical-thinking) | 科学批判性思维 | 审视论证逻辑、因果推断与实验设计漏洞 | PilotDeck 本地 |
| [`scientific-writing`](skills/02-writing-and-de-ai/scientific-writing) | scientific-writing |  | PilotDeck 本地 |
| [`venue-templates`](skills/02-writing-and-de-ai/venue-templates) | 期刊会议模板 | 适配主流学术期刊与会议排版模板 | PilotDeck 本地 |

### 03 · 同行审稿与学术评估（6）

| 技能 ID | 中文名称 | 简介 | 来源 |
| :--- | :--- | :--- | :--- |
| [`academic-paper-reviewer`](skills/03-peer-review/academic-paper-reviewer) | 学术论文审稿 | 多视角模拟同行评审与期刊匹配度评估 | Antigravity 本地 |
| [`ai-peer-review-skill`](skills/03-peer-review/ai-peer-review-skill) | 多审稿人并行模拟评审 | 并行启动多名匿名审稿智能体进行独立评审，并汇总生成元评审（Meta-review）与问题矩阵 | [GitHub (83★ MIT)](https://github.com/AlexWortega/ai-peer-review-skill) |
| [`econ-referee`](skills/03-peer-review/econ-referee) | econ-referee |  | PilotDeck 本地 |
| [`paper-review-evidence`](skills/03-peer-review/paper-review-evidence) | 证据锚定审稿意见 | 核验论文贡献宣称、实验基线公平性与参考文献证据链，生成公正审稿报告 | [GitHub (24★ MIT)](https://github.com/jam-cc/paper-review.skill) |
| [`peer-review`](skills/03-peer-review/peer-review) | peer-review |  | PilotDeck 本地 |
| [`scholar-evaluation`](skills/03-peer-review/scholar-evaluation) | 学术质量评估 | 评估研究方法严谨性与论文质量 | PilotDeck 本地 |

### 04 · PPT 生成、学术海报与演示展示（9）

| 技能 ID | 中文名称 | 简介 | 来源 |
| :--- | :--- | :--- | :--- |
| [`academic-pptx-skill`](skills/04-ppt-and-presentation/academic-pptx-skill) | 学术 PPT 结构设计 | 专注会议报告、答辩与基金汇报的内容结构、结论式标题与图表规范 | [GitHub (1.9k★ MIT)](https://github.com/Gabberflast/academic-pptx-skill) |
| [`beamer-presentation`](skills/04-ppt-and-presentation/beamer-presentation) | Beamer 学术幻灯片 | 生成 LaTeX Beamer 学术汇报 PPT | PilotDeck 本地 |
| [`econ-slides`](skills/04-ppt-and-presentation/econ-slides) | 经济论文幻灯片 | 把经济学、金融或会计论文转成专业的 Beamer 讲稿，含真实数据、讨论人版幻灯片和限时演讲稿，适合论文转报告场景。 | PilotDeck 本地 |
| [`latex-posters`](skills/04-ppt-and-presentation/latex-posters) | latex-posters |  | PilotDeck 本地 |
| [`paper-2-acfin-web`](skills/04-ppt-and-presentation/paper-2-acfin-web) | paper-2-acfin-web |  | PilotDeck 本地 |
| [`paper-2-web`](skills/04-ppt-and-presentation/paper-2-web) | paper-2-web |  | PilotDeck 本地 |
| [`ppt-master`](skills/04-ppt-and-presentation/ppt-master) | PPT 演示文稿大师 | 生成、重构、美化与填充可编辑 PPTX 幻灯片 | Antigravity 本地 |
| [`scientific-slides`](skills/04-ppt-and-presentation/scientific-slides) | scientific-slides |  | PilotDeck 本地 |
| [`slides`](skills/04-ppt-and-presentation/slides) | slides |  | PilotDeck 本地 |

### 05 · 数据分析、计量经济学与建模（21）

| 技能 ID | 中文名称 | 简介 | 来源 |
| :--- | :--- | :--- | :--- |
| [`aeon`](skills/05-data-and-econometrics/aeon) | aeon 时间序列机器学习 | 用于时间序列机器学习任务，涵盖分类、回归、聚类、预测、异常检测、分段与相似度搜索。 | PilotDeck 本地 |
| [`dask`](skills/05-data-and-econometrics/dask) | Dask 分布式计算 | 用 Dask 把现有 pandas/NumPy 代码扩展到超出内存或跨集群运行，适合并行处理文件、分布式机器学习等场景。 | PilotDeck 本地 |
| [`exploratory-data-analysis`](skills/05-data-and-econometrics/exploratory-data-analysis) | 探索性数据分析 | 对 200 多种格式的科学数据文件进行全面的探索性分析，自动识别文件类型并生成包含结构、内容、质量与特征的详细 Markdown 报告。 | PilotDeck 本地 |
| [`financial-text-nlp`](skills/05-data-and-econometrics/financial-text-nlp) | 金融文本情感分析 | 用 FinBERT、FinVADER 及金融领域模型分析财报 MD&A、业绩电话会和央行声明等财经文本的情感与立场，适用于会计金融类 NLP 任务而非通用聊天情感判断。 | PilotDeck 本地 |
| [`geopandas`](skills/05-data-and-econometrics/geopandas) | GeoPandas 地理数据处理 | 用 Python 读写与处理 shapefile、GeoJSON、GeoPackage 等地理矢量数据，支持空间分析、几何运算、坐标转换、空间连接、叠加分析与分级统计图绘制。 | PilotDeck 本地 |
| [`networkx`](skills/05-data-and-econometrics/networkx) | networkx |  | PilotDeck 本地 |
| [`polars`](skills/05-data-and-econometrics/polars) | polars |  | PilotDeck 本地 |
| [`pyfixest`](skills/05-data-and-econometrics/pyfixest) | pyfixest |  | PilotDeck 本地 |
| [`pymc-bayesian-modeling`](skills/05-data-and-econometrics/pymc-bayesian-modeling) | pymc-bayesian-modeling |  | PilotDeck 本地 |
| [`python-panel-data`](skills/05-data-and-econometrics/python-panel-data) | python-panel-data |  | PilotDeck 本地 |
| [`r-econometrics`](skills/05-data-and-econometrics/r-econometrics) | R 计量经济学 | 使用 R 进行计量回归、面板数据与因果推断分析 | PilotDeck 本地 |
| [`scikit-learn`](skills/05-data-and-econometrics/scikit-learn) | 机器学习建模 | 使用 scikit-learn 进行分类、回归与交叉验证 | PilotDeck 本地 |
| [`shap`](skills/05-data-and-econometrics/shap) | shap |  | PilotDeck 本地 |
| [`simpy`](skills/05-data-and-econometrics/simpy) | simpy |  | PilotDeck 本地 |
| [`stata-data-cleaning`](skills/05-data-and-econometrics/stata-data-cleaning) | Stata 数据清洗 | 使用 Stata 进行数据整理、合并与缺失值处理 | PilotDeck 本地 |
| [`stata-regression`](skills/05-data-and-econometrics/stata-regression) | Stata 回归分析 | 使用 Stata 运行 OLS、固定效应、DID 与工具变量回归 | PilotDeck 本地 |
| [`statistical-analysis`](skills/05-data-and-econometrics/statistical-analysis) | 统计分析 | 常用假设检验、方差分析与统计建模 | PilotDeck 本地 |
| [`statsmodels`](skills/05-data-and-econometrics/statsmodels) | Python 统计建模 | 使用 statsmodels 进行回归与时间序列分析 | PilotDeck 本地 |
| [`sympy`](skills/05-data-and-econometrics/sympy) | sympy |  | PilotDeck 本地 |
| [`umap-learn`](skills/05-data-and-econometrics/umap-learn) | umap-learn |  | PilotDeck 本地 |
| [`vaex`](skills/05-data-and-econometrics/vaex) | vaex |  | PilotDeck 本地 |

### 06 · 科研可视化与文档处理（10）

| 技能 ID | 中文名称 | 简介 | 来源 |
| :--- | :--- | :--- | :--- |
| [`chart-type-chooser`](skills/06-visualization-and-docs/chart-type-chooser) | 图表类型选择器 | 先分析数据文件、列出数据真正能支撑的候选结论，让用户选定结论并决定地图/分面/汇总等高成本选项后，再开始绘图。 | PilotDeck 本地 |
| [`doc`](skills/06-visualization-and-docs/doc) | Word 文档 | 读取、创建或编辑 .docx 文档时使用，尤其适用于需要保持排版格式的场景，建议配合 python-docx 与内置 scripts/render_docx.py 进行可视化检查。 | PilotDeck 本地 |
| [`econ-visualization`](skills/06-visualization-and-docs/econ-visualization) | 经济图表可视化 | 为经济学论文生成出版级质量的图表。 | PilotDeck 本地 |
| [`excel-workbook`](skills/06-visualization-and-docs/excel-workbook) | Excel 工作簿 | 使用 openpyxl 创建、编辑、分析和美化 Excel 工作簿（.xlsx/.xlsm/.csv），支持公式、数字格式、条件格式、数据验证、表格、图表、合并表头、冻结窗格与打印设置，适用于电子表格、财务模型、仪表盘、追踪表或报告。 | PilotDeck 本地 |
| [`markitdown`](skills/06-visualization-and-docs/markitdown) | markitdown |  | PilotDeck 本地 |
| [`matplotlib`](skills/06-visualization-and-docs/matplotlib) | matplotlib |  | PilotDeck 本地 |
| [`nature-figure-production`](skills/06-visualization-and-docs/nature-figure-production) | nature-figure-production |  | PilotDeck 本地 |
| [`plotly`](skills/06-visualization-and-docs/plotly) | plotly |  | PilotDeck 本地 |
| [`scientific-schematics`](skills/06-visualization-and-docs/scientific-schematics) | scientific-schematics |  | PilotDeck 本地 |
| [`seaborn`](skills/06-visualization-and-docs/seaborn) | Seaborn 数据可视化 | 使用 Python seaborn 绘制统计图表 | PilotDeck 本地 |
