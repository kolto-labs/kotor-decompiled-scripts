#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	object oNPC = GetPartyMemberByIndex(1);
	object oPartyMember = GetPartyMemberByIndex(2);
	vector vPosition = GetPosition(GetObjectByTag("Vorn", 0));
	location lLocation = GetLocation(GetObjectByTag("tat_party0_final_move", 0));
	location location3 = GetLocation(GetObjectByTag("tat_party1_final_move", 0));
	location location5 = GetLocation(GetObjectByTag("tat_party2_final_move", 0));
	UT_ActionPauseConversation(3.0);
	SetLockOrientationInDialog(GetObjectByTag("Vorn", 0), 0);
	AssignCommand(oNPC, ActionMoveToLocation(location3, 0));
	DelayCommand(0.4, AssignCommand(oPC, ActionMoveToLocation(lLocation, 0)));
	DelayCommand(0.8, AssignCommand(oPartyMember, ActionMoveToLocation(location5, 0)));
	DelayCommand(4.2, AssignCommand(oNPC, SetFacingPoint(vPosition)));
	DelayCommand(4.4, AssignCommand(oPC, ClearAllActions()));
	DelayCommand(5.5, AssignCommand(oPartyMember, SetFacingPoint(vPosition)));
	DelayCommand(4.1, AssignCommand(GetObjectByTag("vornsdroid2", 0), SetFacingPoint(GetPosition(oPC))));
}
