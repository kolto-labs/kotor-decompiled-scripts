#include "k_inc_glob_party"

void main() {
	object oEntering = GetEnteringObject();
	if ((oEntering == GetFirstPC())) {
		if ((!GetLocalBoolean(OBJECT_SELF, 30))) {
			SetLocalBoolean(OBJECT_SELF, 30, 1);
			object o231_D_SentryCut = GetObjectByTag("231_D_SentryCut", 0);
			if ((!GetIsObjectValid(o231_D_SentryCut))) {
				AurPostString("231ERROR: No Sentry Droid!", 5, 15, 20.0);
			}
			else {
				ClearPlayerParty();
				object object6 = SpawnIndividualPartyMember(0, "WP_gspawn_");
				object object8 = SpawnIndividualPartyMember(6, "WP_gspawn_");
				if (((!GetIsObjectValid(object6)) || (!GetIsObjectValid(object8)))) {
					AurPostString("231ERROR: No Atton and/or no Kreia!", 5, 17, 20.0);
				}
				object oRemote = GetObjectByTag("remote", 0);
				object oBaodur = GetObjectByTag("baodur", 0);
				if (((!GetIsObjectValid(oBaodur)) || (!GetIsObjectValid(oRemote)))) {
					AurPostString("231ERROR: No Baodur and/or no remote!", 5, 15, 20.0);
				}
				else {
					AssignCommand(object6, ClearAllActions());
					AssignCommand(object8, ClearAllActions());
					AssignCommand(oEntering, ClearAllActions());
					SetGlobalFadeIn(1.0, 2.0, 0.0, 0.0, 0.0);
					AssignCommand(o231_D_SentryCut, ClearAllActions());
					DelayCommand(2.0, AssignCommand(o231_D_SentryCut, ActionStartConversation(oEntering, "", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
				}
			}
		}
	}
}
