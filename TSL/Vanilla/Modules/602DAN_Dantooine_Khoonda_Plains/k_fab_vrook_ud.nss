#include "k_inc_hawk"

// Prototypes
void sub2(string stringParam1);
void sub1(int intParam1, int intParam2);

void sub2(string stringParam1) {
	object object1 = OBJECT_SELF;
	if (GetCommandable(object1)) {
		ClearAllActions();
		CancelCombat(object1);
		ActionMoveToObject(GetNearestObjectByTag("wp_homebase", OBJECT_SELF, 1), 1, 3.0);
		ActionDoCommand(SetCommandable(1, object1));
		SetCommandable(0, OBJECT_SELF);
	}
}

void sub1(int intParam1, int intParam2) {
	SetLocalBoolean(OBJECT_SELF, intParam1, intParam2);
}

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
									sub1(SW_FLAG_AI_OFF, 1);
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
										sub1(SW_FLAG_AI_OFF, 1);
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
													sub2("wp_homebase");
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
