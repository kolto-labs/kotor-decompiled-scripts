void main() {

	CancelCombat(GetLastUsedBy());

	ActionStartConversation(GetPartyMemberByIndex(0), "", FALSE, CONVERSATION_TYPE_COMPUTER, FALSE);
}
