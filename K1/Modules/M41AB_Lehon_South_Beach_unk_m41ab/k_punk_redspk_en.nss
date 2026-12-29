#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	if (UT_GetTalkedToBooleanFlag(OBJECT_SELF) == FALSE) {
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
		SetPartyLeader((-1));
		DelayCommand(0.1, UT_TeleportPartyMember(GetPartyMemberByIndex(0), GetLocation(GetObjectByTag("playerwp", 0))));
		DelayCommand(0.1, UT_TeleportPartyMember(GetPartyMemberByIndex(1), GetLocation(GetObjectByTag("pm1wp", 0))));
		DelayCommand(0.1, UT_TeleportPartyMember(GetPartyMemberByIndex(2), GetLocation(GetObjectByTag("pm2wp", 0))));
		DelayCommand(0.15, UT_NPC_InitConversation("invis", "unk41_redrakata", OBJECT_INVALID));
	}
}
