#include "k_inc_tat"

void main() {
	object oSpeaker = GetPCSpeaker();
	object oItem = GetItemPossessedBy(OBJECT_SELF, "tat20aa_westmap");
	SetKraytMapGlobal(1);
	ActionGiveItem(oItem, oSpeaker);
 }
