### 运行时间
!!! note TM的运行时间
    - Let $T:N \to N$ be a function. We say a TM M has a running time T(n) if for every sufficiently large n and every $x \in \{0,1\}^n$, M halts on x after at most T(n) steps.

!!! tip Nice function
    $TIME_{TM}(T(n))$ 中的T需要有三个条件，而满足这三个条件的T被称为Nice function
    - $T(n) \geq n$
    - T(n) is non-decreasing
    - T is computable in T(n) time 

- $TIME_{TM}(T(n))$ = {boolean  Function  F: F  is computable by some TM with T(n) running time}

- $TIME_{TM}(10 \cdot n^3) \subsetneq TIME_{TM}(2^n)$
    - 当n充分大时，$10 \cdot n^3 < 2^n$

- $P = \bigcup_{c= 1,2,3....} TIME_{TM}(n^c)$ 
    - 在多项式时间内可以被计算的函数的集合
- $EXP = \bigcup_{c= 1,2,3....} TIME_{TM}(2^{n^c})$ 
- $P \subsetneq EXP$

!!! note NAND-RAM program的运行时间
    - Let $T:N \to N$ be a function. We say a NAND-RAM program has a running time T(n) if for every sufficiently large n and every $x \in \{0,1\}^n$, it halts on x after executing T(n) lines.

- $TIME_{RAM}(T(n))$ = {boolean  Function  F: F  is computable by some NAND-RAM program within T(n) running time}

!!! note Theorem1
    $$
    TIME_{TM}(T(n)) \subseteq TIME_{RAM}(10 \cdot T(n)) \subseteq TIME_{TM}(T(n)^4)
    $$
    - proof: TM, NAND-TM program and NAND-RAM program 等价。
    - 上式表示，虽然用的模型不同，但是TIME至多相差多项式。表明在多项式意义下，运行时间相同。

- $P = \bigcup_{c= 1,2,3....} TIME_{RAM}(n^c)$ 
    - 在多项式时间内可以被NAND-RAM计算的函数的集合
- $EXP = \bigcup_{c= 1,2,3....} TIME_{RAM}(2^{n^c})$ 
- $P \subsetneq EXP$

#### 工具的获取
- universal Turing machine U
    - U(M,x) = M(x)
- universal NAND-RAM program U
    - U(P,X) = P(X)
- 假设$P(x)$的运行需要$T(|X|)$时间，则运行$U(P,X)$需要$a \cdot |P|^b \cdot T(|X|)$时间
- 其中，$P$ 应该是NAND-RAM program的程序行数

!!! tip $o$
    - 当 $f(n) = o(g(n))$ 时，意味着函数 $f(n)$ 的增长速度严格慢于 $g(n)$ 的增长速度，或者说，随着 $n$ 趋于无穷， $f(n)$ 相对于 $g(n)$ 而言变得微不足道。
    ![alt text](image-36.png)
    - 记忆要点：
        - $f(n) = O(g(n))$：算法最多就是 $g(n)$ 这么快。
        - $f(n) = o(g(n))$：算法肯定比 $g(n)$ 快得多。
    ![alt text](image-37.png)

!!! note TIME hierachy theorem
    - For every **nice** function $T: N \to N$, there is a function $F: \{0,1\}^* \to \{0,1\}^*$ in $TIME_{RAM}(T(n)\log^n) \ 除去 \ TIME_{RAM} (T(n))  $
    - 由此可得，$P \subsetneq EXP$
    - ![alt text](image-34.png)
    - claim1: $HALT_T \in TIME_{RAM}(T(n)\log^n)$
    - claim2: $HALT_T \notin TIME_{RAM}(T(n))$
    - 意义：如果给予图灵机更多的运行时间，它就能解决原本无法解决的更难的问题。
    
- Claim 1的证明
![alt text](image-35.png)

- Claim 2的证明
    - 运用反证法，假设成立。
    - $P1^m$指P作为NAND-RAM Program的编码加上m个1
        - P的编码长度小于 0.1loglog^n
    - 第一种情况不成立的原因：
        如果Q* halts on Q*1^m within ~, 则Q*(Q*1^m) loop, 不停机，显然矛盾。
    - 第二种情况不成立的原因：
        如果Q*停机，最多跑2T(2|P|+m) (nice function)
        - 那么应该会满足第一种情况的条件，所以矛盾
    - 所以假设不成立
![alt text](image-38.png)


- $F: \{0,1\}^* \to \{0,1\}$
- $F_{\uparrow n}: \{0,1\}^n \to \{0,1\}, F_{\uparrow n}(x) = F(x) for \ every \ x \in \{0,1\}^n$
- $F_{\uparrow n} \in SIZE_n (T(n)) if \ needs \ T(n) \ gates$
- $F \in Size (T(n))$ if for every n, $F_{\uparrow n} \in SIZE_n (T(n))$ 
![alt text](image-41.png)

!!! note Theorem2
    $\forall $ nice Function $T: N \to N$, $TIME(T(n)) \subseteq Size(T(n)^3)$
    - TIME更强

![alt text](image-40.png)
- n指限制输入的长度
- 限制输入的长度和运行的步数，可以把图灵机展开为电路

- $P_{/poly} = \bigcup_{c= 1,2,3....} SiZE(n^c)$ 
- $P = \bigcup_{c= 1,2,3....} TIME(n^c)$ 
- $P \subsetneq P_{/poly}$

!!! note Theorem3
    some function in $P_{poly}$ is uncomputable
    ![alt text](image-43.png)
    - 抹掉最高位1
