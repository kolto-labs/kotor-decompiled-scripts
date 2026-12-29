#include "k_inc_generic"
#include "k_inc_utility"

void sub4(object objectParam1);
void sub3();

void sub4(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void sub3() {
	if (!GetIsConversationActive()) {
		if (Random(3) > 0) {
			ActionPlayAnimation(107, 1.0, 0.0);
		}
		else {
			ActionWait(3.0);
		}
	}
	ActionDoCommand(sub3());
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
		if (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)) {
			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
			ActionDoCommand(sub3());
		}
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
										else {
											if (int1 == 2000) {
												sub4(OBJECT_SELF);
												ClearAllActions();
												UT_PlotMoveObject(GetObjectByTag("tar03_wpnpcext", 0), 1);
											}
											else {
												if (int1 == HOSTILE_RETREAT) {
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
