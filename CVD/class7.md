### mage stitching
- Image Wraping
- Parametric (global) warping   
    - 使用统一等式修改图片中的每一行个像素。

- Projective Transformation - 投影变换 - Homography - 常见
    - ![alt text](image-29.png)
    - Homography matrix is up to scale。 同时乘除某数，不影响结果。
    - 有效自由度为8
    - 适用的情况
        - Camera rotated with its center unmoved
        - Camera center moved and the scene is a plane

- Summary of 2D transformations
    - 仿射变换 - 6 个自由度
    - Translation - 2
    - Projective - 8

- Implementing image warping
    - Forward Wraping
        - 直接移动点
        - 变换后的坐标不是整数，怎么办
    - Inverse Wraping
        - 对于目标图像的像素，适用逆变换转换到原图，如果不在格点上，使用差值方法获得。
        - **线性差值** 快且有效

- Image Stitching
    - 图像拼接
    - 线性最小二乘
        - 求导等于0