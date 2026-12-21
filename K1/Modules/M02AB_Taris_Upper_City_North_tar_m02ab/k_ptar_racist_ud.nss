#include "k_inc_generic"
#include "k_inc_utility"

void PlayBullyIdle() {
	if ((!GetIsConversationActive())) {
		switch (Random(2)) {
			case 0:
				ActionPlayAnimation(107, 1.0, 0.0);
				break;
			default:
				ActionPlayAnimation(7, 1.0, 4.0);
		}
	}
	ActionDoCommand(PlayBullyIdle());
}

void main() {
	int nEvent = GetUserDefinedEventNumber();
	if ((nEvent == 1001)) {
		if ((!UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01))) {
			UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, 1);
			ActionDoCommand(PlayBullyIdle());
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
