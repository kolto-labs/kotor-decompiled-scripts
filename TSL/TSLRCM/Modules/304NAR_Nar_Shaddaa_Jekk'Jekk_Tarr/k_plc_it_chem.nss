#include "k_inc_utility"
#include "k_inc_treasure"

void main() {
	object object1 = OBJECT_SELF;
	if (!GetLocalBoolean(object1, 57)) {
		int int2 = (Random(8) + 1);
		SetLocalBoolean(object1, 57, 1);
		CreateItemOnObject("chem_00001", object1, int2, 0);
	}
}
