// Recovered effect routines shared by the estate evacuation and hangar scenes.

void FireExplosion(object oObject) {

	object oArea = GetArea(OBJECT_SELF);
	SignalEvent(oObject, EventUserDefined(2000));
}

void SpawnRubble(object oObject) {
	SignalEvent(oObject, EventUserDefined(2000));
	CreateObject(OBJECT_TYPE_PLACEABLE, "tar08_rubblebar", GetLocation(oObject), 0);
}
