#include "k_inc_utility"

void main() {
	object object1 = GetItemPossessedBy(GetFirstPC(), "ptar_appjournal");
	DestroyObject(object1, 0.0, 0, 0.0);
	object1 = GetItemPossessedBy(GetFirstPC(), "ptar_rukjournal");
	DestroyObject(object1, 0.0, 0, 0.0);
	object1 = GetItemPossessedBy(GetFirstPC(), "ptar_rukjournal");
	DestroyObject(object1, 0.0, 0, 0.0);
	ActionPauseConversation();
	ActionPlayAnimation(11, 1.0, 3.0);
	ActionResumeConversation();
}
