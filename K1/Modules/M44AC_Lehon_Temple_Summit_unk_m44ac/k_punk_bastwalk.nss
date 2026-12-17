#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	ActionPauseConversation();
	AssignCommand(GetPartyMemberByIndex(0), ActionMoveToLocation(GetLocation(GetObjectByTag("playerend", 0)), 0));
	DelayCommand(0.2, AssignCommand(GetPartyMemberByIndex(1), ActionMoveToLocation(GetLocation(GetObjectByTag("joleeend", 0)), 0)));
	DelayCommand(0.4, AssignCommand(GetPartyMemberByIndex(2), ActionMoveToLocation(GetLocation(GetObjectByTag("juhaniend", 0)), 0)));
	SetLightsaberPowered(GetPartyMemberByIndex(0), 1, 1, 1);
	SetLightsaberPowered(GetPartyMemberByIndex(1), 1, 1, 1);
	SetLightsaberPowered(GetPartyMemberByIndex(2), 1, 1, 1);
	AssignCommand(GetPartyMemberByIndex(0), ActionDoCommand(SetFacingPoint(GetPosition(GetObjectByTag("bastend", 0)))));
	AssignCommand(GetPartyMemberByIndex(1), ActionDoCommand(SetFacingPoint(GetPosition(GetObjectByTag("bastend", 0)))));
	AssignCommand(GetPartyMemberByIndex(2), ActionDoCommand(SetFacingPoint(GetPosition(GetObjectByTag("bastend", 0)))));
	ActionMoveToObject(GetObjectByTag("bastend", 0), 0, 1.0);
	DelayCommand(2.7, SetDialogPlaceableCamera(1));
	ActionResumeConversation();
}
