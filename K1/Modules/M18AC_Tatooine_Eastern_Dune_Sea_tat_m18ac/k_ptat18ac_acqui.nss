#include "k_inc_tat"

void main() {
	object oPC = GetFirstPC();
	object oItem = GetModuleItemAcquired();
	object object5 = GetItemPossessedBy(oPC, GetTag(oItem));
	object oTat18_11komad_01 = GetObjectByTag("tat18_11komad_01", 0);
	if (((((GetIsObjectValid(object5) == 1) && (GetTag(oItem) == "tat18_dragonprl")) && (GetIsObjectValid(oTat18_11komad_01) == 1)) && (GetDragonPearlLocal() == 0))) {
		SetDragonPearlLocal(1);
		AssignCommand(oPC, ClearAllActions());
		AssignCommand(oPC, JumpToObject(oTat18_11komad_01, 1));
		AssignCommand(oTat18_11komad_01, DelayCommand(0.5, ActionStartConversation(oPC, "", 0, 0, 0, "", "", "", "", "", "")));
	}
}
