#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	object oPC = GetFirstPC();
	object oNearestTat18_dunespeak = GetNearestObjectByTag("tat18_dunespeak", oPC, 1);
	if ((GetIsPC(oEntering) == 1)) {
		SetPartyLeader(0xFFFFFFFF);
		AssignCommand(oNearestTat18_dunespeak, ActionStartConversation(oPC, "", 0, 0, 1, "", "", "", "", "", ""));
	}
}
