#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_kas"

void main() {
	object oEntering = GetEnteringObject();
	if ((GetHelpedFreyyrGlobal() == 1) && (GetIsPC(oEntering) == TRUE)) {
		UT_NPC_InitConversation("kas24_gorwook_01", "", OBJECT_INVALID);
		DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
	}
}
