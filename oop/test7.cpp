#include <iostream>
using namespace std;
class A{
public:
    A(){
        prt();
        long long *p = (long long*)this;
        cout << hex << *p << endl;
    }
    virtual void prt(int i = 5){
        cout << "A:" << i << endl;
    }
private:
    int i;
};

class B: public A{
public:
    B(){
        prt();
        long long *p = (long long*)this;
        cout << hex << *p << endl;
    }
    void prt(int i = 8){
        cout << "B:" << i << endl;
    }
private:
    int i;
};

int main(){
    
    //b.prt();
    //A a;
    B b;
    //A* a = &b;
    //a->prt();
}