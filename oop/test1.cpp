#include <iostream>
using namespace std;

class A{
public:
    A(int _i):i(_i){}
    virtual void prt(){
        cout << "A:prt " << i << endl;
    }
private:
    int i;
};

class B : public A{
public:
    B(int a) : A(a),i(a) {}
    void prt(){
        cout << "B:prt " << i << endl;
    }
private:
    int i;
};

int main(){
    // A a(1);
    // B b(2);
    // long long *p = (long long *)&a;
    // cout << hex << *p << endl;
    // long long  *f = (long long *)&b;
    // cout << hex << *f << endl; 
    // a.prt();
    // b.prt();
    // A *c = &b;
    // A *d = &a;
    // c->prt(); 
    // cout << "c: " << c << endl;
    // cout << "d: " << d << endl;
    // cout << "A size: " << sizeof(A) << endl;
    // cout << "B size: " << sizeof(B) << endl;
    int var = 42;       // 普通变量
    int* ptr = &var;    // ptr 是指向 var 的指针
    cout << var << endl;    // 输出变量值: 42
    cout << *ptr << endl;   // 解引用指针，输出: 42
    cout << ptr << endl;    // 输出指针存储的地址 (如 0x7ffd4d5e7a9c)
    cout << &ptr << endl;   // 输出指针变量本身的地址

    int arr[3] = {1, 2, 3};
    int* ptrv = arr;       // arr 退化为指向首元素的指针

    // 以下等价
    cout << arr[1] << endl;     // 2
    cout << *(arr+1) << endl;   // 2
    cout << ptrv[1] << endl;       // 2
    cout << *(ptrv+1) << endl;     // 2

    int* ppr = &var;
    int** pptr = &ppr;  // 指向指针的指针
    cout << *ppr << endl;
    cout << ppr << endl;
    cout << *pptr << endl;
    cout << **pptr << endl;     // 输出42
    A a(1);
    long long *p = (long long *)&a;
    cout << hex << *p << endl;   
    B b(2);
    p = (long long *)&b;
    cout << hex << *p << endl; 
    cout << "A size: " << sizeof(A) << endl;
    long long **vp = (long long **)p;
    void (*fp)() = (void(*)())(*(*vp)+1);
    fp(); 
}
