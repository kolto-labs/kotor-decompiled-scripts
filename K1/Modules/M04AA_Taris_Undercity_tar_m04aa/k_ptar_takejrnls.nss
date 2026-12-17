#include "k_inc_utility"

void main() {
	object oItem = GetItemPossessedBy(GetFirstPC(), "ptar_appjournal");
	DestroyObject(oItem, 0.0, 0, 0.0);
	oItem = GetItemPossessedBy(GetFirstPC(), "ptar_rukjournal");
	DestroyObject(oItem, 0.0, 0, 0.0);
	oItem = GetItemPossessedBy(GetFirstPC(), "ptar_rukjournal");
	DestroyObject(oItem, 0.0, 0, 0.0);
	ActionPauseConversation();
	ActionPlayAnimation(11, 1.0, 3.0);
	ActionResumeConversation();
}
