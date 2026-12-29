#include "k_inc_utility"

// Prototypes
int sub2();
int sub1();

int sub2() {
	return GetGlobalNumber("KOR_SITHJOIN");
}

int sub1() {
	return GetGlobalNumber("KOR_YUTHURA1");
}

int StartingConditional() {
	int int1;
	object oPC = GetFirstPC();
	object object3 = GetItemPossessedBy(oPC, "k35_itm_sithpass");
	int1 = (((sub1() == 2) && (sub2() > 0)) && GetIsObjectValid(object3));
	return int1;
}
