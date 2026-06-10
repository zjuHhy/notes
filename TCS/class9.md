### 什么程序能够输出程序本身的代码？

!!! note Recursion Theorem
    #### For any TM T that takes input $<M>$ and x($<M>$ 是一个TM的编码,x是字符串), there exists a TM R such that:
    - for any $x \in \{0,1\}^*$, $R(x) = T(<R>,x)$
    - 用Recursion theorem证明了HALT is uncomputable
    ![alt text](image-26.png)

!!! note MINIMAL & MINI(M)函数
    #### We say a TM M is minimal if for any M' functionally equivalent to M, $|<M'>| \geq |<M>|$，编码长度最短
    - assume MINI(M) is computable
        - M的编码长度是无限的
        - 即便限定minimal的图灵机，其数量也是无穷的，因此一定能找到$S$满足图中的if条件
    ![alt text](image-27.png)

!!! note Fixed pointed Theorem
    #### Let $t: \{0,1\}^* \to \{0,1\}^*$ be computable. There is a TM F such that $t(<F>) = <M>$ for some M functionally equivalent to F
    - 解释：F通过函数变换之后，输出的图灵机的功能没有发生变化。
    - 需要假设 如果$<F>$(t的输入) is invalid encoding（不是一台图灵机的有效编码），则认为它描述了一台立刻停机的机器。describes a TM that halts immediately. 
    - 显式构造F
    ![alt text](image-29.png)

!!! note Godel's incompleteness theorem
    #### For some $I^\~\$, there is no complete proof system.
    ![alt text](image-28.png)
    - statement : 证明对象
    - proof : 推导过程 a string t
    - 即使effective and sound,也可以找到一个proof \in I^~,使得输出为0.
    ![alt text](image-30.png)
    - 假设现在在并行做两件事
        - i. run M on 0
        - ii.let X = "M does not halt on 0".
            - for $t \in \{0,1\}^*$ in increasing length
                - V is complete
                - run V(x,t)
                - if V(x,t) == 1
                    - return 0(M does not halt on 0)
        - 两个进程不可能都halt,也不可能都不halt

#### Quantified Integer Statement
- a statement 包含 integers, integer variables and logicalconnectives(AON),+,-,=, \forall, \exists

- ![alt text](image-31.png)
    - 费马大定理（Ferma's last theorem）
    - 当n>2时,$a^n+b^n=c^n$不存在正整数解。

- ![alt text](image-32.png)
    - Tuin Prime Conjective
    - 孪生素数猜想

!!! note EVAL is incomputable
    #### Given a quantified integer statement $\Phi$, is $\Phi$ true or false? 这个问题是不可判定的
    - 换言之
        ![alt text](image-33.png)
    - 证明很复杂，不在此处展开。

!!! note Theorem
    Let $I^~$ be a set of all true quantified integer statements. Then there is no complete proof system for $I^~$.
    - 对于任意的证明系统，总是能找到一个quantified integer statement $\Phi$，使得$\Phi$既不能被证明也不能被证伪。
    - 证明：
    $\exists$ complete proof system V for I^~ $\to$ HALTONZERO is computable
    - 与Godel's incompleteness theorem的证明过程很像