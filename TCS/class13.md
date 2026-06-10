### 引入随机性，随机算法

![alt text](image-63.png)
- 次数相同，但是系数不一定相同，所以存在缺漏。
- 引入随机性，随机取值
    - 出错的概率小于1/100，取决于取值范围

![alt text](image-64.png)
- 将矩阵乘法转换为矩阵向量乘法，降低时间复杂度
- 假设D的第一排的第一个元素不为0
- 注意放缩的假设
- 一次的错误率是1/2，那我们可以独立地多运行k次，k次都失败的概率会大幅降低

!!! note RNAND-TM & Probablist TM
    ![alt text](image-65.png)
    - NAND-TM program + RAND()随机产生0，1，也就是引入随机性，就得到了RNAND-TM program
    - 等价于 Probablist TM，不再是确定性图灵机，下一步的行动不确定。

!!! note 复杂函数类 BPP
    ![alt text](image-66.png)

!!! note Amplication lemma
    ![alt text](image-67.png)
    ![alt text](image-68.png)

!!! note lemma
    ![alt text](image-69.png)
    - 在运行P的过程中，某几步需要产生0/1
    - 在运行P之前，先随机产生r
    - 在跑P的时候，每当需要随机产生0/1，只要查r即可。
    - Q以x,r为输入。

!!! note 复杂函数类之间的关系
    $P \subseteq BPP \subseteq EXP$
    ![alt text](image-70.png)
    - 猜测真实关系如下
    ![alt text](image-71.png)

!!! note Lemma $BPP \subseteq P_{/poly}$
    ![alt text](image-72.png)
    - 所有长度为n的输入失败的概率之和
    - 随机sample r, 对于所有长度为n的输入都成功的概率
        - = 1-至少有一个失败的概率
        - Union bound可得P(a U b) 概率小于 P(a)+P(b)

!!! note Pseudorandom Generator
    ![alt text](image-73.png)
    - G是从$l \to m, l < m$
    - 将random bits 从 m 降到 l，同时约束误差大小
    - Optimal Pseudorandom Generator
        - 希望可以指数量级降低random bits的数量，同时保持很小的误差
        - 猜测存在

!!! note Lemma
    If $P = NP$, then $BPP = P$
    - $p \neq NP$ 和 $P = BPP$其中必有一真。