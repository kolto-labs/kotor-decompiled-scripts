#include "k_inc_kas"

void main() {
	object oSpeaker = GetPCSpeaker();
	object oItem = GetItemPossessedBy(oSpeaker, "kas24_hortberr");
	SetUllerBerriesLocal(1);
	ActionTakeItem(oItem, oSpeaker);
}
