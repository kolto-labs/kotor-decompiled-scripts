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
						}
						else {
							if ((nUser == 1007)) {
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
