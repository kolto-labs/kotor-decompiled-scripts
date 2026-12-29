#include "k_inc_utility"

void sub1(int intParam1);

void sub1(int intParam1) {
	SetGlobalBoolean("KOR33_MEDALLION", intParam1);
}

void main() {
	sub1(1);
	SetAreaUnescapable(1);
}
