#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
	}
	else {
		if ((nUser == 1002)) {
		}
		else {
			if ((nUser == 1003)) {
			}
			else {
				if ((nUser == 1004)) {
				}
				else {
					if ((nUser == 1005)) {
					}
					else {
						if ((nUser == 1006)) {
							if (((GetCurrentHitPoints(OBJECT_SELF) < (GetMaxHitPoints(OBJECT_SELF) / 2)) && (!GetLocalBoolean(OBJECT_SELF, 40)))) {
								SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
								DelayCommand(1.5, SetGlobalFadeIn(0.1, 1.0, 0.0, 0.0, 0.0));
								SetLocalBoolean(OBJECT_SELF, 40, 1);
								SurrenderToEnemies();
								ClearAllActions();
								ClearAllEffects();
								NoClicksFor(1.2);
								object oPC = GetFirstPC();
								object object3 = GetNextPC();
								object object5 = GetNextPC();
								AssignCommand(oPC, ClearAllActions());
								AssignCommand(oPC, ClearAllEffects());
								AssignCommand(object3, ClearAllActions());
								AssignCommand(object3, ClearAllEffects());
								AssignCommand(object5, ClearAllActions());
								AssignCommand(object5, ClearAllEffects());
								if ((GetCurrentHitPoints(oPC) < 1)) {
									ApplyEffectToObject(0, EffectResurrection(0), oPC, 0.0);
								}
								if ((GetCurrentHitPoints(object3) < 1)) {
									ApplyEffectToObject(0, EffectResurrection(0), object3, 0.0);
								}
								if ((GetCurrentHitPoints(object5) < 1)) {
									ApplyEffectToObject(0, EffectResurrection(0), object5, 0.0);
								}
								SetFakeCombatState(OBJECT_SELF, 1);
								SetFakeCombatState(oPC, 1);
								SetFakeCombatState(object3, 1);
								SetFakeCombatState(object5, 1);
								DelayCommand(0.5, AssignCommand(oPC, ClearAllActions()));
								DelayCommand(0.6, AssignCommand(oPC, ActionJumpToLocation(GetLocation(GetWaypointByTag("wp_cut_pc1")))));
								DelayCommand(0.5, AssignCommand(object3, ClearAllActions()));
								DelayCommand(0.6, AssignCommand(object3, ActionJumpToLocation(GetLocation(GetWaypointByTag("wp_cut_pc2")))));
								DelayCommand(0.5, AssignCommand(object5, ClearAllActions()));
								DelayCommand(0.6, AssignCommand(object5, ActionJumpToLocation(GetLocation(GetWaypointByTag("wp_cut_pc3")))));
								DelayCommand(0.5, ClearAllActions());
								DelayCommand(0.6, ActionJumpToLocation(GetLocation(GetWaypointByTag("wp_cut_vrook"))));
								DelayCommand(1.5, ActionStartConversation(GetFirstPC(), "vrook", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
							}
						}
						else {
							if ((nUser == 1007)) {
							}
							else {
								if ((nUser == 1008)) {
								}
								else {
									if ((nUser == 1009)) {
									}
									else {
										if ((nUser == 1010)) {
										}
										else {
											if ((nUser == 1011)) {
											}
											else {
												if ((nUser == HOSTILE_RETREAT)) {
													UT_ReturnToBase("wp_homebase");
												}
											}
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
}
