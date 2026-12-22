void main() {

	object oUser = GetLastUsedBy();

	ActionStartConversation(oUser, "", FALSE, CONVERSATION_TYPE_COMPUTER, FALSE);
}
