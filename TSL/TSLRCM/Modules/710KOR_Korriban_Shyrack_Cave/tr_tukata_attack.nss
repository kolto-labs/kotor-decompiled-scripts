#include "k_inc_ai_old"

void main() {
	object oEntering = GetEnteringObject();
	if ((!GetIsPartyLeader(oEntering))) {
		return;
	}
	if (GetLocalBoolean(OBJECT_SELF, 40)) {
		return;
	}
	SetLocalBoolean(OBJECT_SELF, 40, 1);
	location lLocation = GetLocation(GetNearestObjectByTag("wp_tukata_attack", OBJECT_SELF, 1));
	object oShapeObject = GetFirstObjectInShape(4, 30.0, lLocation, 0, 1, [0.0,0.0,0.0]);
	while (GetIsObjectValid(oShapeObject)) {
		if ((GetTag(oShapeObject) == "g_tukata02")) {
			ChangeToStandardFaction(oShapeObject, 3);
			AssignCommand(oShapeObject, GN_OldDetermineCombatRound(OBJECT_INVALID));
		}
		oShapeObject = GetNextObjectInShape(4, 30.0, lLocation, 0, 1, [0.0,0.0,0.0]);
	}
}
