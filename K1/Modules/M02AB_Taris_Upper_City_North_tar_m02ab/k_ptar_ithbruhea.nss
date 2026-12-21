#include "k_inc_utility"

void main() {
	object oItem = GetItemPossessedBy(GetFirstPC(), "g_i_medeqpmnt01");
	UT_AlterItemStack(oItem, 1, 1);
}
