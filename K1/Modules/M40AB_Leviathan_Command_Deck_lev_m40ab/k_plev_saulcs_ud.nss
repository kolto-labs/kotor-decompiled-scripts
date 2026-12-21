#include "k_inc_generic"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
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
							if ((GetCurrentHitPoints(OBJECT_SELF) < (GetMaxHitPoints(OBJECT_SELF) / 2))) {
								SetPlotFlag(OBJECT_SELF, 1);
								SurrenderToEnemies();
								ChangeToStandardFaction(OBJECT_SELF, 5);
								ApplyEffectToObject(2, EffectSleep(), OBJECT_SELF, 0.0);
								ActionStartConversation(OBJECT_SELF, "", 0, 0, 0, "", "", "", "", "", "");
							}
						}
						else {
							if ((nUser == 1007)) {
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
