#include "k_inc_tat"

 void main() {
 	object oSpeaker = GetPCSpeaker();
 	object object3 = GetItemPossessedBy(OBJECT_SELF, "tat20aa_westmap");
 	SetKraytMapGlobal(1);
 	ActionGiveItem(object3, oSpeaker);
 }
