#include "k_inc_dan"

int StartingConditional() {
	DestroyObject(GetItemInSlot(4, GetFirstPC()), 0.0, 0, 0.0);
	DestroyObject(GetItemInSlot(4, GetBastila()), 0.0, 0, 0.0);
	return 1;
}
