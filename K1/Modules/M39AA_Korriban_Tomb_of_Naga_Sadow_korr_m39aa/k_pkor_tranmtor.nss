#include "k_inc_kor39"

void main() {
	int int1;
	int int2 = GetMiddlePillar();
	int int4 = GetRightPillar();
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
	SetMiddlePillar((int2 - int1));
	SetRightPillar((int4 + int1));
}
