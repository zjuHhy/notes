### 系统复习
- 硬件
- CPU Performance
    - CPI
- Amdahl's law
- 五级流水线
    - dependences & hazards(*)
    - Data hazard
- Dynamic scheduling
    - 乱序执行
    - Score-board
    - Tomasulo's algorithm
        - rename
        - common data bus 做广播
        - Hardware-based Speculation(多了ROB)
        - Tomasulo with Record Buffer

- Memory Hierarchy
    - Cache
    - Memory controller
    - Four questions(*)
        - write back/write through
    - AMAT
    - 四种流水线
    - SIMD/MIMD
- SIMD(*)
    - Vector processor
    - Array processor

- MIMD(*)
    - memory consistency不考
    - 
    - UMA & NUMA
    - Memory consistency and cache coherence(*)
        - Snopping
        - MSI Protocol
        - MESI Protocol

- 软件
- Main Memory
    - MMU
    - Memory allocation
    - Fragmentation
    - Paging
        - page & frame
        - page table
        - translate
        - 有内部碎片
        - 页表的硬件支持
        - PTBR 存物理地址
        - TLB
        - EAT(Effective access time)
    - Memory protection
        - protection bits
        - Hierachy pgtbl
            - 多级页表
            - 哈希页表
- Virtual memory
    - demand paging
    - page fault
    - page replacement
- Mass-Storage Structure
    - 机械硬盘
    - 磁盘调度算法
- I/O systems
    - Polling & interrupts
    - DMA
- 文件系统
    - interface
        - File
            - create
            - 分配FCB
        - Directory
        - Protection
            - ACL(细粒度)
            - Unix Acess Control
    - 实现
        - on disk & in memory
        - FCB file metadata
        - Directory
            - file name / associated inode numbers
        - In memory file system structure
        - 多级索引
        - VIRTUAL file system
            - 在内核中实现不同文件系统做的抽象
- Disk Block Allocation
    - 连续分配
    - 链接分配（ptr）
    - 索引分配（块中存的都是指针）
    - combined schema


### 系统复习2
- 量化分析方法
    - CPU性能公式
    - make the common case fast Amdare's law 加速在·系统运行过程中占比比较高的部件
    - Cache performance以及相关的4个问题：cache 寻址，cache做块替换，cache的写策略

- CPU time
![alt text](image-106.png)
![alt text](image-107.png)

- Amadahl's law
    - 整体加速比和局部加速比之间的关系
![alt text](image-108.png)

- 五级流水线指令并行
    - 顺序中只存在RAW的Data Hazzard
    - 在乱序中，才会出现WAR,WAW Data Hazzard, 为什么？
    - 在乱序的过程当中，会由于name dependence产生冒险
    - 由CPU检测Data Hazzard,怎么检查？三种算法。
    - 顺序，乱序，重命名的发生，必考。
![alt text](image-109.png)

- Data Hazzard
![alt text](image-110.png)

- Dynamic Scheduling的三种算法
- Scoreboard stall，依赖于部件
![alt text](image-111.png)

- 托算法 必考
- 绿色部分是做性能优化和实现乱序的部分。
- 按顺序进入保留站就完成了重命名。
- 实现扩容和重命名
- 在执行的过程中是乱序的
![alt text](image-112.png)
![alt text](image-113.png)

- 考
- Hardware-Based Speculation
- 增加了ROB，ALU运算结果传输到ROB，而不是结果寄存器。
- ROB起到buffer加速和重排序
- 顺序进入，乱序执行，顺序提交
![alt text](image-114.png) 

- 必考cache
#### Memory Hierechy
- Cache的4个问题
![alt text](image-115.png)
- Cache 性能提升的方法
![alt text](image-116.png)

- Normal pipeline CPI = 1, 其他三种CPI < 1

#### Parallel Architectures
- SIMD, MIMD
- 向量处理机和阵列处理机
![alt text](image-117.png)
- SIMD 对向量处理做加速
- 互联网络中的互联函数，不是重点，有1道选择题
- MIMD - cache conherency
    - Snoop MSI协议
    - 目录协议DSP不用复习，重点复习监听协议
    - Snoop状态转换
    - MSI protocol复习例题 - 重点 
        - core中cache block的变化以及什么时候要写回memory,读到和写的值
    - MESI 可能考。

#### 操作系统
- 虚拟内存（页表），文件管理系统 两道大题
- Page table quiz
    - 32 va format(10 + 10 + 12)
    - 39 va format  (9 * 3 + 12)
    - VA format, 考riscv format，要会用，特别是lab3
    - 用va 算出entry的地址，entry中存什么内容
    - page table walk的形式，算index(VPN), 算出地址，pagetable entry中的内容。

- File system
    - Inode 大题
    - 存储的方式
        - 连续存储，link存储，index存储优缺点。
    - Index allocation
    ![alt text](image-118.png)