#include "k_inc_tat"

void main() {
	object oPC = GetFirstPC();
	object oItem = GetItemPossessedBy(oPC, "tat20_banthafod");
	if ((GetBanthaFollowLocal() == 0)) {
		if ((GetIsObjectValid(oItem) == 1)) {
			BeginConversation("", oPC);
		}
		else {
			BeginConversation("", OBJECT_SELF);
		}
	}
}
