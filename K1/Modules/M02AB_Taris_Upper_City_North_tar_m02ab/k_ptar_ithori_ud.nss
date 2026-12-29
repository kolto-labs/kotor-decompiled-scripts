#include "k_inc_generic"
#include "k_inc_utility"

void sub3();

void sub3() {
	if (!GetIsConversationActive()) {
		ActionPlayAnimation(18, 1.0, 3.0);
	}
	else {
		ActionWait(3.0);
	}
	ActionDoCommand(sub3());
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
		if (!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01)) {
			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
			sub3();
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
												GN_SetSpawnInCondition(SW_FLAG_EVENT_ON_HEARTBEAT, 0);
												ClearAllActions();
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
