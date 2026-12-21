#include "k_inc_generic_v1"
#include "k_inc_utility"
#include "k_inc_sta_target"

void main() {
	int nEvent = GetUserDefinedEventNumber();
	object oTarget = STA_GetEncounterTarget(0);
	if ((nEvent == 1001)) {
		if (((!GetIsInCombat(OBJECT_SELF)) && (GetDistanceToObject(oTarget) >= 15.0))) {
			ActionMoveToObject(oTarget, 1, 13.0);
		}
		else {
			if (((!GetIsInCombat(OBJECT_SELF)) && (GetDistanceToObject(oTarget) < 15.0))) {
				ClearAllActions();
				GN_DetermineCombatRound(oTarget);
			}
		}
	}
	else {
		if ((nEvent == 1002)) {
		}
		else {
			if ((nEvent == 1003)) {
			}
			else {
				if ((nEvent == 1004)) {
				}
				else {
					if ((nEvent == 1005)) {
					}
					else {
						if ((nEvent == 1006)) {
						}
						else {
							if ((nEvent == 1007)) {
							}
							else {
								if ((nEvent == 1008)) {
								}
								else {
									if ((nEvent == 1009)) {
									}
									else {
										if ((nEvent == 1010)) {
										}
										else {
											if ((nEvent == HOSTILE_RETREAT)) {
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
