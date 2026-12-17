#include "k_inc_generic"

void main() {
	GN_SetDayNightPresence(AMBIENT_PRESENCE_ALWAYS_PRESENT);
	GN_SetListeningPatterns();
	SetLocalNumber(OBJECT_SELF, 11, 6);
	GN_WalkWayPoints();
	AurPostString("k_drd_spawn01: Go go droid jump to waypoint!", 9, 15, 15.0);
	location lLocation = GetLocation(OBJECT_SELF);
	object oWP_DROID_EXTRAS = GetObjectByTag("WP_DROID_EXTRAS", 0);
	object oShapeObject = GetFirstObjectInShape(2, 20.0, lLocation, 0, 1, [0.0,0.0,0.0]);
	while (GetIsObjectValid(oShapeObject)) {
		if ((GetTag(oShapeObject) == "g_assassindrd01")) {
			SetCommandable(1, oShapeObject);
			AssignCommand(oShapeObject, ClearAllActions());
			AssignCommand(oShapeObject, ActionJumpToObject(oWP_DROID_EXTRAS, 1));
		}
		oShapeObject = GetNextObjectInShape(2, 20.0, lLocation, 0, 1, [0.0,0.0,0.0]);
	}
}
