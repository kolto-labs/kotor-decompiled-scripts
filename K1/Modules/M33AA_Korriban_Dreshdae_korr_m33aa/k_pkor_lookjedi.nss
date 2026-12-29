#include "k_inc_utility"

// Prototypes
int sub1();

int sub1() {
	object oLWeapItem = GetItemInSlot(5, GetFirstPC());
	object oRWeapItem = GetItemInSlot(4, GetFirstPC());
	object oBodyItem = GetItemInSlot(1, GetFirstPC());
	if (((((((((GetBaseItemType(oLWeapItem) == 9) || (GetBaseItemType(oLWeapItem) == 8)) || (GetBaseItemType(oLWeapItem) == 10)) || (GetBaseItemType(oRWeapItem) == 9)) || (GetBaseItemType(oRWeapItem) == 8)) || (GetBaseItemType(oRWeapItem) == 10)) || (GetBaseItemType(oBodyItem) == 35)) || (GetBaseItemType(oBodyItem) == 36)) || (GetBaseItemType(oBodyItem) == 37)) {
		return 1;
	}
	return 0;
}

int StartingConditional() {
	int int1 = (sub1() == 1);
	return int1;
}
