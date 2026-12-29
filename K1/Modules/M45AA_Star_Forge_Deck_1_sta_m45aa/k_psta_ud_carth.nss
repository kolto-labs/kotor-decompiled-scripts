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
								object oSta_bastila = GetObjectByTag("sta_bastila", 0);
								object oPC = GetFirstPC();
								if (GetIsObjectValid(oSta_bastila)) {
									object oTarget = GetObjectByTag("sta_bastila", 0);
									object oPC2 = GetFirstPC();
									AssignCommand(oTarget, ClearAllActions());
									AssignCommand(oPC2, ClearAllActions());
									SetGlobalFadeOut(1.0, 3.0, 0.0, 0.0, 0.0);
									DelayCommand(3.0, UT_NPC_InitConversation("sta_bastila", "", OBJECT_INVALID));
									SetGlobalFadeIn(3.0, 1.0, 0.0, 0.0, 0.0);
								}
								else {
									object oPC3 = GetFirstPC();
									object oSta_way_exit = GetObjectByTag("sta_way_exit", 0);
									AssignCommand(oPC3, ClearAllActions());
									AssignCommand(oPC3, ActionMoveToObject(oSta_way_exit, 0, 1.0));
								}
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
