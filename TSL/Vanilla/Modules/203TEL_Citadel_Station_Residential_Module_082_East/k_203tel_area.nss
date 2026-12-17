#include "k_inc_glob_party"

void main() {
	object oEntering = GetEnteringObject();
	if ((oEntering == GetFirstPC())) {
		object o203_batono = GetObjectByTag("203_batono", 0);
		if ((!GetIsObjectValid(o203_batono))) {
			object oMerc1_batono = GetObjectByTag("merc1_batono", 0);
			object oMerc2_batono = GetObjectByTag("merc2_batono", 0);
			if (GetIsObjectValid(oMerc1_batono)) {
				DestroyObject(oMerc1_batono, 0.0, 0, 0.0, 0);
			}
			if (GetIsObjectValid(oMerc2_batono)) {
				DestroyObject(oMerc2_batono, 0.0, 0, 0.0, 0);
			}
		}
		if ((!GetGlobalBoolean("203_FIRST_ENTER"))) {
			SetGlobalBoolean("203_FIRST_ENTER", 1);
			ClearPlayerParty();
			SpawnAllAvailablePartyMembers();
			object oHidden_turret = GetObjectByTag("hidden_turret", 0);
			object object12 = GetObjectByTag("hidden_turret", 1);
			if ((GetIsObjectValid(oHidden_turret) && GetIsObjectValid(object12))) {
				DelayCommand(0.1, AssignCommand(oHidden_turret, ActionPlayAnimation(43, 1.0, (-1.0))));
				DelayCommand(0.1, AssignCommand(object12, ActionPlayAnimation(43, 1.0, (-1.0))));
			}
		}
	}
}
