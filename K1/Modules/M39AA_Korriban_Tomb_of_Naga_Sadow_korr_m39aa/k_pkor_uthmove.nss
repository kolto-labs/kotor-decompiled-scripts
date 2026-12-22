void main() {

	ActionPauseConversation();
	object oDoor = GetObjectByTag("kor39_kor36", 0);
	object oWP_Yuthura = GetObjectByTag("k39_way_yuthmove", 0);
	DelayCommand(0.5, AssignCommand(oDoor, ActionCloseDoor(oDoor)));

	DelayCommand(1.0, SetLocked(oDoor, TRUE));

	object oPC = GetFirstPC();
	object oYuthura = GetObjectByTag("kor39_yuthura", 0);

	DelayCommand(2.0, AssignCommand(oYuthura, ActionMoveToObject(oWP_Yuthura)));
	ActionMoveToObject(oPC);

	ActionResumeConversation();
}
