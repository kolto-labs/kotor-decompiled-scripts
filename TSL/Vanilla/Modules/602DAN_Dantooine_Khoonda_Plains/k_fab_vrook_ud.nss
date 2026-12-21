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
							int nGlobal = GetGlobalNumber("604DAN_Vrook_Status");
							int int5 = GetGlobalNumber("601DAN_Side");
							if (((int5 == 1) && (nGlobal == 3))) {
								return;
							}
							if (((GetCurrentHitPoints(OBJECT_SELF) < (GetMaxHitPoints(OBJECT_SELF) / 2)) && (!GetLocalBoolean(OBJECT_SELF, 40)))) {
								SetLocalBoolean(OBJECT_SELF, 40, 1);
								object oInvisoKreia = GetObjectByTag("InvisoKreia", 0);
								if ((!GetIsObjectValid(oInvisoKreia))) {
									AurPostString("Could not find InvisoKreia.", 10, 10, 2.0);
								}
								else {
									SetLocalNumber(oInvisoKreia, 12, 2);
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
								if (((GetCurrentHitPoints(OBJECT_SELF) == 1) && GetLocalBoolean(OBJECT_SELF, 40))) {
									object object5 = GetObjectByTag("InvisoKreia", 0);
									if ((!GetIsObjectValid(object5))) {
										AurPostString("Could not find InvisoKreia.", 10, 10, 2.0);
									}
									else {
										SetLocalNumber(object5, 15, 1);
										SetLocalNumber(object5, 12, 2);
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
