#include "k_inc_fab"

void main() {
	int nParam1 = GetScriptParameter(1);
	if (nParam1 == 1) {
		ApplyEffectToObject(2, EffectCutSceneHorrified(), GetObjectByTag("doton", 0), (-1.0));
	}
	else {
		if (nParam1 == 2) {
			ChangeToStandardFaction(GetObjectByTag("doton", 0), 2);
			AssignCommand(GetObjectByTag("gam_enforcer", 0), ClearAllActions());
			AssignCommand(GetObjectByTag("gam_enforcer", 1), ClearAllActions());
			DelayCommand(0.3, FAB_Face(GetObjectByTag("gam_enforcer", 0), GetFirstPC()));
			DelayCommand(0.8, FAB_Face(GetObjectByTag("gam_enforcer", 1), GetFirstPC()));
		}
		else {
			if (nParam1 == 3) {
				object oDoton = GetObjectByTag("doton", 0);
				SetMinOneHP(oDoton, 0);
				ChangeToStandardFaction(oDoton, 12);
				AssignCommand(GetObjectByTag("gam_enforcer", 0), ActionAttack(oDoton, 0));
				AssignCommand(GetObjectByTag("gam_enforcer", 1), ActionAttack(oDoton, 0));
			}
			else {
				if (nParam1 == 4) {
					object oRamana = GetObjectByTag("ramana", 0);
					AssignCommand(oRamana, ClearAllActions());
					AssignCommand(oRamana, ActionMoveToObject(GetObjectByTag("wp_a1_exit", 0), 0, 1.0));
				}
				else {
					if (nParam1 == 5) {
						object oHarra = GetObjectByTag("harra", 0);
						AssignCommand(oHarra, ActionMoveToObject(GetObjectByTag("wp_a1_exit", 0), 1, 1.0));
					}
					else {
						if (nParam1 == 6) {
							object oTarget = GetObjectByTag("doton", 0);
							AssignCommand(oTarget, ClearAllEffects());
							AssignCommand(oTarget, ActionMoveToObject(GetObjectByTag("wp_a1_exit", 0), 1, 1.0));
							DelayCommand(4.0, DestroyObject(oTarget, 0.0, 1, 0.0, 0));
						}
						else {
							if (nParam1 == 7) {
								object oWp_a1_exit = GetObjectByTag("wp_a1_exit", 0);
								object oTarget2 = GetObjectByTag("harra", 0);
								object oTarget3 = GetObjectByTag("ramana", 0);
								AssignCommand(oTarget2, ClearAllActions());
								AssignCommand(oTarget2, ActionMoveToObject(oWp_a1_exit, 0, 1.0));
								AssignCommand(oTarget3, ClearAllActions());
								AssignCommand(oTarget3, ActionMoveToObject(oWp_a1_exit, 0, 1.0));
								DelayCommand(7.0, DestroyObject(oTarget2, 0.0, 1, 0.0, 0));
								DelayCommand(7.0, DestroyObject(oTarget3, 0.0, 1, 0.0, 0));
							}
							else {
								if (nParam1 == 8) {
									DestroyObject(GetObjectByTag("harra", 0), 0.0, 0, 0.0, 0);
									DestroyObject(GetObjectByTag("ramana", 0), 0.0, 0, 0.0, 0);
								}
							}
						}
					}
				}
			}
		}
	}
}
