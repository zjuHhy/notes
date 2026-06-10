## Review
- 考试
    - 名词解释
    - 选择题
    - 大题
        - 简答题
        - 
        - 
    - 课程评价
        - 认真回答(30字)

- 1. 基本概念
- 2. 学习方法 联邦学习
- 3. 都要学 非合作博弈考所有
    - 纳什均衡
- 4. 合作博弈： 三个人的hehe沙普利值
- 5. 多臂老虎机：概念和结论，简答 ？的地方
    - 结论，如MWU是无憾算法
- 6. 拍卖
- 7. 无套利 去年的作业题
- 8. 贝叶斯劝说

- 信息无套利原则
![alt text](image-94.png)
- 组合无套利原则
![alt text](image-95.png)

### lec03
- 边际效用递减规律
- 效用最大化问题
    - 效用函数求解最大值
- 市场出清
- 社会福利
- 看不见的手
- 市场失灵-垄断等
- 3. 占优策略均衡
    - 严格占优
    - 严格劣策略
        - 剔除严格劣策略
    - 弱占优
        - 剔除弱劣策略的顺序可能会影响结果
- 4. 纳什均衡
    - 最佳应对
    ![alt text](image-96.png)
    ![alt text](image-97.png)
    - 离散策略求解
    - 连续策略求解：古诺竞争
        - 求导取效用函数的最大值

### lec04
- 1. 混合策略纳什均衡
    - 混合策略
        - 行动集上的概率分布
        ![alt text](image-98.png)
        - 效用函数的变化
        ![alt text](image-99.png)
        - 混合策略纳什均衡
        ![alt text](image-100.png)
            - 使用最优反应法求解
            ![alt text](image-102.png)
        - 无差异原则
        ![alt text](image-101.png)
            - 当确定使用混合策略后，选择两个策略的效用应该相同，否则最有效用下，因该转变为纯策略。
        - 纳什定理等定理
        ![alt text](image-103.png)
- 2. 完全信息动态博弈
    - 子博弈完美均衡
        - 充分条件
        - 逆向归纳法
            - 定理：每个有限完美信息扩展式博弈都至少有一个子博弈完美纯策略均衡。
        - 产量领导模型（斯塔克尔伯格模型）
- 3. 不完全信息博弈
![alt text](image-104.png)
    - 不完全信息古诺竞争
    ![alt text](image-134.png)
    ![alt text](image-135.png)
    ![alt text](image-136.png)
    ![alt text](image-137.png)
### Shapley值计算
![alt text](image-105.png)

### 多臂老虎机算法基础与应用
- 1. 随机多臂老虎机
    - 遗憾
    - Hoeffding 不等式
    - 贪心算法
    - 𝜀-贪心算法
    - 上置信界算法
    - 汤普森采样算法
- 2. 对抗性多臂老虎机
    - 遗憾
    - 跟风算法（Follow-The-Leader, FTL）
    - MWU 算法对于任意的代价序列都是无憾的
- 3. 多臂老虎机的应用
    - 动态定价
    - 二分算法
    - 改进算法

### Lec 07: 拍卖与机制设计基础
- 1. 拍卖理论基础
    - 二价拍卖是诚实占优的
    ![alt text](image-106.png)
    - 第一价格拍卖不是诚实占优的
    - 第一价格拍卖的均衡
    - 收入等价定理
    ![alt text](image-107.png)
- 2. 机制设计基础
    - 直接显示机制
        - 激励相容
    ![alt text](image-108.png)
    - 显示原理
    ![alt text](image-109.png)
    - 迈尔森引理
    ![alt text](image-110.png)
- 3. 福利最大化机制设计
    - VCG机制
    ![alt text](image-111.png)
    - 二价拍卖是 VCG 机制在单物品拍卖下的特例
    - VCG 机制的性质 
        - VCG 机制是 DSIC 的。
        - 使得社会福利最大化
        - 在 VCG 机制下，每个参与人的支付必定是大于等于 0 的，
        - 个人理性（individual rationality），通常简称为 IR
        ![alt text](image-112.png)
        - 增加竞拍者会减少单物品二价拍卖的收益

### Lec 08: 最优机制
- 1. 虚拟福利最大化
    - BIC 迈尔森引理
    ![alt text](image-113.png)
    - 合理的机制
    ![alt text](image-114.png)
    - 转化为虚拟福利最大化问题 的过程
    - 虚拟估值
    ![alt text](image-124.png)
- 2. 最优机制
    - 虚拟福利最大化的解 
    - 正则化条件
    ![alt text](image-115.png)
    - 为什么最优机制能打破收入等价原理的限制，获得更高的收益？
        - 通过引入保留价格等工具，进行收益与风险的权衡，从而获得超越该基准的更高期望收益
        - 最优机制的“魔法”不在于凭空创造价值，而在于更精明地利用了关于竞拍者估值分布的信息，通过牺牲部分成交概率来换取更高的成交价格，从而在期望值上战胜了那些为了保证成交而不敢“要价”的传统机制。
- 3. 拍卖与数据定价
![alt text](image-116.png)
![alt text](image-117.png)
![alt text](image-118.png)
![alt text](image-119.png)
![alt text](image-120.png)
![alt text](image-121.png)
![alt text](image-122.png)
![alt text](image-123.png)

### Lec 10: 贝叶斯劝说
- 部分诚实推荐
![alt text](image-125.png)
- 贝叶斯公式
![alt text](image-126.png)
- 贝叶斯可行
![alt text](image-127.png)
![alt text](image-128.png)
![alt text](image-129.png)
- 一个贝叶斯可行的后验概率分布的分布 𝜏 一定对应一个信号机制
![alt text](image-130.png)
- 显示原理
![alt text](image-131.png)
- 凹包络
![alt text](image-132.png)
![alt text](image-133.png)
- 信息的价值