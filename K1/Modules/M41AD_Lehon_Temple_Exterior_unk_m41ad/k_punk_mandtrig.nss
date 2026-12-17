#include "k_inc_utility"

void main() {
	SetGlobalFadeOut(0.0, 0.0, 0.0, 0.0, 0.0);
	SetPartyLeader((-1));
	DelayCommand(0.2, UT_TeleportPartyMember(GetPartyMemberByIndex(0), GetLocation(GetObjectByTag("playerstart", 0))));
	DelayCommand(0.2, UT_TeleportPartyMember(GetPartyMemberByIndex(1), GetLocation(GetObjectByTag("pm1start", 0))));
	DelayCommand(0.2, UT_TeleportPartyMember(GetPartyMemberByIndex(2), GetLocation(GetObjectByTag("pm2start", 0))));
	DelayCommand(0.4, AssignCommand(GetObjectByTag("invis2", 0), ActionStartConversation(GetObjectByTag("invis2", 0), "unk41_fight", 0, 0, 0, "", "", "", "", "", "")));
	DelayCommand(0.5, DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
}
