#include "k_inc_dan_v1"

void main() {
	int int1 = GetUserDefinedEventNumber();
	switch (int1) {
		case 50:
			ChangeToStandardFaction(OBJECT_SELF, 1);
			GN_DetermineCombatRound();
			break;
	}
	if (int1 == HOSTILE_RETREAT) {
		UT_ReturnToBase("wp_homebase");
	}
}
