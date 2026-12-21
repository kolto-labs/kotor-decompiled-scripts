#include "k_inc_man_early"

int GetStarMapOpenAnimation(int intParam1) {
	if ((intParam1 == 0)) {
		return 204;
	}
	else {
		if ((intParam1 == 10)) {
			return 205;
		}
		else {
			if ((intParam1 == 20)) {
				return 206;
			}
			else {
				if ((intParam1 == 30)) {
					return 207;
				}
				else {
					if ((intParam1 == 40)) {
						return 209;
					}
				}
			}
		}
	}
	return (-1);
 }

void main() {
	int nUserEvent = GetUserDefinedEventNumber();
	switch (nUserEvent) {
		case 10:
			ActionPlayAnimation(200, 1.0, 0.0);
			ActionPlayAnimation(GetStarMapOpenAnimation(GetGlobalNumber("K_STAR_MAP")), 1.0, 0.0);
			ActionDoCommand(SignalEvent(GetObjectByTag("man28_starmapobj", 0), EventUserDefined(0)));
			break;
		case 20:
			ActionDoCommand(SignalEvent(GetObjectByTag("man28_starmapobj", 0), EventUserDefined(0)));
			break;
	}
 }
