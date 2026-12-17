#include "k_inc_glob_party"

void main() {
	object oEntering = GetEnteringObject();
	if ((oEntering == GetFirstPC())) {
		if (("atton" == GetTag(oEntering))) {
		}
		else {
			if (GetLocalBoolean(OBJECT_SELF, 30)) {
				return;
			}
			if ((GetGlobalNumber("300NAR_Bounty_Attack") != 1)) {
				return;
			}
			SetLocalBoolean(OBJECT_SELF, 30, 1);
			object object4 = SpawnIndividualPartyMember(0, "WP_ATTON_BH_1");
			if (GetIsObjectValid(object4)) {
				AssignCommand(object4, ClearAllActions());
				DelayCommand(0.2, AssignCommand(object4, ActionStartConversation(GetFirstPC(), "Attwarn", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
			}
		}
	}
}
