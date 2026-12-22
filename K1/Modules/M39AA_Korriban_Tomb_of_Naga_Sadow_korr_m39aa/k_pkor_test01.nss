void main() {

	SetGlobalNumber("KOR_FINAL_TEST", 1);
	object oDoor = GetObjectByTag("k39_door_uthar", 0);
	SetLocked(oDoor, FALSE);
	object oWP_Yuthura = GetObjectByTag("k39_way_yuthura", 0);

	object oYuthura = GetObjectByTag("kor39_yuthura", 0);

	AssignCommand(oYuthura, ActionMoveToObject(oWP_Yuthura));

	AssignCommand(oYuthura, ActionDoCommand(SetFacing(DIRECTION_EAST)));
	object oWP_Uthar = GetObjectByTag("k39_way_uthar", 0);

	DelayCommand(0.5, ActionMoveToObject(oWP_Uthar));
	DelayCommand(2.0, ActionDoCommand(SetFacing(DIRECTION_EAST)));
}
