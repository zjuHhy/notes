## Lec4
### Language
- 定义：是某个字母表$\Sigma$上所有有限字符串的集合$\Sigma^*$的子集。
    - $\Sigma$ 可以等于 $\{0,1\}$ 或 $\{a,b\}$ 或 $\{a,b,c\}$ 或 $\{a,b,c,d\}$ 等等。
    - 计算函数和判定字符串是否属于某个language是等价的。
    - example

### DFA
- deterministic finite automation - 确定性有限自动机
- 定义
    - DFA M = (Q, $\Sigma$, $\delta$, $q_0$, F) = (K,S,F,$\delta$)
        - Q: 有限状态集合
        - $\Sigma$: 有限输入字母表
        - $\delta$: 转移函数，$\delta$: Q x $\Sigma$ -> Q 
            - 根据当前的状态和输入决定下一个状态
        - $q_0$: 初始状态，$q_0$ $\in$ Q
        - F: 接受状态集合，F $\subseteq$ Q
    - **accept & reject**: 如果输入的字符串到最后，使得DFA处于一个可接受的状态，则称DFA接受该输入，否则称DFA拒绝该输入。
    - DFA $M$ computes a boolean function $f$ if $M$ accepts an input string $w$ if and only if $f(w) = 1$.
    - DFA $M$ decides a language $\mathcal{L}$ if $M$ accepts $x$ if and only if $x$ $\in$ $\mathcal{L}$.
    - 形式语言：$\mathcal{L}$ = $\{w \in \Sigma^* | M(w) = 1\}$
    - 确定性：意味着，任意状态，对于任意输入字符，都能确定下一个状态或者直接死机（空集）。
- #### 判定
    - $L(M)$判定的language是$\{w \in \Sigma^* | M(w) = 1 or M accepts w\}$.
    - 一个DFA**只判定一个**Language
    - 能够被DFA判定的**language**，我们称为**regular language**。

- #### 例子
    - {e} 这是空串，不是空集

- #### Regular
    - DFA能够被编码，所以是可数的。
    - Language无穷多，且不可数
    - 所以存在unregular language

#### Theorem 
- If $A$ and $B$ are regular languages, then $A \cup B$ is regular, the same as $A \cap B$.
    - 构造一个M并行跑A和B的DFA，只要有一个接受即可
- If $A$ and $B$ are regular languages, then $AB$ is regular.
    - 当A accept，转移到B的initial

#### NFA 
- nondeterministic finite automation - 非确定性有限自动机
- 特征
    - 下一个状态不确定，下一个状态可能是0或多个。
    - e-transition: 空输入，即不读signal时也可以改变状态。
    - $N = (K, \Delta, S, F)$
    - $\Delta \in $: K x $\Sigma = \{0,1,e\}$ x K
        - (q_0, 0, q_1)
- #### Accept or reject
    - 对于同一个input,NFA会出现多种情况
    - 只要存在一个进程：输入全部读完，且处于accepting state，则NFA接受该input
    - NFA $M$ decides a language $\mathcal{L}$ if $M$ accepts $x$ if and only if $x$ $\in$ $\mathcal{L}$.
