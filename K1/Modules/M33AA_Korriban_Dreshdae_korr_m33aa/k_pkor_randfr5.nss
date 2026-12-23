#include "k_inc_utility"

// Prototypes
void sub1(int intParam1);

void sub1(int intParam1) {
	SetGlobalNumber("KOR_FREIGHT_RAND", intParam1);
}

void main() {
	sub1(5);
}
