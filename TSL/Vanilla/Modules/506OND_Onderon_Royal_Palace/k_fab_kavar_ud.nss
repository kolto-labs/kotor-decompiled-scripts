#include "k_inc_hawk"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
		if (GetLocalBoolean(OBJECT_SELF, 40)) {
			SetFacing(90.0);
			ActionPlayAnimation(15, 1.0, 6.0);
		}
	}
	else {
		if (int1 == 1002) {
		}
		else {
			if (int1 == 1003) {
			}
			else {
				if (int1 == 1004) {
				}
				else {
					if (int1 == 1005) {
					}
					else {
						if (int1 == 1006) {
							if (!GetLocalBoolean(GetObjectByTag("tr_kavar_enter", 0), 34)) {
								return;
							}
							if ((GetCurrentHitPoints(OBJECT_SELF) < (GetMaxHitPoints(OBJECT_SELF) / 2)) && (!GetLocalBoolean(OBJECT_SELF, 41))) {
								SetLocalBoolean(OBJECT_SELF, 41, 1);
								object oInvisoKreia = GetObjectByTag("InvisoKreia", 0);
								if (!GetIsObjectValid(oInvisoKreia)) {
									AurPostString("Could not find InvisoKreia.", 10, 10, 2.0);
								}
								else {
									SetLocalNumber(oInvisoKreia, 12, 1);
									GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1);
									CancelCombat(OBJECT_SELF);
									CancelCombat(GetFirstPC());
									ClearAllEffects();
									ClearAllActions();
									SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);
									NoClicksFor(1.2);
									AssignCommand(oInvisoKreia, ActionStartConversation(GetFirstPC(), "lrn_form", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
								}
							}
							else {
								if ((GetCurrentHitPoints(OBJECT_SELF) == 1) && GetLocalBoolean(OBJECT_SELF, 41)) {
									object oTarget = GetObjectByTag("InvisoKreia", 0);
									if (!GetIsObjectValid(oTarget)) {
										AurPostString("Could not find InvisoKreia.", 10, 10, 2.0);
									}
									else {
										SetLocalNumber(oTarget, 15, 1);
										SetLocalNumber(oTarget, 12, 1);
										GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1);
										CancelCombat(OBJECT_SELF);
										CancelCombat(GetFirstPC());
										ClearAllEffects();
										ClearAllActions();
										ChangeToStandardFaction(OBJECT_SELF, 4);
										SetLocalBoolean(GetObjectByTag("tr_kavar_enter", 0), 34, 0);
										SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0);
										NoClicksFor(1.2);
										AssignCommand(oTarget, ActionStartConversation(GetFirstPC(), "lrn_form", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
									}
								}
							}
						}
						else {
							if (int1 == 1007) {
							}
							else {
								if (int1 == 1008) {
								}
								else {
									if (int1 == 1009) {
									}
									else {
										if (int1 == 1010) {
										}
										else {
											if (int1 == 1011) {
											}
											else {
												if (int1 == HOSTILE_RETREAT) {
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
