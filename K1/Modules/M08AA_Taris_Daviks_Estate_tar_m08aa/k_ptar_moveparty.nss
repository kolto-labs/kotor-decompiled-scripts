#include "k_inc_tar_move"

void main() {
	object oCompanion;
	int nCompanion = 1;
	while ((nCompanion < GetPartyMemberCount())) {
		oCompanion = GetPartyMemberByIndex(nCompanion);
		if ((GetDistanceBetween(oCompanion, OBJECT_SELF) < 15.0)) {
			DelayCommand((1.0 * nCompanion), TAR_MovePartyMember(oCompanion, GetObjectByTag(("tar08_wphudp" + IntToString(nCompanion)), 0)));
		}
		(nCompanion++);
	}
	ActionPauseConversation();
	ActionWait(6.0);
	ActionResumeConversation();
}
