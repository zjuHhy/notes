### NP & P & EXP
- 上节课介绍了三个复杂类
    - P EXP P_poly
    - Time hieracy theorem

!!! note 3SAT
    ![alt text](image-44.png)
    - 变量
    - literal : 变量及变量的否定
    - clause : 3个literal的或

!!! note 01EQ
    - 方程中的常数都是非负整数
    - 方程组变量系数为0 or 1
    - 问方程组是否有{0,1}可行解
        - 变量为{0,1}变量
    ![alt text](image-45.png)

!!! note Subet Sum
    ![alt text](image-46.png)

!!! tip polynomial reduction
    ![alt text](image-47.png)
    - $F \leq_P G$
        - G 比 F 更难

!!! note Lemma
    - If $F \leq_P G$ ,且$G \in P$，则$F \in P$, 即F可在多项式时间内运行，而且G 比 F更难
        - proof
        ![alt text](image-48.png)
    - If $R_1 : F \leq_P G$ and $R_2 : G \leq_P H$, then $R_2R_1 : F \leq H$
        - 传递性

!!! tip $3SAT \leq_P 01EQ$
    - 3CNF 如何转化为方程组
    - proof
    ![alt text](image-49.png)
    ![alt text](image-50.png)
    ![alt text](image-51.png)

!!! tip $3SAT \leq_P Subset Sum$ 
    - 由于传递性，只需证明$01EQ \leq_P Subset Sum$ 
    - 下方的x取0 or 1,等价于取元素
    - 将向量看为进制，但是存在进位问题，所以需要进制足够大
    - ![alt text](image-52.png)

!!! note Verifiable 可核定的
    ![alt text](image-53.png)
    - 对于一个statement,存在一个证明系统和一个证明，通过系统证明为真，而且证明不能太长，长度有限制。
    - example
    ![alt text](image-54.png)

!!! tip NP
    - $NP$ = the set of all boolean functions that can be polynomial time verifiable

!!! note Lemma3
    $P \subseteq NP \subseteq EXP$
    ![alt text](image-56.png)
    - 第二个证明，存在验证，但是proof是有长度限制的，所以直接枚举就可以。这里设$|t| \leq |x|^a$.

!!! note Theroem
    $3SAT \in P$ iff $P = NP$

!!! note Definition of NP-complete and NP-hard
    ![alt text](image-55.png)

!!! tip Lemma4
    Let G be a NP-complete function, if $G \in P$, then $P = NP$

!!! tip Cook-levin theorem
    $3SAT$ is $NP-complete$.

!!! tip poly(n)
    若某个算法的运行时间是 $poly(n)$，意思是运行时间是 $O(n^ k)$ 对某个常数$k$。