#include "k_inc_utility"

void sub1(object objectParam1);

void sub1(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
		if (GetGlobalNumber("TAR_GAMMOREANS_RUN") > 1) {
			ClearAllActions();
			sub1(OBJECT_SELF);
			DelayCommand(12.0, DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
			UT_PlotMoveObject(GetObjectByTag("tar05_gamrun", 0), 1);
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
								SetGlobalNumber("TAR_GAMMOREANS_RUN", (GetGlobalNumber("TAR_GAMMOREANS_RUN") + 1));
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
