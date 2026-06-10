### Class 12
!!! note Cook-Levin theorem
    `3SAT` 是 NP-完全问题。需要证明
    - $3SAT \in NP$
    - $\forall F \in NP, F \leq_p 3SAT$
    - 具体的方法如下
        - 构造两个新的函数，使用两次归约。
        - $\forall F \in NP, F \leq_p NANDSAT \leq_p SAT \leq_p 3SAT$
    - ![alt text](image-57.png)
    - $SAT$: 对`clause`中的`literal`的数量不做约束，这样的CNF是否是可被满足的？

!!! tip $NANDSAT \leq_p SAT$
    ![alt text](image-58.png)
    - NAND program 转换为 CNF 形式
    - P is CNF 是何意味啊？
        - 合取范式

!!! tip $SAT \leq_p 3SAT$
    ![alt text](image-59.png)
    - 我觉得存在问题

!!! tip $F \leq_p NANDSAT$
    ![alt text](image-60.png)
    - 从 $F \in NP$出发，构造一个$V$，固定$x,a$，将loop 展开

!!! note 如何证明一个问题是$NP-complete$的呢？
    - $G \in NP$
    - $3SAT \leq_p G$
    - 因此，$Subset \ Sum$ 是 $NP-complete$ 的。

!!! tip $Indepent \ Set$ 是 $NP-complete$ 的
    - 定义
    ![alt text](image-61.png)
    - 证明
    ![alt text](image-62.png)