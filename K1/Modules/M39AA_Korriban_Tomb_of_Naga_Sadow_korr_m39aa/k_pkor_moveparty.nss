void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	object oK39_way_trappc0 = GetObjectByTag("k39_way_trappc0", 0);
	object oK39_way_trappc1 = GetObjectByTag("k39_way_trappc1", 0);
	object oK39_way_trappc2 = GetObjectByTag("k39_way_trappc2", 0);
	ActionPauseConversation();
	AssignCommand(oNPC, ActionMoveToObject(oK39_way_trappc0, 0, 1.0));
	if (GetIsObjectValid(oMember)) {
		DelayCommand(0.5, AssignCommand(oMember, ActionMoveToObject(oK39_way_trappc1, 0, 1.0)));
	}
	if (GetIsObjectValid(oMember2)) {
		DelayCommand(0.5, AssignCommand(oMember2, ActionMoveToObject(oK39_way_trappc2, 0, 1.0)));
	}
	ActionWait(3.0);
	ActionResumeConversation();
}
