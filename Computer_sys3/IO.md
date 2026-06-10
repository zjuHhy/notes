## I/O

#### I/O Hardware
- 使用polling and interrupt的方式进行IO的访问
- IO负载比较高的情况下选择轮询机制（polling），因为中断的处理有上下文(切换)的开销
- 大多数情况下还是采用中断的方式

- 通过MMIO的方式访问I/O，将设备的控制寄存器等等映射到虚拟内存，CPU通过ld,sd访问I/O,不再流行dedicate instruction

#### Poiling
![alt text](image-96.png)

#### Interrupts
![alt text](image-97.png)

- Interrupt controller
- APIC in riscv


#### 影响I/O开销的因素

#### DMA
- 在不需要CPU的情况下，主动搬运数据
- DMA 子页问题
- The CPU gets rid of involing in the data exchange between the I/O device and the storage device by menas of DMA

- I/O操作在特权态执行，memory-mapped I/O可以设置页表为仅特权态指令可访问

![alt text](image-98.png)
- 为什么不从缓冲区直接拷贝到网卡？
- 因为分模块实现的OS

- 零拷贝：没有CPU参与的拷贝，全靠DMA操作

- Pagecache对于顺序读的大文件并不友好，命中率低，the pagecache will be filled with dat。

- 怎么提高I/O的性能？