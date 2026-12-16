# Galaxy Christmas Ultimate · 银河圣诞树

电影级 3D 银河圣诞树数字艺术 —— Three.js + WebGL + GLSL Shader，纯前端、零构建、零后端。

![预览](docs/preview-desktop.png)

## 效果

- 纯粒子圣诞树：四万六千颗细腻光点分层均匀分布 + 粉蓝双螺旋光带 + 爱心树顶，无塑料实体感；整棵树缓慢自转、呼吸、波浪式发光，不僵硬
- 三段式电影开场（14.5 秒一镜到底）：淡粒子圆锥增密成树 → 亮核塌成地面光河 → 爆散满屏星云 → 再汇聚成品树、光带描绘、爱心点亮 → 推近树顶光晕 → 拉回全景烟花；运镜带推近细节/拉远全景与 FOV 呼吸
- 左侧代码面板：开场逐行打字与动画同步，之后快速轮回滚动（约 80 字/秒打字、每秒一行上下滚，独立定时驱动、低帧率也不慢；`wish.send("名字")` 会用你填的名字）；右下圣诞倒计时与左侧代码面板底边对齐
- 写名字多个入口（左上「写给谁」/ 底部「写名字」/ 右上 ✎ / 点祝福文字），编辑框默认收起、不摆在第一屏，点入口才展开；填名字与祝福实时显示，可一键复制带 `?to=&msg=` 的专属链接
- 背景粉蓝烟花（克制不抢主体）+ 雪花落地停留、久了慢慢化掉消失；地板雪花与烟花数量按画质档位控制（极致 420/720，流畅 220/360）
- MERRY CHRISTMAS 粉蓝衬线艺术字，粒子汇聚成形，标题下可显示自定义祝福
- 点击散成星尘宇宙：整棵树沿弧线飞散成有厚度的银河（亮核 + 双旋臂厚盘 + 星晕层 + 交叉星流，另有两万颗只在宇宙模式出现的星尘，粒子散开时变大变亮），满屏停留差速旋转，再点一下弧线聚回圣诞树；散/聚全程缓动无顿挫
- 3 套粉蓝主题：粉蓝星尘 / 樱花粉 / 冰晶蓝
- 黑底舞台：粉蓝星云微光 + 飘雪星尘，黑色地面只有细光环与螺旋星盘，3 个小礼物点缀
- WebAudio 程序化合成音乐（无音频文件，离线可用）
- 圣诞倒计时（Asia/Shanghai，逐秒刷新）
- 两档画质：桌面默认「极致」，手机默认「兼容流畅」保帧率，右上角可手动切换

## 打开方式（两种，任选）

| 方式 | 说明 |
| --- | --- |
| **双击 `GalaxyChristmas.html`** | 真单文件版（CSS + JS + Three.js 全部内联，约 597 KB），免服务器、免安装，下载这一个文件就能玩 |
| **打开 `index.html`** | 源码版（`css/` `js/` `lib/` 分文件）。浏览器对 ES 模块的限制决定它不能直接双击，需经 http 打开：GitHub Pages 在线打开，或本地起服务器（见下） |

装到桌面（Windows）：双击「双击安装到桌面.bat」，桌面生成带专属图标（`assets/icon.ico`，粉蓝粒子树）的快捷方式，指向单文件版，双击即开。图标源文件 `assets/icon.png`，可用 `python3 scripts/make-icon.py` 重新生成。

本地起服务器：

```bash
cd galaxy-christmas
python3 -m http.server 8000
# 浏览器打开 http://localhost:8000/
```

## 一句话安装指令（发给豆包电脑版 / AI 助手照做）

> 克隆仓库 `https://github.com/nailong-studio-ai/galaxy-christmas` 到本地，双击运行其中的「双击安装到桌面.bat」，桌面会出现带粉蓝粒子树图标的「银河圣诞树 Galaxy Christmas」快捷方式，以后点它就能打开（免服务器）；也可以直接双击 `GalaxyChristmas.html`，或打开在线版 `https://nailong-studio-ai.github.io/galaxy-christmas/`。

## 自定义祝福

打开 `GalaxyChristmas.html`（或 `index.html`），找到文件上方的 **CONFIG 区**，改两行即可：

```js
window.GALAXY_CONFIG = {
  recipient: '',                                   // 收件人名字，留空则不显示人名（默认不带人名）
  blessing: '愿这个冬天，星光与好运都向你靠近。',   // 祝福一句话，显示在标题下方
};
```

不想改文件也可以用链接参数临时指定，适合发给不同的人：

```
GalaxyChristmas.html?to=小明&msg=圣诞快乐，天天开心
https://nailong-studio-ai.github.io/galaxy-christmas/?to=小明&msg=圣诞快乐
```

## 交互

拖动旋转 / 滚轮或双指缩放 / 点击画面散成星尘宇宙 / 再点聚回圣诞树 / 重播开场 / 自动电影运镜 / 音乐开关 / 全屏 / 3 套主题 / 极致与流畅两档画质（右上角切换，选择会被记住）。

## URL 调试参数

- `?skip=1` 跳过开场直达完成态
- `?t=6.2` 从第 6.2 秒开始
- `?q=compat` 兼容流畅模式 / `?q=extreme` 极致模式
- `?to=名字&msg=祝福` 临时指定收件人与祝福
- `?stats=1` 控制台输出 FPS / drawcalls / 三角形数
- `?hide=foliage,filaments` 分组隐藏元素排查
- `?nobloom=1` 关闭 Bloom
- `?exp=1` 直接进入星尘宇宙模式（调试）
- `?name=1` 打开时直接展开写名字编辑框（默认收起）

## 技术

Three.js r160（本地 `lib/`，无 CDN 依赖）· 自定义 GLSL 粒子 shader（开场汇聚与宇宙散开共用同一套星盘目标） · UnrealBloom HDR 后处理 · ACES 色调映射 · WebGL 上下文丢失自动恢复 · 后台自动暂停渲染。唯一外链是在线衬线字体（fonts.loli.net），加载失败或离线时自动回退本地衬线字体，不影响使用。

改了 `js/` 或 `css/` 后，重新生成单文件版（需 [Bun](https://bun.sh)）：

```bash
bun scripts/build-single.mjs
```

## 许可

MIT License，见 [LICENSE](LICENSE)。
