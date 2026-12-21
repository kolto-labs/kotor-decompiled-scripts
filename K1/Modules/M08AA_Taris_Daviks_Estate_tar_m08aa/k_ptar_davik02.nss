#include "k_inc_tar"

void main() {
	int int1;
	object object1;
	object oTar08_roomc;
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, 1);
	ActionPauseConversation();
	SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
	int1 = 0;
	while ((int1 < GetPartyMemberCount())) {
		switch (int1) {
			case 0:
				oTar08_roomc = GetObjectByTag("tar08_rooma", 0);
				break;
			case 1:
				oTar08_roomc = GetObjectByTag("tar08_roomb", 0);
				break;
			default:
				oTar08_roomc = GetObjectByTag("tar08_roomc", 0);
				break;
		}
		DelayCommand(1.0, TAR_TeleportPartyMember(GetPartyMemberByIndex(int1), GetLocation(oTar08_roomc)));
		(int1++);
	}
	DelayCommand(1.0, AssignCommand(GetObjectByTag("calo081", 0), ActionJumpToObject(GetObjectByTag("tar08_wpcalointro", 0), 0)));
	ActionWait(1.0);
	ActionJumpToObject(GetObjectByTag("tar08_wpdavtour2", 0), 0);
	ActionResumeConversation();
}
