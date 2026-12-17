#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_debug"

void main() {
	SetGlobalBoolean("UNK_BlackHolocron", 1);
	if (GetIsObjectValid(GetItemPossessedBy(GetFirstPC(), "punk_holocron"))) {
		Db_PostString("GOT HOLOCRON", 5, 5, 1.0);
		DestroyObject(GetItemPossessedBy(GetFirstPC(), "punk_holocron"), 0.0, 0, 0.0);
	}
}
