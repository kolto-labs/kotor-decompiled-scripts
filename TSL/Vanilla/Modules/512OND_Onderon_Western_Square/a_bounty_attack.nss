#include "k_inc_ai_old"

void main() {
	int nParam1 = GetScriptParameter(1);
	int int3;
	object oThug_grenade;
	switch (nParam1) {
		case 0:
			DelayCommand(0.2, ChangeToStandardFaction(OBJECT_SELF, 1));
			DelayCommand(0.3, GN_OldDetermineCombatRound(OBJECT_INVALID));
			int3 = 0;
			while ((int3 <= 5)) {
				oThug_grenade = GetObjectByTag("thug_gun", int3);
				DelayCommand(0.2, ChangeToStandardFaction(oThug_grenade, 1));
				DelayCommand(0.3, AssignCommand(oThug_grenade, GN_OldDetermineCombatRound(OBJECT_INVALID)));
				(int3++);
			}
			int3 = 0;
			while ((int3 <= 5)) {
				oThug_grenade = GetObjectByTag("thug_melee", int3);
				DelayCommand(0.2, ChangeToStandardFaction(oThug_grenade, 1));
				DelayCommand(0.3, AssignCommand(oThug_grenade, GN_OldDetermineCombatRound(OBJECT_INVALID)));
				(int3++);
			}
			int3 = 0;
			while ((int3 <= 5)) {
				oThug_grenade = GetObjectByTag("thug_grenade", int3);
				DelayCommand(0.2, ChangeToStandardFaction(oThug_grenade, 1));
				DelayCommand(0.3, AssignCommand(oThug_grenade, GN_OldDetermineCombatRound(OBJECT_INVALID)));
				(int3++);
			}
			break;
	}
}
