#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
		if (((((!GetIsInConversation(OBJECT_SELF)) && (!GetIsInCombat(OBJECT_SELF))) && UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02)) && (GetGlobalNumber("KOR_LASHOWE_PLOT") < 2))) {
			ClearAllActions();
			object oKor35_lashcomp = GetObjectByTag("kor35_lashcomp", 0);
			vector vPosition = GetPosition(oKor35_lashcomp);
			SetFacingPoint(vPosition);
			ActionPlayAnimation(15, 1.0, 5.0);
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
						}
						else {
							if ((nUser == 1007)) {
								SetGlobalNumber("KOR_LASHOWE_PLOT", 5);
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
