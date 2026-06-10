## Lec 5
### Theorem1
- 在计算能力上，NFA 与 DFA 等价。
- language 能被DFA decide 当且仅当 language 能被 NFA decide。
- 证明 NFA 与 DFA 等价
    - DFA 本身就是一种NFA
    - 从$NFA \to DFA$, idea:simulate tree-like computation of NFA
    - 虽然NFA的下一个状态是不确定的，但是可以将可能性的树状图的每一层看作一个状态，这样就得到了确定的下一个状态。
    - 假设当前层的状态集合为$Q$
        - $\forall q \in Q$, if $(q,0,q') \in \delta$, then $q'$ is in the next layer $Q'$
        - for some $q' \in Q'$, if $(q',e,q") \in \delta$, then $q"$ is in the layer $Q'$
        - $p \in K, E(p) =  \{p\} \cup \{q:(p,e^n(可以由多个不需要signal的状态改变),q) \in \Delta\}$
        - $Q' = \cup_{q \in Q} \cup_{p:(q,0,p)} E(p)$
- Example
    - 设 $NFA = (K,S,F,\Delta )$
    - DFA:
        - $K' = 2^K = \{Q:Q \in K\}$
        - $S' = E(S)$ 初始状态+不读signal能到达的状态。
        - $F' = \{ Q \in K: Q \cap F \neq \empty\}$
        - $\forall Q \in K, \forall a \in \{0,1\}, \delta(Q,a) = Q' = \cup_{q \in Q} \cup_{p:(q,a,p)} E(p)$

- #### Corollary
    - A language is regular if and only if it is decided by some NFA。(NFA 等价于 DFA)

### Theorem2
- If A and B are regular, so is AB
- 让NFA去猜切在输入的哪里（也就是哪部分属于A，哪部分属于B）
    - 切：走到N_A的接受状态，在不读symbol的时候，跳转到$N_B$的初始状态，运行$N_B$.
    - 当$N_A$接受的时候，可以选择继续跑$N_A$，也可以跳转到$N_B$继续跑。
        - 如果$N_B$接受，则总体接受。
        - 如果输入属于AB，则一定能走到$N_B$的接受状态。

### Theorem3
- If A is regular, so is $A^* = \{a_1,……,a_k : a_i \in A\}$
![alt text](image.png) 
- 上图，初始状态的改变是为了接受空串。

### Regular expression 正则表达式
- 表达式由*，Union,连接 构成。
- 表达式$R = (0 \cup 1)^*0$ 描述的language为$L(R)$
- $L(R) = (\{0\} \cup \{1\})^*\{0\}$
    - 有任意多个0或者1，最后以0结尾
- 我们称$R describes L(R)$
- 定义是递归定义的，从Base case开始

### Theorem4 递归的规则
- If $R_1,R_2$ are regular expressions, so is $(R_1 \cup R_2)$
- If $R_1,R_2$ are regular expressions, so is $(R_1R_2)$
- $R$ is regular, so is $(R^*)$, $L(R^*) = (L(R))^*$ 
- 优先级（去括号）
    - star > concatenation > union

### Theorem5
- **A language is regular, if and only if it is described by some regular expressions**
- Idea
    - NFA与regular expression的相互转化。
- regular expression \to NFA
    - 01 运用Theorem4得到regular expression, 所以中间有e。
    ![alt text](image-1.png)
    ![alt text](image-2.png)
    - $(01\cup 0)^*$的初始状态是接受状态。

- NFA \to regular expression
    - Elimination of States 状态删除法
    - Given a NFA N, 先做化简为N'
        - N' has no arc entering its initial state
        - N' has only one accepting state, and no arc leaves it
    - Eliminating all state except the initial state and accepting state.      
    - 实际上这是一个动态规划问题
    - Let $N = (K,S,F,\Delta)$
    ![alt text](image-3.png)

### 从 NFA 到 DFA
- 有效方法
    - https://blog.csdn.net/weixin_43655282/article/details/108963761

!!! note Pumping theorem
    Let L be a regular language. There exists an integer $P \geq 1$ sych that $w \in L$ can be divided into 3 pieces $w = xyz$ satisfying:
        - for $i \geq 0$, $xy^iz \in L$
        - $|y| > 0$
        - $|xy| \leq P$ 
    - $\exists P \geq 1$, for any $w \in L$, if $|w| \geq P$, then $\exists x,y,z, w = xyz$, 并且满足上面的三个条件。
    - P 被称为 Pumping length