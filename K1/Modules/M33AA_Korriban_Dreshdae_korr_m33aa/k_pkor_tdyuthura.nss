#include "k_inc_utility"

void sub1(int intParam1);

void sub1(int intParam1) {
	SetGlobalBoolean("KOR_KNOW_YUTHURA", intParam1);
}

void main() {
	sub1(1);
}
