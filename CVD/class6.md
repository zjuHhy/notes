## Motion estimation
- object motion
- camera motion
- 运动估计
    - 得到一个视频，估计点的运动，有以下两个问题
    - Feature-tracking
        - 稀疏的
        - 前后帧特征点匹配
    - Optical flow
        - 稠密的
        - 所有像素的匹配  
    - 解决两个问题的算法相同
        - LK算法

### LK算法
- 有两帧图片，存在3个假设
![alt text](image-21.png)
- small motion 点的运动足够小
- Bightness constancy: 亮度不变性，每个点的RGB值在一般情况下不变。
    - ![alt text](image-22.png)
    - Brightness Constancy Equation求解方程中的u,v
    - 在(x,y,t)做Talyor 展开
    - I_t 前后两帧亮度的差值，梯度
    ![alt text](image-23.png)
- Spatial coherence: 相邻点运动在空间上的一致性。
    - ![alt text](image-24.png)
    - 因为方程数目远大于变量数目，转化为距离最小化问题
    - ![alt text](image-25.png)
    - 协方差矩阵满秩 - 特征值均不为0
        - ![alt text](image-27.png)
        - 角点易求
    - 协方差矩阵不满秩 - 存在特征值为0
        - 当处于无纹理的区域，特征值均为0，处于边缘区域，一个特征值为0，一个无穷大，有无穷多解。
        - ![alt text](image-26.png)
- 能解释人眼的错觉。 
- LK 算法出错的情况
    - 无纹理
    - 出现大的噪声
    - 违背三个假设
        - 减小motion
            - 降低分辨率
- Coarse-to-fine optical flow estimation
    - 在不同分辨率下，做L-K，做motion补充。
    ![alt text](image-28.png)

#### Flow quality evaluation
- 伪彩色图
- 视频稳定 Video stabilization
- 视频去噪: Video denoising

**边缘检测器**