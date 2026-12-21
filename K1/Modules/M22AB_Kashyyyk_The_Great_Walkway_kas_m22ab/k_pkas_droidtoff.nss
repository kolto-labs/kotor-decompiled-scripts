#include "k_inc_kas"

void main() {
	object oPC = GetFirstPC();
	object oItem = GetItemPossessedBy(oPC, "kas22_resouceid");
	object oKas22ab_cont_05 = GetObjectByTag("kas22ab_cont_05", 0);
	object oKas22ab_cont_06 = GetObjectByTag("kas22ab_cont_06", 0);
	AssignCommand(oKas22ab_cont_05, ActionUnlockObject(oKas22ab_cont_05));
	AssignCommand(oKas22ab_cont_06, ActionUnlockObject(oKas22ab_cont_06));
	SetDroidShutdownLocal(1);
	DestroyObject(oItem, 0.0, 0, 0.0);
}
