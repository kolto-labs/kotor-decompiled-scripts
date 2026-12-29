#include "k_inc_generic"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if ((int1 == 1001)) {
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
							if ((GetCurrentHitPoints(OBJECT_SELF) < (GetMaxHitPoints(OBJECT_SELF) / 2))) {
								SetPlotFlag(OBJECT_SELF, 1);
								SurrenderToEnemies();
								ChangeToStandardFaction(OBJECT_SELF, 5);
								ApplyEffectToObject(2, EffectSleep(), OBJECT_SELF, 0.0);
								ActionStartConversation(OBJECT_SELF, "", 0, 0, 0, "", "", "", "", "", "");
							}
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
