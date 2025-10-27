#include <iostream>
#include <cstdint>

extern "C" int64_t manager(); // assembly function

int main() {
    std::cout << "Welcome to the Largest Number program, brought to you by 
Burgundy Flemming." << std::endl;
    int64_t count = manager(); // call assembly manager
    std::cout << "The driver received this value: " << count << std::endl;
    std::cout << "Have a nice day." << std::endl;
    return 0;
}

