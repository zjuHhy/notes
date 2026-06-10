### 对照表
| 论文    | 解决的问题       | 核心思想        | 训练目标                         | 采样方式                         | 和前一篇的区别    |
| ----- | ----------- | ----------- | ---------------------------- | ---------------------------- | ---------- |
| DDPM  | 高质量生成       | 多步加噪/去噪     | 预测噪声 ε                       | 很多步反向采样                      | 基础模型       |
| DDIM  | DDPM 采样慢    | 非马尔可夫/确定性采样 | 沿用 DDPM 训练                   | 跳步采样                         | 改采样路径      |
| DDDM  | 进一步少步/一步生成  | 直接去噪        | 改直接去噪目标                      | one-step/few-step/multi-step | 改训练/去噪范式   |
| uDDDM | DDDM 框架不够统一 | 统一 VP/VE    | adaptive Pseudo-Huber loss 等 | one-step/few-step            | 扩展和稳定 DDDM |

### DDPM - 去噪扩散概率模型
- 目标：用扩散过程实现高质量图像生成。
- Abstract
    - 扩散过程是一个马尔可夫链，它会在采样的反方向上逐渐向数据中添加噪声，直到信号消失。
    - **DDPM 的核心思想**：训练时把真实图像逐步加噪，模型学习反向去噪；采样时从高斯噪声开始，经过多步反向去噪生成图像。
- Introduction
    - paper证明，扩散模型实际上能够生成高质量的样本，有时甚至优于已发表的其他类型生成模型的结果。
    - 此外，paper证明，扩散模型的某种参数化方法在训练过程中与多个噪声水平上的去噪分数匹配具有等价性，在采样过程中与退火朗之万动力学具有等价性
    - **DDPM 的价值**在于提供了一种训练稳定、生成质量高的概率生成模型；但它的主要问题是采样需要沿着反向扩散链逐步生成，因此速度慢。
- Background
    - Forward process:前向加噪过程
        - 后验分布 q(x_{t}|x_{t-1})
        - 固定为一个马尔可夫链，该链根据方差计划逐步向数据中添加高斯噪声。
        - 前向过程的一个**显著特性**是，它允许以闭式形式在任意时间步长 t 对 xt 进行采样。
            - 训练时不需要真的一步步从 x0加噪到 xt，可以直接采样任意时间步 t 的带噪图像。
        - 具体含义
            - 给定真实图像 x0，每一步往图像里加一点高斯噪声，经过很多步以后，图像逐渐变成接近标准高斯噪声的 xT.
        - ![alt text](image.png)
            - ˉat是从第 1 步到第 t 步累计的信号保留比例。
        - 固定加噪，不需要训练；
    - Reverse process：反向去噪过程
        - 先验分布 p_{theta}(x_{t-1}|x_{t})
        - 具体含义
            - 模型学习如何从带噪图像 x_{t} 还原到稍微干净一点的 x_{t-1}。
        - 去噪生成，需要神经网络学习。
        - 需要多步去噪生成并训练，所以采样慢
- Section3
    - DDPM 最终训练的是一个噪声预测网络。模型输入带噪图像xt和时间步t,输出预测噪声ϵθ​(xt​,t),然后和真实噪声做MSE，验证效果。
    - DDPM 模型学的不是直接生成图片，而是在任意噪声等级下预测噪声。

- Algorithm 1: training
1. 从数据集中随机取一张真实图像 x0
2. 随机采样一个时间步 t
3. 随机采样一个高斯噪声 ε
4. 根据 x0、t、ε 构造带噪图像 xt
5. 把 xt 和 t 输入模型
6. 模型预测噪声 εθ(xt,t)
7. 用 MSE 让预测噪声接近真实噪声 ε
- DDPM 训练时不是从 x0 一步步加噪到 xT ，而是随机采样一个时间步，直接训练模型在这个噪声等级下预测噪声。

- Algorithm 2：Sampling
1. 从标准高斯噪声采样 xT
2. 从 t = T 到 1 反向循环
3. 每一步用模型预测当前图像中的噪声
4. 根据预测噪声计算 xt-1
5. 如果不是最后一步，还会加入一定随机噪声
6. 最后得到生成图像 x0
- DDPM 采样必须反复调用模型，从纯噪声一步步去噪到图像。
    - 为什么这么慢

- 算法流程
```
Training:
x0 -> 随机 t -> 加噪得到 xt -> 模型预测 ε -> MSE loss

Sampling:
xT ~ N(0,I)
for t = T...1:
    预测噪声
    计算 xt-1
最终得到 x0
```

- Experiments
1. DDPM 在图像生成上效果很好；
2. 它相比早期生成模型有竞争力；
3. 但是采样需要很多步；
4. 后续工作主要围绕“如何减少采样步数”展开。

- Key
    - ![alt text](image-1.png)
        - 任意时间步的带噪图像可以直接由原图和高斯噪声构造。
    - ![alt text](image-3.png)
    - ![alt text](image-2.png)

- 优点：
1. 训练稳定；
2. 生成质量高；
3. 概率建模清晰；
4. 可以用简单 MSE 训练噪声预测网络。

- 缺点：
1. 采样慢；
2. 需要多次模型前向传播；
3. 每一步只做局部去噪；
4. 高质量生成通常依赖较长采样链。

#### 总结

1. 目标：
用扩散过程实现高质量图像生成。

2. 核心思想：
前向过程固定加噪：x0 -> x1 -> ... -> xT；
反向过程学习去噪：xT -> xT-1 -> ... -> x0。

3. 关键公式：
q(xt|xt-1)：一步加噪；
q(xt|x0)：直接采样任意噪声等级；
pθ(xt-1|xt)：学习反向去噪；
Lsimple：预测噪声的 MSE loss。

4. 模型学什么：
输入 xt 和 t，输出预测噪声 εθ(xt,t)。

5. 训练：
随机采样 x0、t、ε，构造 xt，让模型预测 ε。

6. 采样：
从 xT ~ N(0,I) 开始，多步反向去噪得到 x0。

7. 优点：
训练稳定，生成质量高。

8. 缺点：
采样慢，需要大量模型前向调用。

- DDPM 把图像生成建模为一个从真实图像逐步加噪到高斯噪声、再从高斯噪声逐步反向去噪回图像的过程；训练时模型学习预测任意噪声等级下的噪声，采样时反复调用模型逐步去噪，因此生成质量高但采样速度慢。
- 论文发现预测噪声可以得到一个简单稳定的训练目标。由于 xt 可以表示为原图和噪声的组合，只要预测出噪声，就可以推回去噪方向。
- 一个局部的噪声预测过程
    - 局部指的是时间步上的局部
    - 在某个具体时间步 t，模型预测当前 xt 中的噪声，然后利用这个预测结果完成一小步去噪。
    - 每次调用一次模型完成一步的去噪。

### DDIM - Denoising Diffusion Implicit Models - 扩散模型加速采样
- DDIM 主要改进采样过程。它保留 DDPM 的训练目标，但使用非马尔可夫、可确定性的采样路径，从而实现跳步采样。
- 核心：DDIM 保留 DDPM 的训练目标，但重新设计反向采样过程，使模型可以用更少步数、甚至确定性路径完成生成。
- Abstract
    - 核心思想
        - 不改变 DDPM 的训练目标，而是构造一个新的非马尔可夫反向生成过程，使采样可以跳过部分时间步，从而减少模型调用次数。
        - 可以在不重新训练模型的情况下加速采样。
- Introduction
    - DDIM 不是重新提出一个完全不同的生成模型，而是在 DDPM 的基础上重构采样路径。它的意义在于：同一个训练好的噪声预测网络，可以用更少的去噪步数生成图像。

- Section 3
    - DDIM 构造了非马尔可夫生成过程，允许在采样时从一个时间步跳到另一个更早的时间步。不需要完整走完所有时间步；可以选择一个较短的时间步子序列；从而减少模型前向调用次数。
    - 保留了DDPM的训练目标，DDIM 的主要创新在采样，不在训练。

- 核心采样公式
    - ![alt text](image-4.png)
    - DDIM 的 deterministic sampling：
    - 当 σ_t = 0 时，反向生成过程没有额外随机噪声，生成路径由初始噪声和模型预测决定。

- DDPM/DDIM 模型输出的是噪声；
但通过预测噪声，可以恢复出对 x0 的估计；
DDIM 的采样就是利用这个 x0 估计来进行跳步更新。

- Experiments
    - DDIM 在较少采样步数下仍能保持较好生成质量。
    - DDIM 可以用远少于 DDPM 的步数完成采样，因此推理更快。模型前向调用次数减少。
    - DDIM 的确定性路径带来一个重要特性：同一个初始噪声对应稳定的生成结果。

- 局限
    - DDIM 仍然需要迭代采样，只是步数更少。它不是从噪声一步直接生成图像的模型。

- DDIM sampling update 包含三部分：
1. 当前估计的干净图像；
2. 由预测噪声给出的方向；
3. 由 σ_t 控制的随机项。

- 算法流程
DDIM Sampling:
1. 选择一个较短的时间步序列 τ；
2. 从高斯噪声 x_T 开始；
3. 对每个选中的时间步：
   a. 用模型预测噪声 εθ(x_t,t)
   b. 估计干净图像 x0_hat
   c. 根据 DDIM 更新公式跳到更早时间步
4. 得到最终图像 x0

优点：
1. 不需要重新训练模型；
2. 可以显著减少采样步数；
3. 支持确定性采样；
4. 适合图像插值和潜空间操作；
5. 是扩散模型采样加速的重要基线。

缺点：
1. 本质上仍然需要迭代采样；
2. 步数太少时生成质量可能下降；
3. 没有从训练目标层面解决一步生成问题；
4. 仍然依赖已有的噪声预测模型。

- 联系
DDPM：
基础多步反向去噪模型。

DDIM：
保留 DDPM 训练目标，修改采样路径，实现少步采样。

DDDM：
不只是改采样器，而是尝试改变去噪学习目标，使模型支持更直接的一步/少步生成。

uDDDM：
进一步统一 direct denoising 框架，扩展到 VP 和 VE diffusion。

- 总结
    - DDIM 在 DDPM 的基础上保留噪声预测训练目标，但将反向生成过程改造成非马尔可夫、可确定性的跳步采样过程，从而在不重新训练模型的情况下减少采样步数；它显著加快了扩散模型采样，但本质上仍然是迭代式去噪，而不是一步直接生成。
    - DDIM 每一步先用噪声预测网络从 xt 估计 x^0，再按照目标时间步 s 的噪声比例，将 x^0和预测噪声 ϵ^重新组合成 xs，因此可以从 t 直接跳到任意更早的 s < t。

### DDDM - Directly Denoising Diffusion Models
- DDPM 学的是局部噪声预测，需要多步反向去噪；DDDM 试图直接学习更强的去噪映射，使模型可以支持一步或少步生成。
- 问题出发点：能不能不依赖精心设计 sampler，也不依赖预训练教师模型蒸馏，而是让模型本身学会**更直接的去噪生成能力**。论文摘要中明确说，DDDM 面向 few-step generation，同时仍保留 multistep sampling；它不需要 delicately designed samplers，也不需要对预训练模型做 distillation（蒸馏）
- Abstract
    - 目标：让 diffusion model 支持 few-step / one-step generation，同时保留 multistep sampling。
- Introduction
    - 传统 diffusion model：生成质量高，但通常需要多步反向去噪。采样成本高，推理慢。
    - DDDM 作者强调它不依赖精心设计 sampler，也不依赖对预训练模型的蒸馏
    - DDDM 的动机：与其只在采样阶段压缩 DDPM 的反向链，不如在训练阶段让模型学习更直接的去噪目标，从而支持 one-step/few-step generation。
    - DDDM 希望把 diffusion model 从“逐步局部去噪”推进到“直接面向生成目标去噪”，使少步生成不完全依赖外部 sampler 或 teacher distillation。

- Method
    - 不再只是让模型预测当前噪声；而是让模型 conditioned on an estimated target，学习更直接的去噪映射。
    - DDDM 训练 diffusion model 时使用的 estimated target 是由自身先前训练迭代生成的
    - DDDM 在训练阶段通过引入 estimated target 进行条件化训练，使模型学习从噪声状态到目标估计的直接去噪关系（学习直接去噪），而不是单纯重复 DDPM 的局部噪声预测。
    - 学习直接去噪到 estimated target
    - 训练范式本身支持直接去噪
    - 模型训练时就利用 estimated target 学直接去噪，采样时可以一步或少步生成，并可利用前一步生成结果迭代改进。

- 误差计算
    - Pseudo-LPIPS
    - DDDM 不只是改采样，还设计了用于直接去噪训练的 loss，使模型输出更接近感知意义上的目标图像。

- 总结
    - DDDM 试图跳出 DDPM/DDIM 依赖局部噪声预测和采样器压缩的路线，通过 estimated target 条件化的 directly denoising 训练，让 diffusion model 同时具备 one-step、few-step 和 multistep 生成能力；它的核心价值在于把加速能力更多地放进模型训练和去噪目标本身，而不是只依赖外部 sampler。

### uDDDM - Unified Directly Denoising for Both Variance Preserving and Variance Exploding Diffusion Models
- uDDDM 是 DDDM 的扩展版。原始 DDDM 主要展示了在 VP，Variance Preserving 场景下，直接去噪模型可以做 one-step / few-step generation；uDDDM 则进一步提出一个统一框架，使 direct denoising 同时适用于 VP 和 VE，Variance Exploding 两种扩散模型，并提出 adaptive Pseudo-Huber loss 来替代 DDDM 中可能带来评估偏差的 Pseudo-LPIPS loss。论文还证明了模型解路径的存在唯一性，以及采样路径的不相交性质。
- VP - Variance Preserving diffusion
    - 前向加噪过程中，数据逐渐变成高斯噪声，但整体方差形式被设计得相对稳定
    - DDPM 常见形式可以看成 VP 类扩散模型
    - 可以粗略理解为：xt=保留一部分原图+加入一部分噪声
    - 随着 t 增大，原图成分减少，噪声成分增加，但整体过程是“方差保持式”的设计。

- VE - Variance Exploding diffusion
    - 前向过程中不断往数据上叠加强度越来越大的噪声，噪声尺度随时间增长，方差会越来越大。

- uDDDM 为什么要统一 VP 和 VE？
    - 因为原始 DDDM 已经证明在 VP 场景下 direct denoising 有效，但扩散模型不只有 VP，还有 VE。uDDDM 的目标就是：
    - 不让 direct denoising 只适用于某一种噪声调度/扩散设定，而是构造一个可以同时覆盖 VP 和 VE 的统一公式与训练框架。
    - 论文明确把贡献之一写成：提出 uDDDM，一个支持 VP 和 VE cases 的统一框架。

- Abstract
    - uDDDM 解决的是 DDDM 只主要展示在 VP 场景下有效、框架不够统一的问题，同时解决 DDDM 使用 Pseudo-LPIPS loss 可能引入评估偏差的问题。
    - uDDDM 是 DDDM 的统一化和改进版。DDDM 证明 direct denoising 在 VP 场景下有效；uDDDM 把这种思想推广到 VP 和 VE 两种扩散设定，并改用 adaptive Pseudo-Huber loss

- 和 DDDM 相比新增了什么
    - 相比 DDDM，uDDDM 新增的是：第一，把 direct denoising 从 VP 推广到 VE；第二，为 VE 情况设计更稳定的表达方式；第三，用 adaptive Pseudo-Huber loss 替代 Pseudo-LPIPS；第四，给出更明确的理论性质证明

- uDDDM 训练流程是什么？
    - 训练时，从数据集中随机采样 x0，随机采样时间 t，根据 VP 或 VE 的重参数化公式生成 noisy sample，然后用网络预测 direct denoising target；loss 由 guiding loss 和 iterative loss 自适应组合。论文 Section 3.4 明确说，每个数据样本从数据集随机选择，然后随机采样 t，得到对应 noisy variant，并对 VP 和 VE 使用重参数化技巧
Training:
1. 采样真实图像 x0
2. 随机采样时间步 t
3. 根据 VP 或 VE 公式构造 noisy sample xt
4. 用网络预测 clean initial state / direct denoising target
5. 计算 adaptive loss：
   guiding loss：预测值接近真实 x0
   iterative loss：多次预测保持自一致
6. 更新网络参数

- uDDDM 采样流程是什么？
    - 采样时，从噪声出发，模型直接估计 clean state；one-step 时只做一次估计，multistep 时则把上一步生成结果继续作为迭代 refinement 的输入，多次改进估计。它保留了 DDDM 的特点：少步可生成，多步可进一步提升质量。
Sampling:
1. 从初始噪声采样 xT
2. 输入模型，得到 clean estimate
3. 如果 one-step：直接输出
4. 如果 multistep：
   重复使用上一轮估计继续 refinement
5. 输出最终图像

- 总结
    - uDDDM 将 DDDM 的 direct denoising 思想从 VP 扩展到 VP 与 VE 的统一框架，并通过 adaptive Pseudo-Huber loss 在“接近真实解”和“迭代稳定性”之间动态平衡，从而实现高质量 one-step generation，并在 multistep refinement 下进一步提升生成质量。
    
- DDPM/DDIM 主要围绕采样链加速，DDDM/uDDDM 则把加速能力写进直接去噪目标本身；uDDDM 的贡献是让这种 direct denoising 不再局限于 VP，而是扩展到 VP 和 VE 的统一框架。