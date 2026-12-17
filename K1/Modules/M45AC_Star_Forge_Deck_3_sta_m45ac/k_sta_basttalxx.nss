#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oPC = GetFirstPC();
	int int1 = (GetGlobalNumber("Sta_BastTalk") + 1);
	SetGlobalNumber("Sta_BastTalk", int1);
	Db_PostString(("Bast Talk=" + IntToString(int1)), 10, 10, 5.0);
	if (GetIsObjectValid(GetItemInSlot(5, oPC))) {
		ActionUnequipItem(GetItemInSlot(5, oPC), 1);
	}
	if (GetIsObjectValid(GetItemInSlot(4, oPC))) {
		ActionUnequipItem(GetItemInSlot(4, oPC), 1);
	}
}
