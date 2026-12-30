#include "k_inc_utility"
#include "k_inc_treasure"

void main() {
	object object1 = OBJECT_SELF;
	if (!GetLocalBoolean(object1, 55)) {
		SetLocalBoolean(object1, 55, 1);
		CreateItemOnObject("brokenitem", object1, (Random(5) + 1), 0);
	}
}
