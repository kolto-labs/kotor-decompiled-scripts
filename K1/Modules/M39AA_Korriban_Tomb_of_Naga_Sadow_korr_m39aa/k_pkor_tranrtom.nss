#include "k_inc_kor39"

void main() {
	int int1;
	int int2 = GetRightPillar();
	int int4 = GetMiddlePillar();
	if (int2 > 999) {
		int1 = 1000;
	}
	else {
		if (int2 > 99) {
			int1 = 100;
		}
		else {
			if (int2 > 9) {
				int1 = 10;
			}
			else {
				int1 = 1;
			}
		}
	}
	SetRightPillar((int2 - int1));
	SetMiddlePillar((int4 + int1));
}
