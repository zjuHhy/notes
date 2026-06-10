```C++
    string line;
    if(getline(file,line)){// read the first line of courses
        istringstream iss(line);//Process the string as an input stream, making it easy to split and parse the string.
        string course;
        //split the line by ';'
        while(getline(iss,course,';')) {
            courses.push_back(course);// add course name to the vector
        }
    }
```
* #### `istringstream iss(line);`
这行代码创建了一个 `istringstream`对象 iss，并将 line 作为输入流的内容。
* #### `istringstream`是 C++ 标准库中的一个类
用于将字符串作为输入流处理，方便对字符串进行分割和解析。
* #### `while(getline(iss, course, ';'))`
这行代码使用 `getline` 函数从 iss 流中读取数据，并以分号 `(;)` 作为分隔符。每次读取的内容存储到字符串 course 中。
* #### getline 会一直读取，直到流中没有更多数据或遇到文件结束符。

* #### `courses.push_back(course);`
这行代码将每次读取的 course 字符串添加到 courses 容器中。

```C++
while(getline(file,line)){
        istringstream iss(line);
        string name, course,score;
        getline(iss,name,';');
        Student s(name); 
        while(getline(iss,course,';') && getline(iss,score,';')) {
            s.addScore(course,score);
            if(score != "#") coursescores[course].push_back(stoi(score)); // add score to the corresponding course
        }
        students.push_back(s);
    }
```
* #### `coursescores[course].push_back(stoi(score))`
其中，`stoi`全称`string to integer`,将字符串转换为整数。

```C++
for(string course : courses){
        cout << "\t" << course;
    }
```
* #### 容器中的循环遍历，输出所有课程名称。

```C++
student.scores.count(course);

class Student{
    public:
        string name;
        map<string,int> scores;// use map to store scores of each course 
        Student(const string &name):name(name){};// constructor
        void addScore(const string &course, const string &score){
            if(score != "#"){// '#' means no score
                scores[course] = stoi(score);// add score to the corresponding course
            }
        }
};
```
* #### `map` 
是一个关联容器，可以用来存储键值对。
* #### `student.scores.count(course)`
用于查询关联容器中某个键（course）是否存在的方法,具体来说，它返回容器中键为 course 的元素的数量。

* #### `*min_element(coursescores[course].begin(), coursescores[course].end())`
是 C++ 中用于查找容器中最小元素的代码片段.
![alt text](image.png)

* #### `*max_element(coursescores[course].begin(), coursescores[course].end())` 同理。

### class 4
* #### You have a list 'L' of strings and you1 want to insert a new string 'new_str' in alphabetical order. Which of the following code snippets would you use?
```C++
//L是已排序的列表
auto it = L.begin();
while(it!=L.end()&&*it<'new_str') ++it;
L.insert(it,'new_str');
---------------
L.push_back('new_str');
L.sort();
``` 
