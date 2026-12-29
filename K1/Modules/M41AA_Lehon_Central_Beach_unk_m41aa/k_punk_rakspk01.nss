#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	ActionPauseConversation();
	UT_TeleportPartyMember(GetPartyMemberByIndex(0), GetLocation(GetObjectByTag("playerwp", 0)));
	UT_TeleportPartyMember(GetPartyMemberByIndex(1), GetLocation(GetObjectByTag("pm1wp", 0)));
	UT_TeleportPartyMember(GetPartyMemberByIndex(2), GetLocation(GetObjectByTag("pm2wp", 0)));
	SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0);
	AssignCommand(GetPartyMemberByIndex(0), ActionMoveToLocation(GetLocation(GetObjectByTag("unk41_wpplayer", 0)), 0));
	AssignCommand(GetPartyMemberByIndex(0), ActionDoCommand(SetFacingPoint(GetPosition(GetObjectByTag("unk41_blackrak2", 0)))));
	AssignCommand(GetPartyMemberByIndex(1), ActionMoveToLocation(GetLocation(GetObjectByTag("party1end", 0)), 0));
	AssignCommand(GetPartyMemberByIndex(1), ActionDoCommand(SetFacingPoint(GetPosition(GetObjectByTag("unk41_blackrak2", 0)))));
	AssignCommand(GetPartyMemberByIndex(2), ActionMoveToLocation(GetLocation(GetObjectByTag("party2end", 0)), 0));
	AssignCommand(GetPartyMemberByIndex(2), ActionDoCommand(SetFacingPoint(GetPosition(GetObjectByTag("unk41_blackrak2", 0)))));
	ActionWait(2.5);
	ActionResumeConversation();
}
