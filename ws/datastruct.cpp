#include "svdpi.h"
#include <iostream>

typedef struct {
    char a;
    char b;
    char c;
} my_struct;

extern "C" my_struct f() {
    my_struct m;
    m.a = 0xaa;
    m.b = 0xbb;
    m.c = 0xcc;
    std::cout 
        << "&a: 0x" << static_cast<void*>(&(m.a)) 
        << ", &b: 0x" << static_cast<void*>(&(m.b)) 
        << ", &c: 0x" << static_cast<void*>(&(m.c)) 
        << std::endl;
    return m;
}

extern "C" void check_b(char &a, int size) {
    for (int i = 0; i < size; ++i) {
        std::cout 
        << "b[" << i << "] @ 0x" 
        << static_cast<void*>(&((&a)[i])) << ": " << std::hex << (int)((&a)[i]) 
        << std::endl;
    }
}

extern "C" void check_c(const svOpenArrayHandle a, int size) {
    char* c = (char*) svGetArrayPtr(a);
    for (int i = 0; i < size; ++i) {
        std::cout 
        << "c[" << i << "] @ 0x" 
        << static_cast<void*>(&(c[i])) << ": " << std::hex << (int)(c[i])
        << std::endl;
    }
}