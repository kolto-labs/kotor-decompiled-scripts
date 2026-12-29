void main() {
	object oUser = GetLastUsedBy();
	if (!GetIsPartyLeader(oUser)) {
		return;
	}
	DelayCommand(0.2, AssignCommand(GetObjectByTag("ritual_leader", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
}
