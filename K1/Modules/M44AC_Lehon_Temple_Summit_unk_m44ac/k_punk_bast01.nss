#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	ActionPauseConversation();
	AssignCommand(GetPartyMemberByIndex(0), UT_TeleportPartyMember(GetPartyMemberByIndex(0), GetLocation(GetObjectByTag("playerend", 0))));
	AssignCommand(GetPartyMemberByIndex(0), SetFacingPoint(GetPosition(GetObjectByTag("bastend", 0))));
	AssignCommand(GetPartyMemberByIndex(1), UT_TeleportPartyMember(GetPartyMemberByIndex(1), GetLocation(GetObjectByTag("joleeend", 0))));
	AssignCommand(GetPartyMemberByIndex(1), SetFacingPoint(GetPosition(GetObjectByTag("bastend", 0))));
	AssignCommand(GetPartyMemberByIndex(2), UT_TeleportPartyMember(GetPartyMemberByIndex(2), GetLocation(GetObjectByTag("juhaniend", 0))));
	AssignCommand(GetPartyMemberByIndex(2), SetFacingPoint(GetPosition(GetObjectByTag("bastend", 0))));
	ApplyEffectToObject(0, EffectHeal(100), OBJECT_SELF, 0.0);
	ActionWait(0.1);
	ActionResumeConversation();
}
