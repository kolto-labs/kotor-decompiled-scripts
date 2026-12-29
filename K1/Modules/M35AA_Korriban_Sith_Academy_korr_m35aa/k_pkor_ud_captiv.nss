#include "k_inc_generic"
#include "k_inc_utility"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
		if (GetGlobalBoolean("KOR_END_HOSTILE")) {
			DestroyObject(OBJECT_SELF, 0.0, 1, 0.0);
		}
		if (((!GetIsInConversation(OBJECT_SELF)) && (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)))) {
			int nRandom = d4(1);
			if ((nRandom < 3)) {
				ClearAllActions();
				ActionPlayAnimation(13, 1.0, 5.0);
			}
			else {
				ClearAllActions();
				ActionPlayAnimation(6, 1.0, 5.0);
			}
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
