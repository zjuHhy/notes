### GPU
- Why GPU?
    - 对算力的要求日渐增加
- CPU
    - core 数量少，能力强
    - cache大以降低内存访问延迟
    - 内存大但慢
- GPU
    - core 数量极多
    - cache相对小
    - 内存小但快
- Relationship
    - GPU 插在CPU的PCI插口上
    - 通过PCI bus 沟通
![alt text](image.png)

- GPU核数量众多，如何使用？
    - CPU将任务下放到GPU
    - GPU完成计算
    - 将数据传回CPU
    - CPU跑串行，GPU跑并行

- Programming model(software)
    - 编程模型

- Execution model(Hardware)
    - 硬件执行模型

- 内存增长缓慢的原因
    - DRAM的设计中晶体管和电容已经快要逼近物理极限

- 入门
    - 注意SMP和thread block
![alt text](image-1.png)

- Programming model(software)
    - 循环程序的执行
    - SISD
        - 单指令单数据流
    - SIMD
        - 单指令多数据流
        - 每次迭代是独立的
        - 使用SIMD inst来execute the same instruction from all iterations across different data
        - 对不同数据的所有迭代执行相同的指令
    - Multi thread
        - 每个thread执行一层循环，对不同的数据进行相同的操作
        - SPMD - 单程序多数据流
            - 对不同的数据流执行相同的程序
            - 程序好写
    - PM in CUDA
        - GPU上的编程
        - 最后有cudaDeviceSynchronize()
            - kernel执行完后，所有数据落回CPU中
    ![alt text](image-2.png)
    ![alt text](image-3.png)

- Thread block
    - CUDA 以 thread block为粒度执行
    - 内部有多个thread和共享内存，thread可以并行执行

- First GPU example
    - grid: threads的集合
    - 我们需要将thread传输到GPU的core中
        - 将threads组合成blocks
            - blockidx：block的序列号
            - blockdim：block的数量
            - 每个block内部都有独立的threadidx
    - CPU端的代码
        - ![alt text](image-4.png)
        - cudaFree(A_d)
    - GPU端的代码
        - ![alt text](image-5.png)
    ![alt text](image-6.png)
    - 边界处理
        - 多增加一些thread，向上取整，确保所有数据都被处理
        - 访问边界，禁止多余线程访问越界内存
- Image layout
    - 铺开
    - ![alt text](image-7.png)

#### SIMT & Warp
- 抽象层级
    - ![alt text](image-8.png)
- Why SIMT and Warp?
    - Reduce GPU scheduling overhead
    - 减少调度的开销
- SIMT
    - Single Instruction multiple thread
    - 16 CUDA cores in a SM 共同执行
- Warp
    - 32 个连续的threads组成一个warp
    - A thread block分成多个warps以执行SIMT
    - A set of threads 执行相同的指令（at same pc）
    - SIMT和Warp的相对关系
    - 硬件可以快速切换不同 Warp，隐藏访存延迟（延迟隐藏）。
    - SIMT Pipeline 负责将各个 Warp 的指令派发到空闲的 CUDA 核心上
    - 在 SIMT 硬件上，Warp 是真正的执行单元。软件上看起来独立的线程，在硬件中被捆绑成 Warp，共享指令流，并由流水线中的 CUDA 核心（例如 16 个一组）以锁步方式完成实际运算。
    - Warp独立执行，调度由上层决定
    - Warp数大于FU数目，因为Warp的调度需要时间，数目更多可以保证运算的并行度
- Why SIMT and Warp?
    - 单独调动单个GPU的核开销大
    - Reduce GPU Scheduling overhead

- SIMD和SIMT
    - SIMD
        - 单独写SIMD特有的代码
    - SIMT
        - 使用scalar insts，不需要特殊的指令
    - SIMT的优点
        - ![alt text](image-9.png)

- Threads条件跳转
    - branch divergences occurs when threads inside warps branch to different execution paths.

- 尽量让warp中的threads同时干活或者同时不干活
