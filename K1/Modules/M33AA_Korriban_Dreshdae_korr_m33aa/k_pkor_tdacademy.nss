#include "k_inc_utility"

void sub1(int intParam1);

void sub1(int intParam1) {
	SetGlobalNumber("KOR_KNOW_ACADEMY", intParam1);
}

void main() {
	sub1(1);
}
