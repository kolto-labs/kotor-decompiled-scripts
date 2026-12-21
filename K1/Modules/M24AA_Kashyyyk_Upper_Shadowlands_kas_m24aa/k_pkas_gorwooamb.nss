#include "k_inc_kas"

void main() {
	object oEntering = GetEnteringObject();
	if (((GetHelpedFreyyrGlobal() == 1) && (GetIsPC(oEntering) == 1))) {
		UT_NPC_InitConversation("kas24_gorwook_01", "", OBJECT_INVALID);
		DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
	}
}
