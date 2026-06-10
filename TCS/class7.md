### Turing machine
#### Turing machine
- write a symbol to to the current cell on the tape
- move the head left or right or stay or halt(停机)
- Definition
    - A Turing machine M = $(K, \Sigma,s, \delta)$
    - $K$, a finite set of states - 可以用{0,1,...,k-1}标记
    - $ s \in K$ - 初始状态
    - $\Sigma$, a finite set of symbols - 写在纸袋上的标记，是$\{0,1, |>,\cup \}$
    - $\delta$ - 转移函数，是一个从$K \times \Sigma \rightarrow K \times \Sigma \times \{L,R,S,H\}$的函数，其中$L$表示向左移动，$R$表示向右移动，$S$表示停留在当前位置，$H$表示停机。
        - 根据当前的状态和读到的输入决定下一个状态和写出的符号以及读写头的动作。
    - ex
        ![alt text](image-7.png)
        - 注意不停机就不会有输出

!!! note Computable function
    - A TM M **computes** a function $f : \{0,1\}^* \to \{0,1\}^*$ iff $\forall x \in \{0,1\}^*, M(x) = f(x)$。
    - Computable function的定义：如果一个TM可以计算一个函数，那么它就被称为可计算的函数。
        - 停机并输出
        - 不停机的一定是uncomputable的

!!! Tip 
    - Python 是图灵完备的，TM能做的Python都能做

### NAND-TM programming language
- NAND-TM = NAND-CIRC + arrays + loops 
    - integer value 用作数组下标
    - other: boolean value 布尔值
    - scalars: boolean variables 布尔变量 a b c
    - ![alt text](image-8.png)
        - array 长度正无穷
        - 只能读$A[i],B[i]$，在$i$不变的情况下。
    - X,Y: 输入和输出的字符串
    - MODANDJUMP(a,b): modify i and jump to the first line
        - ![alt text](image-9.png)
    - default value: 所有变量的初始值都是0，除了input x
        - 如何区分空格和输入的0？
            - 空格 - 没有输入 - 在input的array中也是用0表示
            - 我们添加一个标记数组用于区分。
            ![alt text](image-10.png)
    - 整体program如上图。
- Example
![alt text](image-11.png)

!!! note Turing machine and NAND-TM等价
    - states - scalar variables
    - tape - array
    - head{L,R,S} - i{-1,+1,0}
    - M = (K, $\Sigma$, s, $\delta$) - P
    - k states - 01编码为 log^k scalar variables
    - $\Sigma$ - 01编码为 log^|Sigma| scalar variables
![alt text](image-22.png)

#### NAND-TM \to TM
![alt text](image-23.png)

#### NAND-RAM
![alt text](image-24.png)
- 存储word的array用作内存
- k个寄存器
    - 和内存交换数据
    - 随机读取和写入
    - 在寄存器中做运算
    - flow control
        - 条件跳转

- 对应的程序称为NAND-RAM program
![alt text](image-25.png)

!!! note NAND-RAM & NAND-TM
    - NAND-RAM和NAND-TM是等价的