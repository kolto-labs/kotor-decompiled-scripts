#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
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
						}
						else {
							if (int1 == 1007) {
								object oSta_carth = GetObjectByTag("sta_carth", 0);
								object oPC = GetFirstPC();
								AssignCommand(oSta_carth, ClearAllActions());
								AssignCommand(oPC, ClearAllActions());
								SetGlobalFadeOut(1.0, 3.0, 0.0, 0.0, 0.0);
								DelayCommand(3.0, UT_NPC_InitConversation("sta_carth", "", OBJECT_INVALID));
								SetGlobalFadeIn(3.0, 1.0, 0.0, 0.0, 0.0);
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
