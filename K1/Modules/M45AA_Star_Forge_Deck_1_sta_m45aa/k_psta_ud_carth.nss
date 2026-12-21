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
								object oSta_bastila = GetObjectByTag("sta_bastila", 0);
								object oPC = GetFirstPC();
								if (GetIsObjectValid(oSta_bastila)) {
									object oBastila = GetObjectByTag("sta_bastila", 0);
									object oPlayer = GetFirstPC();
									AssignCommand(oBastila, ClearAllActions());
									AssignCommand(oPlayer, ClearAllActions());
									SetGlobalFadeOut(1.0, 3.0, 0.0, 0.0, 0.0);
									DelayCommand(3.0, UT_NPC_InitConversation("sta_bastila", "", OBJECT_INVALID));
									SetGlobalFadeIn(3.0, 1.0, 0.0, 0.0, 0.0);
								}
								else {
									object oPlayerToMove = GetFirstPC();
									object oSta_way_exit = GetObjectByTag("sta_way_exit", 0);
									AssignCommand(oPlayerToMove, ClearAllActions());
									AssignCommand(oPlayerToMove, ActionMoveToObject(oSta_way_exit, 0, 1.0));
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
