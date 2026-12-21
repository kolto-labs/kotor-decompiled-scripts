#include "k_inc_dan"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == HOSTILE_RETREAT)) {
		UT_ReturnToBase("wp_homebase");
	}
	else {
		if (((nUser == 10) || (nUser == 1011))) {
			int nRandom = Random(3);
			switch (nRandom) {
				case 0:
					ActionPlayAnimation(22, 1.0, 10.0);
					break;
				case 1:
					ActionMoveToObject(GetNearestObjectByTag("wp_ambient", OBJECT_SELF, (2 + Random(2))), 0, 3.0);
					ActionPlayAnimation(108, 1.0, 0.0);
					break;
				case 2:
					ActionDoCommand(SetFacingPoint(GetPosition(GetNearestObject(1, OBJECT_SELF, 1))));
					ActionPlayAnimation(107, 1.0, 0.0);
					ActionPlayAnimation(107, 1.0, 0.0);
			}
			ActionDoCommand(SignalEvent(OBJECT_SELF, EventUserDefined(10)));
		}
	}
}
