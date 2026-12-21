#include "k_inc_dan_early"

void ReturnToHomeWaypoint(string stringParam1);

void ReturnToHomeWaypoint(string stringParam1) {
	object object1 = OBJECT_SELF;
	if (GetCommandable(object1)) {
		ClearAllActions();
		CancelCombat(object1);
		ActionMoveToObject(GetNearestObjectByTag("wp_homebase", OBJECT_SELF, 1), 1, 3.0);
		ActionDoCommand(SetCommandable(1, object1));
		SetCommandable(0, OBJECT_SELF);
	}
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	switch (int1) {
		case 50:
			ChangeToStandardFaction(OBJECT_SELF, 1);
			GN_DetermineCombatRound(OBJECT_INVALID);
			break;
	}
	if ((int1 == HOSTILE_RETREAT)) {
		ReturnToHomeWaypoint("wp_homebase");
	}
}
