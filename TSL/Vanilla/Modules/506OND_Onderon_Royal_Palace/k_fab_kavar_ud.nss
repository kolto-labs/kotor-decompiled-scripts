#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		if (GetLocalBoolean(OBJECT_SELF, 40)) {
			SetFacing(90.0);
			ActionPlayAnimation(15, 1.0, 6.0);
		}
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
							if ((!GetLocalBoolean(GetObjectByTag("tr_kavar_enter", 0), 34))) {
								return;
							}
							if (((GetCurrentHitPoints(OBJECT_SELF) < (GetMaxHitPoints(OBJECT_SELF) / 2)) && (!GetLocalBoolean(OBJECT_SELF, 41)))) {
								SetLocalBoolean(OBJECT_SELF, 41, 1);
								object oInvisoKreia = GetObjectByTag("InvisoKreia", 0);
								if ((!GetIsObjectValid(oInvisoKreia))) {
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
								if (((GetCurrentHitPoints(OBJECT_SELF) == 1) && GetLocalBoolean(OBJECT_SELF, 41))) {
									object object6 = GetObjectByTag("InvisoKreia", 0);
									if ((!GetIsObjectValid(object6))) {
										AurPostString("Could not find InvisoKreia.", 10, 10, 2.0);
									}
									else {
										SetLocalNumber(object6, 15, 1);
										SetLocalNumber(object6, 12, 1);
										GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 1);
										CancelCombat(OBJECT_SELF);
										CancelCombat(GetFirstPC());
										ClearAllEffects();
										ClearAllActions();
										ChangeToStandardFaction(OBJECT_SELF, 4);
										SetLocalBoolean(GetObjectByTag("tr_kavar_enter", 0), 34, 0);
										SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0);
										NoClicksFor(1.2);
										AssignCommand(object6, ActionStartConversation(GetFirstPC(), "lrn_form", 0, 0, 1, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
									}
								}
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
