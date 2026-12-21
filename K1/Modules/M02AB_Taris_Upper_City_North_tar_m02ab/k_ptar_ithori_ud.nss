#include "k_inc_generic"
#include "k_inc_utility"

void PlayIthorianIdle() {
	if ((!GetIsConversationActive())) {
		ActionPlayAnimation(18, 1.0, 3.0);
	}
	else {
		ActionWait(3.0);
	}
	ActionDoCommand(PlayIthorianIdle());
}

void main() {
	int nEvent = GetUserDefinedEventNumber();
	if ((nEvent == 1001)) {
		if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
			PlayIthorianIdle();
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
											if ((nEvent == 2000)) {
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
