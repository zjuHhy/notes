## Hardware-Based Speculation
- #### 在Tomasulo算法的基础上加上ROB(Reorder Buffer)的支持，使得乱序后的指令可以被重排序，乱序执行，顺序完成。
- #### Tomasulo算法，通过增加buffer,对只是名相关的寄存器或存储器传入的数据进行重命名。

## Superscalacr & VLIW
#### Superscalar: 超标量，是指在一个时钟周期内，多个指令可以同时流出和执行。
* 超标量与动态调度
* ROB(Reorder Buffer) 在多流出中也会提高效率，通过前瞻机制减少stall的次数。

#### VLIW: 矢量化指令集，是指将多个指令打包成一个指令，在一个时钟周期内执行多个指令，通常是几条不同操作的语句，并行执行。
* 大多在编译阶段将指令放入操作槽中，保证操作槽中的指令可以在EX阶段并行。
```
loop:
fld f0,0(x1)
//stall +1
fadd.d f4,f0,f2
//stall +2
fsd f4,0(x1)
addi x1,x1,-8
bne x1,x2,loop
```
* 将addi 放到fld 之后执行，减少一次stall
* 将loop展开，使用VLIW算法。
* 问题：
    * 指令过长，并行难度大
    * 指令槽填不满，影响效率
    * 打包的硬件实现复杂

### Super pipeline 超流水
* #### 每<1拍流出一条指令,需要软硬件的结合。
* #### R4000 Pipeline Structure
