#include "k_inc_glob_party"

void main() {
	object oEntering = GetEnteringObject();
	if (oEntering == GetFirstPC()) {
		if (!GetGlobalBoolean("203_FIRST_ENTER")) {
			SetGlobalBoolean("203_FIRST_ENTER", 1);
			ClearPlayerParty();
			SpawnAllAvailablePartyMembers();
			object oHidden_turret = GetObjectByTag("hidden_turret", 0);
			object oTarget = GetObjectByTag("hidden_turret", 1);
			if (GetIsObjectValid(oHidden_turret) && GetIsObjectValid(oTarget)) {
				DelayCommand(0.1, AssignCommand(oHidden_turret, ActionPlayAnimation(43, 1.0, (-1.0))));
				DelayCommand(0.1, AssignCommand(oTarget, ActionPlayAnimation(43, 1.0, (-1.0))));
			}
		}
	}
}
