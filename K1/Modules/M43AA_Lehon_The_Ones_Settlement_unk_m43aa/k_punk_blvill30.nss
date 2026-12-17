#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_debug"

void main() {
	SetGlobalBoolean("UNK_BlackHolocron2", 1);
	DestroyObject(GetItemPossessedBy(GetFirstPC(), "g_i_datapad002"), 0.0, 0, 0.0);
	if (GetIsObjectValid(GetItemPossessedBy(GetFirstPC(), "punk_holocron"))) {
		Db_PostString("GOT HOLOCRON", 5, 5, 1.0);
		DestroyObject(GetItemPossessedBy(GetFirstPC(), "punk_holocron"), 0.0, 0, 0.0);
	}
	if (GetIsObjectValid(GetItemPossessedBy(GetFirstPC(), "AncientTome"))) {
		Db_PostString("GOT ANCIENT TOME", 5, 5, 1.0);
		DestroyObject(GetItemPossessedBy(GetFirstPC(), "AncientTome"), 0.0, 0, 0.0);
	}
	UT_SetTalkedToBooleanFlag(GetObjectByTag("unk43_oneatk", 0), 1);
	UT_SetTalkedToBooleanFlag(GetObjectByTag("unk43_onespk", 0), 1);
}
