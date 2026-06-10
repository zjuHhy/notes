### File System

proc文件系统：使用文件系统接口来检索系统信息,并不储存data
* 文件属性存储在disk上

* create
    * 在根目录下添加一个entry,每个目录有一个list，包含当前目录下的文件和子目录
    * 在File system中找到一块空闲空间

* open
    * return a handler for other opertions fd
    * 不同的process都有不同的fd和path的映射关系

* read/write : 需要一个pointer，指向当前操作的文件的position
    * seek函数：移动指针到文件的其他位置

* delete
    * release space
    * delete entry
    * 如果是link,会维护一个counter,当所有指向这个文件的link被删除时，再释放空间

* truncate：删除文件内容，但是保留文件属性信息(如时间)

* copy:先create再write,创建和读写


### Open Files
* Per-process table：当前location pointer，访问权限
* System-wide table：存储跟文件相关的信息，比如磁盘上的位置,记录了一个文件目前被打开的个数

### 文件类型
* 文件扩展名：作为文件名的一部分，很容易被欺骗

### 目录
* 目录是一个特殊的文件

### Disk
* 一个disk可以有多个partition，一个partition也可以有多个disk。通用还是单独

### 目录组织
![alt text](image-59.png)

* 绝对地址和相对地址
    * 绝对地址：从根目录开始的地址
    * 相对地址：从当前目录开始的地址（pwd命令可获得）
![alt text](image-58.png)

- Acyclic-Graph Directories
    - 悬挂指针Dangling pointer （use after free）的解决
        - backpointers/reference counter
    
- General Graph Directory
    - 有环图

- 挂载
    - 文件系统存在磁盘上，与OS是否运行无关
    - 要使用文件系统，需要挂载到目录下（挂载点：/home/work/dev），挂载到当前运行的OS环境中
    - 挂载：超级块（文件系统的metedata ：数据存储的位置，格式,inode等等），memory维护了挂载点和super block之间的映射关系

- Protection
    - 控制不同用户使用文件的权限

- ACL
    - 对每一个文件和目录，额外指定一个访问控制信息表
    - adv:精细管理
    - dis:构造，管理list的代价，使用更多空间
    - Assign each file and directory with an access control list (ACL)
    - example:
        - u:user1:rwx:赋予user1rwx权限
        - u:user2:r--:赋予user2r权限
        - u:user4:rw-:赋予user4rw-权限
    
- 文件权限的表示方式
```
rw-rw----,由9个字符组成，分为3部分，分别对应Owner(所有者),Group(所属组),Other(其他用户)的权限
ex: rw-rw---- user1 group1 file1 , group1(user1,user2)
```

- Unix Access Control
    - Three modes of access: read, write, execute (encoded in three bits)
    - Three classes of users: owner, group, and others
    - 将用户加到group中，即可获得对于所有文件的相应控制权

### Link
* 不同的路径指向同一个文件，原数据和真实数据的映射关系以及真实数据存在disk中
* 目录中存file name 和inode(data block的位置)的映射关系
* 通过reference count记录链接一个data block的数目

* hardlink是两个链接都指向同一个inode，而softlink有自己的inode，从而也有自己的data block，但他会在自己的data block中会写明自己是链接文件，data block中存储的指向文件的地址，真正指向的是文件。
* soft link可以跨文件系统，hard link不能跨文件系统，inode是文件系统的概念。soft link的缺点是访问时候会需要两次的重定向才能找到目标的位置，性能会有损失。如果链接的文件删除，会报错：broken link

?????? back pointer解决dangling pointer problem

#### File system Mounting 文件系统挂载

* ALC ： 对每个文件和目录，额外指定一个访问控制信息表。即文件的metedata中额外记录每个用户的权限
* Unix Access Control？？？？？
* ACL in practice 过度授权？？？？？

### fork()
* 并未做深拷贝
* 而是复用父进程的pro process table
* 第一个例子，会使子进程的fd继承父进程的fd

- 拷贝
    - 浅拷贝
        - P2复制P1，指针仍指向同一块内存
    - 深拷贝
        - P2复制P1，拷贝指针指向的内存的值，指针的值不同，指向的地址的储存的值相同。

- Fork()是浅拷贝
![alt text](image-61.png)
![alt text](image-60.png)

- 先close再open一份文件，就会得到不同的fd,也就不会出现之前：对子进程做操作，反映到父进程的情况
![alt text](image-62.png)

## File - Directory
- File
    - 是A linear array of bytes, with each you can read/write
    - Has a low-level name (user does not know) - inode number（文件系统眼中的名字）
    - Usually os does not know the exact type of the file

- Directory（与File没有本质区别）
    - 存储的是一个list:用户可读的文件名字和File 底层inode的映射关系
    - Has a low level name
    - Its content is quite specific: contains a list of user-readable name to low-level name. Like (“foo”, inode number 10)
    - Each entry either points to file or other directory

- Create File
![alt text](image-63.png)

- Cat
- strace 可以查看系统调用
    - fd : 1代表标准输出
    - 读两次确认是否读完
![alt text](image-64.png)

- Seek
    - 移动当前已经打开的文件在memory的offset，不会改变file在disk的offset
    - Calling lseek does not perform a disk seek

- fsync()
    - write(fd,buffer) buffer中的数据写到fd的文件中
    - The ﬁle system, for performance reasons, will buffer such writes in memory for some time (say 5 seconds, or 30); at that later point in time, the write(s) will actually be issued to the storage device
    - 不会实时生效到disk中
    - fsync()可以实时生效在disk

- Information(kept in inode in disk) about file(stat file_name)
![alt text](image-65.png)

- remove file
    - 使用unlinkat()
![alt text](image-66.png)

- Making Directories
    - 空目录中有2个entry
        - .:当前，fd:/temp/foo目录对应的inode number(用于查询存储在disk中的metedata)
        - ..:上一级目录,fd:/temp目录对应的inode number(用于查询存储在disk中的metedata)
        - inode 中会有指针，指向data block,即真正的数据存储的位置
![alt text](image-67.png)

- Reading 目录
![alt text](image-68.png)

- Link:指向同一文件的方式
    - link() system call: system call takes two arguments, an old pathname and a new one
    - 硬链接：inode一致
    ![alt text](image-69.png)
    - 新建文件会反应到.对应的data area，有新数据
    - 不能跨文件系统，因为inode对应的是文件系统（per file sys）

- create a file
    - making a structure (the inode) that will track virtually all relevant information about the ﬁle
    - linking a human-readable name to that ﬁle (or inode), and putting that link into a directory
- 所以，remove a file calls unlink，只需要unlink即可。inode对应的data area不会立马释放，通过引用计数确认还有多少个文件在链接

- reference count(确认绑定的文件数)
    - Links:代表引用计数
    ![alt text](image-70.png)

- Symbolic Link(软链接)
    - file2 inode不同，对应的data area存储指向的文件的路径
    ![alt text](image-71.png)

- TOCTTOU（Time of Check to Time of Use）
    - attack
    ![alt text](image-72.png)

- File-System Structure
    - File is a logical storage unit for a collection of related information
    - There are many file systems; OS may support several simultaneously
    - File system resides on secondary storage (disks)
    - disk driver provides interfaces to read/write disk blocks
    - fs provides user/program interface to storage, mapping logical to physical
    - file control block – storage structure consisting of information about a file -- **inode**

- Layered File System 分级
    - Layering useful for reducing complexity and redundancy, but adds overhead and can decrease performance

- FCB(File Control Bilock)
    - 是kernel用于管理文件的核心数据结构，包含文件的元信息(如权限、大小、位置等)。
    - 当用户调用create系统调用时，操作系统会为新文件分配FCB，并初始化元数据 

- 有了fs的partition为volume
- File-system needs to maintain on-disk and in-memory structures
    - on-disk for data storage, in-memory for data access数据访问
    - ![alt text](image-73.png)
    - 分配多少block给FCB:
        - 动态分配太慢了
        - 格式化FS时，先预留一定的FCB。
        - 当File过小，FCB空间远未用完。Inode空间很快用完。
        - FCB count 可扩充，更多,决定FS可存多少file和directory
    - directory structure organizes the directories and files - per file system
    - A list of (file names and associated inode numbers)
    - per-file file control block contains many details about the file - per file
    - permissions, size, dates, data blocks or pointer to data blocks

- In-Memory File System Structures
    - system-wide open-file table
    - per-process open-file table
![alt text](image-74.png)

- File Creation
    - application process requests the creation of a new file
    - logical file system allocates a new FCB, i.e., inode structure
    - appropriate directory is updated with the new file name and FCB, i.e., inode

- Open()
    - search System-Wide Open-File Table to see if file is currently in use
    - if it is, create a Per-Process Open-File table entry pointing to the existing System-Wide Open-File Table
    - if it is not, search the directory for the file name; once found, place the FCB in the System-Wide Open-File Table from disk

### In-Memory Structure
- Mount table：当前的文件系统挂载的路径。
- system-wide open-file table：对于每一个被打开的文件，都会把这个文件的inode加载到内存中。如果一个文件被多个进程打开，也只会在表中存一份inode，因为这是**全局**的表。每一个entry指向一个文件控制块。
- per-process open-file table：存储着指向全局表某个entry的指针。
- I/O Memory Buffers：disk和内存之间建立缓冲区。

#### Mounting File Systems
- 把当前文件系统挂载到某个路径下，
- boot block：能让前一步的加载起找到操作系统镜像的位置，把操作系统镜像从dick读入内存，之后再开始执行。也就是如果一个操作系统可被加载，那就一定要有一个boot block来记录操作系统镜像放在文件系统的位置。
- In-memory mount table：存放着指向挂载文件系统superblock的指针。
- superblock：文件系统级别的元数据。defines the file system type, size, status, and other metadata

#### Virtual File Systems
- inode: contains metadata about a file (location, access mode, owners…)

#### Directory Implementation
- 具有指向文件元数据的指针的链表。Linear list of file names with pointer to the file metadata

#### Disk Block Allocation
- Indexed Allocation
    - index block 不能过大或者过小
    - 多级索引(计算会考)
![alt text](image-99.png)

#### Free - Space Management
- 用bitmap记录空闲的block块
- Linker=d Free space
    - 不浪费空间，只需使用空闲块中的内存作为指针，对用户的可用空间没有影响。缺点是无法轻易获得连续的空间。

#### Log Structured File Systems
- 将要修改的inode和data block要修改的内容先存到log
- 再commit到文件系统中
- 提高系统可靠性

### File system example
- (on-disk) Structure about FS
- Access methods
    - how does the FS maps the calls (open/read/write) onto its structures 
- super block一般定义好在第一块。
- magic number 用于分辨FS
- inode 中存储文件的具体信息
    - example:Ext2 Inode
    - file ID 和 UID并不一致，在运行过程中产生的关系
    - 访问修改文件会改变inode中存储的信息
    - 软连接和small list linked意思一样
    - 目录的data block中存储的是name和inode之间的映射关系，除此之外和普通的文件区别不大，也有inode号，即'.'所对应的inode。
    - .表达当前目录
    - ..表达上一级目录
    - 先读inode,再读data block,由于inode储存的信息，包括：最近access该文件的时间等等，所以会有write inode的操作

![alt text](image-75.png)
- foo下没有bar文件，需要create
- 2 write写bar entry对应的inode号
- foo modifytime 改变，需要foo inode
- 2025 5/7 14:09

### Crash Consistency
- write disk失败的后果和处理
- Data Journaling --不做要求
    - We first write data into the log
    - After the transaction is safely on the disk, we will overwrite the old structures in the file system -this is called checkpointing
    - 即使写失败，也能从log中保留的数据重新写到disk

![alt text](image-77.png)
![alt text](image-78.png)
![alt text](image-79.png)
![alt text](image-80.png)
![alt text](image-76.png)
![alt text](image-81.png)
