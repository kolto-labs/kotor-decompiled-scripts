#include "k_inc_utility"

void main() {
	object object1 = GetItemPossessedBy(GetFirstPC(), "g_i_medeqpmnt01");
	UT_AlterItemStack(object1, 1, 1);
}
