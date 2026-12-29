#include "k_inc_utility"

void sub1(int intParam1);

void sub1(int intParam1) {
	SetGlobalBoolean("KOR_KNDFCELL", intParam1);
}

void main() {
	sub1(1);
}
