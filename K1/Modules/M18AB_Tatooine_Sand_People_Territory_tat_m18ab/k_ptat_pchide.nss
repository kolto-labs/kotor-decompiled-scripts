#include "k_inc_utility"

void main() {
	object oPC = GetFirstPC();
	object oNPC = GetPartyMemberByIndex(1);
	object oMember = GetPartyMemberByIndex(2);
	vector vPosition = GetPosition(GetObjectByTag("Vorn", 0));
	location lLoc = GetLocation(GetObjectByTag("tat_party0_final_move", 0));
	location lLoc2 = GetLocation(GetObjectByTag("tat_party1_final_move", 0));
	location lLoc3 = GetLocation(GetObjectByTag("tat_party2_final_move", 0));
	UT_ActionPauseConversation(3.0);
	SetLockOrientationInDialog(GetObjectByTag("Vorn", 0), 0);
	AssignCommand(oNPC, ActionMoveToLocation(lLoc2, 0));
	DelayCommand(0.4, AssignCommand(oPC, ActionMoveToLocation(lLoc, 0)));
	DelayCommand(0.8, AssignCommand(oMember, ActionMoveToLocation(lLoc3, 0)));
	DelayCommand(4.2, AssignCommand(oNPC, SetFacingPoint(vPosition)));
	DelayCommand(4.4, AssignCommand(oPC, ClearAllActions()));
	DelayCommand(5.5, AssignCommand(oMember, SetFacingPoint(vPosition)));
	DelayCommand(4.1, AssignCommand(GetObjectByTag("vornsdroid2", 0), SetFacingPoint(GetPosition(oPC))));
}
