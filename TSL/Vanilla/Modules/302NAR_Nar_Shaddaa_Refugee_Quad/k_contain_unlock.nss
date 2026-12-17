#include "k_inc_treas_k2"

void main() {
	object object1 = OBJECT_SELF;
	if ((!GetLocalBoolean(object1, 55))) {
		SetLocalBoolean(object1, 55, 1);
		PlaceTreasureDisposable(object1, 1, 920);
	}
}
