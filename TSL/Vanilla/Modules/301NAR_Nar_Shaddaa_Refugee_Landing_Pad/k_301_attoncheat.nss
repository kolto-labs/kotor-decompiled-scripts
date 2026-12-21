#include "k_inc_glob_party"

void main() {
	AurPostString("k_301_attonwarn2: check 2", 5, 6, 5.0);
	AurPostString("k_301_attonwarn2: check 3", 5, 7, 5.0);
	object oEntering = GetEnteringObject();
	if ((oEntering == GetFirstPC())) {
		if ((GetTag(oEntering) == "atton")) {
			AurPostString("k_301_attonwarn2: check 4", 5, 8, 5.0);
			SetLocalBoolean(OBJECT_SELF, 30, 1);
			AurPostString("Trying To Start AttWarn2", 5, 20, 10.0);
			SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
			SetFadeUntilScript();
			int int1 = 0;
			while ((int1 < 12)) {
				if ((int1 != 0)) {
					SpawnIndividualPartyMember(int1, "WP_gspawn_");
				}
				(int1++);
			}
			AssignCommand(oEntering, ClearAllActions());
			AssignCommand(oEntering, ActionWait(0.5));
			AssignCommand(oEntering, ActionJumpToLocation(GetLocation(GetObjectByTag("WP_atton_party", 0))));
			SetGlobalFadeIn(1.0, 1.0, 0.0, 0.0, 0.0);
			DelayCommand(2.0, AssignCommand(oEntering, ActionStartConversation(oEntering, "Attwarn2", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
		}
	}
}
