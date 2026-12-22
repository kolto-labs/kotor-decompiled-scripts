#include "k_inc_tres_old"

void main() {
	object object1 = OBJECT_SELF;
	if ((!GetLocalBoolean(object1, 57))) {
		int int2 = 1;
		SetGlobalNumber("000_RareItemChange", 100);
		PlaceTreasure(object1, int2, 244);
	}
}
