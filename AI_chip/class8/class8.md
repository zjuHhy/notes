### Cache
- Why cache
    - 有多层级
    - 保证CPU使用多的在cache中（in faster levels），所有的数据存储在memory中
    ![alt text](image.png)
    - cache的有效性的原因：时空间的局部性
        - 比如说：多层循环
- Memory hierarchy
    - ![alt text](image-1.png)
- Temporal locality
    - 最近访问过的数据在cache中,这些数据在未来可能也被访问
- Spatial locality
    - Nearby data is likely to be accessed in the future
    - Store data in addresses adjacent to the recently accessed data in cache
- cache的存在让编程者不用关心数据的流动，硬件已经完成了

- Cache basics and operation
    - Cache can house only a limited number of blocks
    - Average memory access time
        - hit rate * hit latency + (1-hit rate) * miss latency
    - Each block address maps to a potential location in the cache, determined by the index bits in the address
    - Cache organization methods
        - ![alt text](image-2.png)
    - Memory Roofline Model
        - ![alt text](image-3.png)