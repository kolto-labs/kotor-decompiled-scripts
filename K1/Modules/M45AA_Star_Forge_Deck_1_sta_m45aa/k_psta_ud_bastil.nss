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
								object oSta_carth = GetObjectByTag("sta_carth", 0);
								object oPC = GetFirstPC();
								AssignCommand(oSta_carth, ClearAllActions());
								AssignCommand(oPC, ClearAllActions());
								SetGlobalFadeOut(1.0, 3.0, 0.0, 0.0, 0.0);
								DelayCommand(3.0, UT_NPC_InitConversation("sta_carth", "", OBJECT_INVALID));
								SetGlobalFadeIn(3.0, 1.0, 0.0, 0.0, 0.0);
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
