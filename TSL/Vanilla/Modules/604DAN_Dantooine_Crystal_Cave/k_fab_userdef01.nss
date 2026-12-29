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
						}
						else {
							if ((int1 == 1007)) {
								int int3 = (GetGlobalNumber("604DAN_Merc_BodyCount") + 1);
								SetGlobalNumber("604DAN_Merc_BodyCount", int3);
								AurPostString(("Merc's Dead: " + IntToString(int3)), 5, int3, 5.0);
								AurPostString(("nDead = " + IntToString(int3)), 5, 9, 5.0);
								if ((int3 > 5)) {
									AurPostString("Waking Vrook up...", 5, 10, 5.0);
									object oNpc_vrook = GetObjectByTag("npc_vrook", 0);
									SetLocalBoolean(oNpc_vrook, 42, 1);
									AssignCommand(oNpc_vrook, PlayAnimation(0, 1.0, 1.0));
									DelayCommand(2.5, AssignCommand(oNpc_vrook, ClearAllActions()));
									DelayCommand(2.5, AssignCommand(oNpc_vrook, ActionStartConversation(GetFirstPC(), "vrook", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
								}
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
