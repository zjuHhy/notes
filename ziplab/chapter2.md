### Pytorch
- 张量
    - n维数组
- `arrange`创建行向量
    - `x = torch.arange(12)`（1，12）
- `shape`访问张量（沿每个轴的长度）的形状
    - `x.shape`
- `reshape`改变张量的形状
    - `x.reshape(3, 4)`（3，4）
- `numel()`获得张量元素个数
    - `x.numel()`
- `zeros()`创建全0张量
    - `x = torch.zeros(2，3, 4)`
- `ones()`创建全1张量
    - `x = torch.ones(2，3, 4)`
- `randn()` 从某个特定的概率分布中随机采样来得到张量中每个元素的值
    - `x = torch.randn(3, 4)` 其中的每个元素都从均值为0、标准差为1的标准高斯分布（正态分布）中随机采样。
- 用python列表创建张量
    - `x = torch.tensor([[1, 2, 3], [4, 5, 6]])`

### 运算符
- 按元素计算
```python
x = torch.tensor([1.0, 2, 4, 8])
y = torch.tensor([2, 2, 2, 2])
x + y, x - y, x * y, x / y, x ** y  # **运算符是求幂运算
```
- 求幂
    - `torch.exp(x)`
- 张量的连结
    - 提供张量列表和沿哪个轴连结
    - `torch.cat([x, y], dim=0)` - 按行连接
    - `torch.cat([x, y], dim=1)` - 按列连接
- 逻辑运算
    - `X == Y`
    - 相同位置元素相等则为`True`,否则为`False`
- 张量所有元素求和得到单元素张量
    - `torch.sum(x)`

### 广播机制
- 通过适当复制元素来扩展一个或两个数组，以便在转换之后，两个张量具有相同的形状
- 对生成的数组执行按元素操作
```python
a = torch.arange(3).reshape((3, 1))
b = torch.arange(2).reshape((1, 2))
a, b
a + b
```
- 由于a和b分别是3x1和1x2矩阵，如果让它们相加，它们的形状不匹配。 我们将两个矩阵广播为一个更大的3x2矩阵，如下所示：矩阵a将复制列， 矩阵b将复制行，然后再按元素相加。
```python
a = torch.arange(3).reshape((3, 1))
b = torch.arange(2).reshape((1, 2))
a, b
a.expand((3, 2)) + b.expand((3, 2))
```

#### 索引和切片
- 对于二维数组，单维索引指向行，读取
```python
X[-1]
tensor([ 8.,  9., 10., 11.])
```
- 写入，改变元素值
    - `X[1,2] = 9`
- 为多个元素赋相同的值
    - `X[0:2, :] = 12`
    - [0:2, :]访问第1行和第2行，其中“:”代表沿轴1（列）的所有元素

#### 节省内存
- `id()`提供内存中引用对象的确切地址
- `Y = Y+X`
    - Python首先计算Y + X，为结果分配新的内存，然后使Y指向内存中的这个新位置。
- 原地操作
    - 可以使用切片表示法将操作的结果分配给先前分配的数组
    - 例如`Z[:] = <expression>`
    - 不可以直接赋值给Z，那样同样会分配新的内存。
    - 也可以使用`X[:] = X+Y`和`X += Y`如果X并没有被频繁使用
    ```python
    Z = torch.zeros_like(Y)
    print('id(Z):', id(Z))
    Z[:] = X + Y
    print('id(Z):', id(Z))
    ```

## 数据预处理
- 使用pandas预处理原始数据，将原始数据转换为张量格式。
- 读取数据集
    - `data = pd.read_csv(file) \ print(data)` 读取并打印数据集
- 处理缺失值 - NaN
    - 插值法
    - `inputs, outputs = data.iloc[:, 0:2], data.iloc[:, 2]` 
        - 切片操作，选取所有行，部分列
    - `inputs = inputs.fillna(inputs.mean())`
        - 计算DataFrame中每列的平均值（默认按列计算）,用计算出的平均值填充该列中的缺失值（NaN）
    - `inputs = pd.get_dummies(inputs, dummy_na=True)`
        - 将存在NaN的列转换为`Alley_原有类别`和`Alley_nan`，从而转换为数值（0，1）
- 转换为张量格式
```python
import torch
X = torch.tensor(inputs.to_numpy(dtype=float))
y = torch.tensor(outputs.to_numpy(dtype=float))
X, y
```

#### 自动微分
- PyTorch的自动微分功能可以帮助我们计算张量表达式的导数。
```python
x = torch.tensor(2.0, requires_grad=True)
y = x ** 2
y.backward() # 反向传播会自动计算变量的梯度
print(x.grad)  # 输出：tensor(4.)
```
- 分离计算
```python
x.grad.zero_()
y = x * x
u = y.detach() # 切断梯度流, u 是从计算图中分离出来的, 视为常数
z = u * x
z.sum().backward()
print(x.grad == u)
```
- 深度学习框架可以自动计算导数：我们首先将梯度附加到想要对其计算偏导数的变量上，然后记录目标值的计算，执行它的反向传播函数，并访问得到的梯度。

