#include "k_inc_utility"

void main() {
	CreateItemOnObject("lev40_spacesuit", GetFirstPC(), 1);
	DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
}
