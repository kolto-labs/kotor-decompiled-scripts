#include "k_inc_utility"

void main() {
	object oMission = GetObjectByTag("mission", 0);
	object oNearestTar05_wpmissiondoor = GetNearestObjectByTag("tar05_wpmissiondoor", OBJECT_SELF, 1);
	SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
	DelayCommand(1.0, UT_TeleportPartyMember(oMission, GetLocation(oNearestTar05_wpmissiondoor)));
	ActionPauseConversation();
	ActionWait(1.0);
	ActionResumeConversation();
}
