#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	object oSta_bastila = GetObjectByTag("sta_bastila", 0);
	location location1 = GetLocation(GetObjectByTag("sta_pc_walkup", 0));
	UT_ActionPauseConversation(3.5);
	AssignCommand(oPC, ClearAllActions());
	AssignCommand(oPC, JumpToLocation(location1));
	DelayCommand(2.0, AssignCommand(oSta_bastila, ActionEquipMostDamagingMelee(OBJECT_INVALID, 0)));
}
