#include "k_inc_tat"

int StartingConditional() {
	int int1 = ((GetFazzaPazzakStateGlobal() == 1) && (GetFazzaLostLastGameLocal() == 0));
	return int1;
}
