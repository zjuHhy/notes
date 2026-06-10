## Mass storage Structure

### Magnetic Disk
- Position time : is time to move disk arm to desired sector 
    - positioning time includes seektime and rotationallatency
    - seek time: move disk to the target cylinder 到对应的磁道
    - rotational latency: for the target sector to rotate under the disk head 移动sector
- positioning time is also called random-access time 

- Performance
    - transfer rate

- Averageaccesstime = average seek time + average latency 
![alt text](image-82.png)

- SSDS
- can not overwrite in place
- 把要覆写的page读出来存到另一个page中，原来的page标为invalid
- 因为SSD本身的最小存储单元想要修改内容就必须将整块block(有n个最小存储单元block组成)擦出再写入，而每个最小存储单元都有寿命，所以调度算法需要进行一些动态映射（也就是访问地址和真正操作的物理地址之间的映射）操作，避免某个存储单元频繁被擦除和写入，而且还可以把坏的block隐藏起来。

### NAND Flash Controller Algorithms
- Garbage collection（GC）
- 把valid page复制出去，做block整体的擦除,重写FTL表
- Allocates over-provisioning to provide working space for GC,为valid page复制预留的空间
- Copy good data to over-provisioning area, and erase the block for later use 
- Each cell has lifespan, so wear leveling needed to write equally to all cells。做一个balance,一个block不能被频繁地擦除

- Magnetic Tape磁带
![alt text](image-83.png)

### Disk Attachment
- disk与OS的连接
- host-attached storage 
    - hard disk, RAID arrays, CD, DVD, tape... 直接连接
- network-attached storage
![alt text](image-84.png)
- storage area network

- Host-Attached Storage
- Disks can be attached to the computers directly via an I/O bus
- 更快，更高效的存储

- Disk Scheduling 磁盘调度
- Disk scheduling usually tries to minimize seektime
- rotational latency is difficult for OS to calculate 

### 算法
- 用磁头移动的distance评估算法
#### FCFS 
- First-come first-served, simplest scheduling algorithm 
![alt text](image-85.png)

#### SSTF
- shortest seek time first  
- selects the request with minimum seek time from the current head position 
- 引发饥饿，需要提前计算seek time
- High variance of response time as SSTF favors only some requests偏差大
![alt text](image-86.png)

- SCAN 电梯算法
- disk arm starts at one end of the disk, and moves toward the other end
![alt text](image-87.png)

### C-SCAN
- when the head reaches the end, it immediately returns to the beginning
- without servicing any requests on the return trip 
![alt text](image-88.png)

### LOOK/C-LOOK
![alt text](image-89.png)

* SSTF is common and is a reasonable choice for the default algorithm
* LOOK and C-LOOK perform better for systems that have heavy I/O load 
#####  disk performance can be influenced by file-allocation and metadata layout 

#### Swap Space Management
- 物理内存不够的时候使用，在磁盘中，将page swap出

#### RAID
- redundant array of inexpensive disks 
- 通过冗余提升可靠性
- 比如储存两份相同的数据
![alt text](image-90.png)

- RAID 0
- 并发读写
![alt text](image-91.png)

- RAID 1
- 完全镜像，存储两份
- 写取最慢的时间
![alt text](image-92.png)

- RAID 2
![alt text](image-93.png)

- RAID 4
- 使用奇偶校验
![alt text](image-94.png)

- RAID 5 & 6

#### RAID解决磁盘出的问题，不保证文件系统的一致性


#### Traditional and Pooled Storage
![alt text](image-95.png)
