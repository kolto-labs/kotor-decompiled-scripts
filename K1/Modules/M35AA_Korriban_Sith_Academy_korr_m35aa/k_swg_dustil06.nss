void main() {

	SetGlobalNumber("KOR_DANEL", 4);
	object oDatapad = GetObjectByTag("datapad", 0);

	ActionTakeItem(oDatapad, GetPCSpeaker());

	object oExitWP = GetObjectByTag("k35_way_entrance", 0);

	ActionMoveToObject(oExitWP, 1, 1.0);
	ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, TRUE));
	SetCommandable(FALSE, OBJECT_SELF);
}
