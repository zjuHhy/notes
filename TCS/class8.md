### Universal Turing machine
!!! note Universal Turing Machine
    模拟其他图灵机的运行，以$(M,X), M为图灵机的编码，X为输入$为输入

!!! note "Church-Turing thesis"
    - 某个问题能否计算等价于这个问题能否被Turing machine计算

!!! note
    - 存在一个布尔函数 $F^* : \Sigma^* \to \{0,1\}^*$ ，is not computable by any Turing machine.
    - 布尔函数的集合不可数
    - Turing machine的集合可数
    - ![alt text](image-12.png)
    - 对角化
        - 对角线取反
        - ![alt text](image-13.png)

#### Halting problem
- Given a TM M and a string X , does M halt on X?
![alt text](image-14.png)

!!! note “Halt”
    - 停机就是Turing machine能够停止行动给出1或0的输出，而不是一直死循环。
    - HALT(M,X) is uncomputable. 特殊的例子可计算
    - 证明
        - ![alt text](image-15.png)

#### HALTONZERO
![alt text](image-16.png)
- 使用反证法
    - 假设HALTONZERO是可计算的，比如说被M_Z计算，将M_Z当作一个黑盒，计算HALT Problem

#### ZEROFUNC
![alt text](image-17.png)

!!! note "reduction 归约"
    - F 归约到 G，G的难度要大于F
    - ![alt text](image-18.png)

#### Rice theroem

!!! tip "Rice theroem"
    - If property P is semantic and non-trival then P is uncomputable.
    - 任何P是不可计算的
    - P(M)
        - ![alt text](image-20.png)
    - 给一段程序，对于输入和输出，问两者之间是否存在某种关系的这类问题都是不可计算的

- functionally equivalent
    - 两个TM在所有输入上都给出相同的输出

!!! info "semantic"
    - semantic 语义
    - ![alt text](image-19.png)
    - 所有functionally equivalent的TM都满足这个性质

!!! info "non-trivial - 非平凡"
    - 不一致
        - 存在TM满足，存在TM不满足
    - ![alt text](image-21.png)

