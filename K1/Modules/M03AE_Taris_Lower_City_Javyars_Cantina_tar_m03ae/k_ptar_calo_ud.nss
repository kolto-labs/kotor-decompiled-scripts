#include "k_inc_debug"
#include "k_inc_generic"
#include "k_inc_utility"

void sub3(object objectParam1);

void sub3(object objectParam1) {
	UT_SetPlotBooleanFlag(objectParam1, SW_PLOT_BOOLEAN_10, 1);
}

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
												Db_PostString("CALO LEAVE", 5, 5, 5.0);
												GN_SetSpawnInCondition(SW_FLAG_AI_OFF, 0);
												sub3(OBJECT_SELF);
												ActionMoveToObject(GetObjectByTag("p_exit", 0), 0, 1.0);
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
