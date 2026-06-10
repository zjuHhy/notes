## 命题逻辑

### 蕴含 $\to$
只有当前件为真并且后件为假时该命题为假。这种性质的蕴涵也称为实质蕴涵。$P \to q$可读成`p实质蕴涵q`，也可读为`如果p那么q`。

### 命题语言 $L^p$
* 表示命题语言的命题符号：p,q,r。特别地，$\bot$表示永假命题，$\top$表示永真命题。
* 表示联结词的符号：$\lnot,\land ,\lor,\to,\longleftrightarrow$

### 表达式与公式
* 表达式：有限的符号串，则命题公式、公式可被形式化定义如下：
* 命题符号是公式，称为原子公式
* 若$\phi,\psi$是公式，则$(\lnot \phi)， (\phi \land \psi),(\phi \lor \psi),(\phi \rightarrow \psi),(\phi \longleftrightarrow \psi)$是公式。
* 有限次使用（1）（2）的是公式。

### 真假赋值
* 我们需要注意公式本身并没有真假值。
* 真假赋值：以所有命题符号位定义域，真假值{0,1}为函数的值域。用$v(p)$或者$p^v$表示真假赋值$v$给公式$p$指派的值。
* 给定`原子公式`的真假赋值，其他公式的真值由联结符号的含义确定。
![alt text](image.png)
### 给定一组集合$\Phi$,则$\Phi^v=1$表示$\forall \phi \in \Phi,\phi^v = 1$。

### 公式的分类
* 对于一个含有n个原子公式的复合公式有$2^n$种真假赋值，根据这些真假赋值的公式真值结果将命题分为三类。
![alt text](image-1.png)

## 可满足性（important）
* 由此定义公式的可满足性。给定命题公式$\phi$,$\phi$是可满足的如果
$$
\exists v, \phi^v = 1
$$

### 逻辑推论
* 给定一组命题公式$\Phi$和一个命题公式$\phi$，$\phi$是$\Phi$的逻辑推论当且仅当
$$
\forall v, \Phi^v = 1 \to \phi^v =1
$$
记作$\Phi \vDash \phi$
* 当$\Phi^v = 0$时，$\phi^v$的真假值不做要求，即可以为真，也可以为假，不关注$\Phi^v = 0$时的真假。
* 逻辑推论$\Phi \vDash \phi$是否成立只与$\Phi$中公式和$\phi$的形式有关，而和其中表示命题的具体内容/真假赋值无关。
* 特别地，$\vDash \phi$当且仅当
$$
\forall v,\phi^v = 1
$$
由此定义命题$\phi$的有效性。

### 有效性
* 给定命题公式$\phi$,$\phi$是有效的如果$\vDash \phi$
![alt text](image-2.png)

![alt text](image-3.png)
![alt text](image-4.png)

### 语义等价
* 给定命题公式$\phi,\psi$,两者语义等价当且仅当
$$
\phi \vDash \psi \land \psi \vDash \phi
$$
记作$\phi |=| \psi$
![alt text](image-5.png)

### 等价关系
![alt text](image-6.png)

### 范式
* 子句
* 子句的文字`literal`，为原子公式或原子公式的否定。
* 注意可能既是析取范式也是合取范式。
![alt text](image-7.png)

### 形式推演
* 通过建立推演规则，从一组前提出发，得到结论。
![alt text](image-8.png)
* #### 前提到结论是形式可推演的
![alt text](image-9.png)

### 推理系统的性质
![alt text](image-10.png)

### 消解原理
* 消解推理系统：在进行形式推演前，将相关公式转化为合取范式。
![alt text](image-11.png)

![alt text](image-12.png)

![alt text](image-13.png)