#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	object oPC = GetFirstPC();
	object oNPC = GetPartyMemberByIndex(0);
	object oPartyMember = GetPartyMemberByIndex(1);
	object object9 = GetPartyMemberByIndex(2);
	object oKas24_joleespeak = GetObjectByTag("kas24_joleespeak", 0);
	object oKas24_joleejump1 = GetWaypointByTag("kas24_joleejump1");
	object oKas24_joleejump2 = GetWaypointByTag("kas24_joleejump2");
	object oKas24_joleejump3 = GetWaypointByTag("kas24_joleejump3");
	if (IsObjectPartyMember(oEntering)) {
		CancelCombat(oPC);
		SetPartyLeader(0xFFFFFFFF);
		AssignCommand(oNPC, JumpToObject(oKas24_joleejump1, 1));
		AssignCommand(oPartyMember, JumpToObject(oKas24_joleejump2, 1));
		AssignCommand(object9, JumpToObject(oKas24_joleejump3, 1));
		AssignCommand(oKas24_joleespeak, ActionStartConversation(oPC, "", 0, 0, 1, "", "", "", "", "", ""));
	}
}
