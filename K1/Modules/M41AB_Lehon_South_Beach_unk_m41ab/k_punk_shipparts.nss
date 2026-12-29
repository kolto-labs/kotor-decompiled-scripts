#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_debug"

void main() {
	Db_PostString("FOUND SHIP PARTS", 5, 5, 5.0);
	SetGlobalBoolean("UNK_SHIPPARTS", 1);
	CreateItemOnObject("g_shipparts", GetPCSpeaker(), 1);
	DelayCommand(0.1, DestroyObject(OBJECT_SELF, 0.0, 0, 0.0));
}
