#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
		if (((((!GetIsInConversation(OBJECT_SELF)) && (!GetIsInCombat(OBJECT_SELF))) && UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02)) && (GetGlobalNumber("KOR_LASHOWE_PLOT") < 2))) {
			ClearAllActions();
			object oKor35_lashcomp = GetObjectByTag("kor35_lashcomp", 0);
			vector vPosition = GetPosition(oKor35_lashcomp);
			SetFacingPoint(vPosition);
			ActionPlayAnimation(15, 1.0, 5.0);
		}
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
								SetGlobalNumber("KOR_LASHOWE_PLOT", 5);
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
