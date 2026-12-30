#include "k_inc_fab"

void main() {
	int nParam1 = GetScriptParameter(1);
	if (nParam1 == 1) {
		object oDoton = GetObjectByTag("doton", 0);
		ChangeToStandardFaction(oDoton, 12);
		object oGam_enforcer = GetObjectByTag("gam_enforcer", 0);
		object oTarget = GetObjectByTag("gam_enforcer", 1);
		AssignCommand(oGam_enforcer, ClearAllActions());
		AssignCommand(oTarget, ClearAllActions());
		ChangeToStandardFaction(oGam_enforcer, 11);
		ChangeToStandardFaction(oTarget, 11);
		AssignCommand(oGam_enforcer, ActionAttack(oDoton, 0));
		AssignCommand(oTarget, ActionAttack(oDoton, 0));
		ApplyEffectToObject(2, EffectCutSceneHorrified(), GetObjectByTag("doton", 0), (-1.0));
	}
	else {
		if (nParam1 == 2) {
			object oPC = GetFirstPC();
			object oTarget2 = GetObjectByTag("doton", 0);
			object oTarget3 = GetObjectByTag("gam_enforcer", 0);
			object oTarget4 = GetObjectByTag("gam_enforcer", 1);
			ChangeToStandardFaction(oTarget2, 2);
			AssignCommand(oTarget3, ClearAllActions());
			AssignCommand(oTarget4, ClearAllActions());
			DelayCommand(0.3, FAB_Face(oTarget3, oPC));
			DelayCommand(0.8, FAB_Face(oTarget4, oPC));
		}
		else {
			if (nParam1 == 3) {
				object oTarget5 = GetObjectByTag("doton", 0);
				object oTarget6 = GetObjectByTag("gam_enforcer", 0);
				object oTarget7 = GetObjectByTag("gam_enforcer", 1);
				SetMinOneHP(oTarget5, 0);
				ChangeToStandardFaction(oTarget5, 12);
				AssignCommand(oTarget6, ActionAttack(oTarget5, 0));
				AssignCommand(oTarget7, ActionAttack(oTarget5, 0));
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
							object oTarget8 = GetObjectByTag("doton", 0);
							AssignCommand(oTarget8, ClearAllEffects());
							AssignCommand(oTarget8, ActionMoveToObject(GetObjectByTag("wp_a1_exit", 0), 1, 1.0));
							DelayCommand(4.0, DestroyObject(oTarget8, 0.0, 1, 0.0, 0));
						}
						else {
							if (nParam1 == 7) {
								object oWp_a1_exit = GetObjectByTag("wp_a1_exit", 0);
								object oTarget9 = GetObjectByTag("harra", 0);
								object oTarget10 = GetObjectByTag("ramana", 0);
								AssignCommand(oTarget9, ClearAllActions());
								AssignCommand(oTarget9, ActionMoveToObject(oWp_a1_exit, 0, 1.0));
								AssignCommand(oTarget10, ClearAllActions());
								AssignCommand(oTarget10, ActionMoveToObject(oWp_a1_exit, 0, 1.0));
								DelayCommand(7.0, DestroyObject(oTarget9, 0.0, 1, 0.0, 0));
								DelayCommand(7.0, DestroyObject(oTarget10, 0.0, 1, 0.0, 0));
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
