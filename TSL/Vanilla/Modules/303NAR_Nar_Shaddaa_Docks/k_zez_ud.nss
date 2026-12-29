#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
	}
	else {
		if ((int1 == 1002)) {
		}
		else {
			if ((int1 == 1003)) {
			}
			else {
				if ((int1 == 1004)) {
				}
				else {
					if ((int1 == 1005)) {
					}
					else {
						if ((int1 == 1006)) {
							if (((GetCurrentHitPoints(OBJECT_SELF) < (GetMaxHitPoints(OBJECT_SELF) / 2)) && (!GetLocalBoolean(OBJECT_SELF, 41)))) {
								SetLocalBoolean(OBJECT_SELF, 41, 1);
								object oInvisoKreia = GetObjectByTag("InvisoKreia", 0);
								if ((!GetIsObjectValid(oInvisoKreia))) {
									AurPostString("Could not find InvisoKreia.", 10, 10, 2.0);
								}
								else {
									SetLocalNumber(oInvisoKreia, 12, 3);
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
								if (((GetCurrentHitPoints(OBJECT_SELF) == 1) && GetLocalBoolean(OBJECT_SELF, 41))) {
									object object5 = GetObjectByTag("InvisoKreia", 0);
									if ((!GetIsObjectValid(object5))) {
										AurPostString("Could not find InvisoKreia.", 10, 10, 2.0);
									}
									else {
										SetLocalNumber(object5, 15, 1);
										SetLocalNumber(object5, 12, 3);
										GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1);
										CancelCombat(OBJECT_SELF);
										CancelCombat(GetFirstPC());
										ClearAllEffects();
										ClearAllActions();
										ChangeToStandardFaction(OBJECT_SELF, 4);
										SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0);
										NoClicksFor(1.2);
										AssignCommand(object5, ActionStartConversation(GetFirstPC(), "lrn_form", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
									}
								}
							}
						}
						else {
							if ((int1 == 1007)) {
							}
							else {
								if ((int1 == 1008)) {
								}
								else {
									if ((int1 == 1009)) {
									}
									else {
										if ((int1 == 1010)) {
										}
										else {
											if ((int1 == 1011)) {
											}
											else {
												if ((int1 == HOSTILE_RETREAT)) {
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
