#include<iostream>
#include<iomanip>
int main()
{
std::cout<<"123456781234567812345678"<<std::endl;
std::cout<<std::setw(8)<<123<<std::setw(8)<<456<<std::setw(8)<<789<<std::endl;
std::cout.fill('@');
std::cout<<std::setw(8)<<123<<std::setw(8)<<456<<std::setw(8)<<789<<std::endl;
std::cout<<std::setfill('^');
std::cout<<std::setw(8)<<123<<std::setw(8)<<456<<std::setw(8)<<789<<std::endl;
return 0;
}