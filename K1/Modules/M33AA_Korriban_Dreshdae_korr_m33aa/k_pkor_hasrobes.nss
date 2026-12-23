#include "k_inc_utility"

// Prototypes
int sub1();

int sub1() {
	object oBodyItem = GetItemInSlot(1, GetFirstPC());
	if ((((GetBaseItemType(oBodyItem) == 35) || (GetBaseItemType(oBodyItem) == 36)) || (GetBaseItemType(oBodyItem) == 37))) {
		return 1;
	}
	return 0;
}

int StartingConditional() {
	int int1 = (sub1() == 1);
	return int1;
}
