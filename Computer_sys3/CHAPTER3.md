## Memory Hierarchy
#### 介质有很多层次。
* Register 
* Cache (SRAM)
* Memory
* Storage 硬盘
#### 介质
* Electronic memory
    * SRAM
    * DRAM
        * SDARM 同步存储
    * Flash memory
    * ROM‘只读存储器’
        * EPROM
        * PROM
* Optical memory

* #### 局部性：在任意一段时间内程序都只会访问地址空间中相对较小的一部分。
* #### Temporal locality:时间上的相关性，如果某个东西被访问，他会被倾向于被再次打开；
* #### Spatial locality:空间上的相关性，比如某个空间的内存被访问了，那么他的相邻的空间也会被倾向于被访问；
* #### 考虑性价比。
![alt text](image-2.png)
![alt text](image.png)
* #### CPU直接操作的只是Memory，不会操作Storage，当保存了之后，Memory的东西才会写入Storage；
* #### 如果Memory访问速度太慢了，而CPU的速度太快了，就会加Cache，Cache和Memory的关系和Memory和Storage的关系是差不多的。在提取数据时，先从Cache中查找，如果没有，再从Memory中查找，如果还是没有，再从Storage中查找。
![alt text](image-1.png)

### Cache: 高速缓存，是一种高速存储器，位于CPU和主存之间，用来存储最近访问过的数据，以便快速访问。不再安全。
* 定义：一个隐藏或者存储信息的安全场所，a safe place for hiding or storing things.临时存放数据，由操作系统管理。employ buffering to reuse commonly occuring items

![alt text](image-3.png)

* 等同于人类对仓库的管理。

* Cache Hit:
    * 命中，即Cache中有所需的数据。when the processor can find a requested data item in the cache
    * 命中率：Cache中命中所需数据的比例。
* Cache Miss:    
    * 未命中，即Cache中没有所需的数据。when the processor can not find a requested data item in the cache
    * 未命中率：Cache中未命中所需数据的比例。
    ![alt text](image-6.png)
* Hit rate + Miss rate = 1。
* 优化目标：
    * 提升hit rate，降低miss rate.
    * 缩短hit time。
    * 降低miss penalty。未命中的代价。
    * balance,得到更好的性能。
* Cache的大小：
    * 大小决定了Cache的命中率。
    * 大小越大，命中率越高。

* #### Cache的调度是以块（block）为单位从memory中取出数据的.块的大小对hit rate和miss rate有影响。
![alt text](image-4.png)
![alt text](image-5.png)

### Cache
![alt text](image-7.png)
#### 现行是在CPU范围内做Level 1 Cache的2分层。
#### 实际的Cache设计比`block_size * block_num`更大，会由一些索引标识等信息。
#### Cache设计的四个问题
![alt text](image-8.png)
* a block 怎么映射到高一级的内存？
* 怎么去高一级的内存找相应的block?
* 当Cache满了，哪个现有的块会被replace?
* 在覆写时发生了什么？

### Block Placement
#### Cache 与 Memory 的映射关系。
* Direct mapped：一般都是直接取模当作索引。(下例%8) 空间利用率低，冲突率高。
![alt text](image-9.png)
![alt text](image-10.png)
* Fully Associative：全相连，主存当中的任何一块都可以放到Cache的任何一个位置 。空间利用率很高；寻找的开销比较大，而且实现的算法比较难。
* Set-associative：组相连，几个一组就是几路组相连；Memory中的块通过运算对应到Cache几个块组成的组，可以在对应的Cache组中的随机块。
![alt text](image-11.png)
![alt text](image-12.png)
* N-way Set-associative：N路组相连，Memory中的块通过运算对应到Cache几个块组成的组，可以在对应的Cache组中的随机块。一般来说，n<=4.

### Block Identification
* tag：由于每个cache块中能够保存不同存储地址的内容，所以还需要在cache中增加一组tag，这些信息用来确定请求字是否在cache中，标签中只需要保存地址的高位部分，这部分地址不会用来作为cache的索引。
* valid bit：同时，还需要一种方法能够判断cache中的数据块中是否保存有效信息。所以要添加一个bit的有效位；
![alt text](image-13.png)
![alt text](image-14.png)
1 word = 4 bytes = 32 bits
* 直接映射
![alt text](image-15.png)
* 全相连
![alt text](image-16.png)
* 组相连
![alt text](image-17.png)

* ##### 使用有限状态机来控制cache的行为。
* 根据当前状态和输入改变状态。
* 状态：
    * Compare Tag:比较Tag是否匹配。
    * Cache Hit Mark Cache Ready
    * Idle,Allocate(read new block from memory),Write-Back(write old block to memory)
    * Cache miss and old block is clean 
    * Cache miss and old block is dirty
    * memory ready
    * 写直达：同时写cache和memory
    * lazzy策略：下一个数据已经逼近要写到cache中，再写到memory。

* The size of the block was one word(4 bytes).
   * 64 bit address
   * A directed-mapped cache
   * The cache size is $2^n$blocks,n bits are used for the index.

### Block replacement,不用选择。
* random replacing , 随机替换
* Least-Recently Used(LRU)：从局部性来考虑，找最近最少使用的块；
mark最近最少使用的块
![alt text](image-19.png)
* First in， First Out(FIFO)；
mark最先进来的
![alt text](image-18.png)
* OPT(最优化算法)
![alt text](image-20.png)
mark最近hit的块
* #### thrashing 颠簸：一直在替换，没有hit

* Stack replacement algorithm:Bt(n) 是 Bt(n+1)的子集，Bt(n)的含义。
* LRU是，FIFO不是。
![alt text](image-22.png)
![alt text](image-21.png)

* 两个cache之间两两成对
![alt text](image-23.png)
![alt text](image-24.png)
![alt text](image-25.png)
![alt text](image-26.png)
* 如果Block number 过大，会采用分级的手段。

### What happens on a write(write back and write through)?(在cache hit的情况下)
* write back
    * write back是只写cache，并使用dirty标志位记录cache的修改，直到被修改的cache 块被替换时，才把修改的内容写回main memory。
    ![alt text](image-27.png)
* write through（同步写，写直达）
    * 保持cache和memory的一致性

* write stall -- when CPU must wait for writes to complete during through.
    * trick：通过加buffer，不直接写到内存，而是先写到buffer，然后再写到内存，加快速度。

* 针对write miss的情况
    If a miss occurs on a write(the block is not present)
    * write allocate：在cache miss时，先做分配，从memory中调出cache块，然后再写cache。
    在write back中表现更好。
    The block is loaded into the cache on a miss before anything else occurs
    ![alt text](image-31.png)
    * No write allocate：在cache miss时，直接写到memory中，不管cache.用于no-write-allocate.
![alt text](image-32.png)

* Read操作
    * read allocate：从memory中调出cache块，然后再读cache。
    * read through：直接读内存。

### Cache Performance
* Average Memory Acess Time = Hit time + (Miss time * Miss penalty)
![alt text](image-28.png)
![alt text](image-29.png)
![alt text](image-30.png)


![alt text](image-33.png)
![alt text](image-34.png)
![alt text](image-35.png)


![alt text](image-36.png)
![alt text](image-37.png)

* BANK_NUM 是一个 Cacheline 中包含的 Word 数量。
* 它与 DATA_WIDTH 共同决定了 Cacheline 的大小。
* 在硬件设计中，BANK_NUM 是一个重要的参数，影响 Cache 的性能和资源占用。

![alt text](image-38.png)
![alt text](image-39.png)
![alt text](image-40.png)
![alt text](image-41.png)

![alt text](image-42.png)