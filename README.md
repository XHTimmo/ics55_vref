# ICS55 VREF · 1.2 V 参考缓冲器 · 0.1.0

`ics55_vref` 为 [ICS55 BGR](https://github.com/XHTimmo/ics55_ecos_bgr) 提供高输入阻抗的单位增益缓冲。NMOS 差分对驱动 PMOS 高侧输出，固定下拉提供静态偏置，串联电阻与 MOM 电容补偿环路。设计用于 3.0–3.6 V 模拟域。工程评估版，未流片签核。

[SPICE](views/ics55_vref.sp) · [Xschem](views/xschem/ics55_vref.sch) · [符号](views/xschem/ics55_vref.sym) · [综合黑盒](views/ics55_vref.v)

## 接入

```spice
.include views/ics55_vref.sp
Xbuf avdd 0 bandgap enable vout ics55_vref
Cload vout 0 10p
```

端口依次为 `vdd g vin en out`。`vin` 接带隙基准，`en` 使用同电源域的高有效信号。先保持 `en=0`，在供电爬升完成并等待基准稳定至少 100 µs 后，以 2 µs 上升沿使能。低电平关闭高侧驱动，下拉和偏置仍工作，输出并非高阻。禁止在禁用时继续抽取恒流。没有内置电平转换、过压钳位或就绪信号。

**接收端应避开启动和换载瞬态。** 本轮使能区间观测到约 −47 mV 至 1.237 V。首个取样窗口从使能沿结束后 13 µs 开始。验证使用 2 pF 和 10 pF，负载从 0 增至 50 µA 后恢复，未验证直接驱动 30 pF ADC 采样电容的建立精度。供电变化和后级回灌需要系统复核。

## 验证结果

采用上游 BGR 的晶体管级网表和各工艺组合在 27 °C、3.3 V 下确定的固定修调码。稳态工程目标为 1.200 V ±2%，交流估算相位裕度目标 ≥55°。这些是本轮设计目标。

| 记录 | 条件与结果 |
|---|---|
| [PVT](reports/pvt.csv) | 45 个模型组合 × 3 档供电 × 34 个温度点，无直流负载。输出 1.19616–1.20986 V，最大输入输出偏差约 64 µV，最大本模块电流 71.08 µA |
| [交流](reports/ac.csv) | 120 组，2/10 pF，0/50 µA。反馈栅极串联电压注入，估算最小相位裕度 80.22° |
| [瞬态](reports/tran.csv) | 60 组使能、换载、关断、再使能。按稳定窗口判定，峰值另记 |
| [局部失配](reports/mc.csv) | TT、3.3 V，128 个样本独立温扫，最坏跟随误差约 2.21 mV |
| [后仿](reports/post.csv) | 五个互连角 × 三档电源，TT，输出 1.20090–1.20634 V。每角另测一次 3.3 V、27 °C 瞬态，结果在三行复用 |
| [物理](reports/physical.json) | 275 × 122 µm，无 PAD，32 个器件，13 个网络。块级 DRC、天线、ERC 零标记，LVS 匹配 |

电压列使用 V。`max_error` 为相对 `vin` 的最大绝对偏差。`delta` 为完整与降阶网表在三档供电下的 DC 最大差异。测试方法、模型告警和联测限制见 [A-IP 参考源验证](https://github.com/XHTimmo/A-IP/blob/main/docs/reference-chain.md)。

## 构建

从 [A-IP](https://github.com/XHTimmo/A-IP) 递归克隆，进入本目录。`make test` 需要 Python 3.10+、GNU Make、Yosys 与同级 AnalogLib。按 `local.mk.example` 配置本地环境后执行 `make -j3 JOBS=8 verify`。联测还需要同级 BGR。依赖提交见 `ANALOG_LIB_REV` 与 `BGR_REV`。`make generate` 会重建默认电路。单项入口包括 `schematic`、`pvt`、`ac`、`tran`、`mc`、`pv`、`pex`、`post`。生成结果与授权内部包位于 `build/`。

原创公开内容采用 [Apache-2.0](LICENSE)，见 [交付范围](NOTICE.md)。
