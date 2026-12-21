#include "k_inc_tat"

int StartingConditional() {
	int int1 = ((GetFazzaPazzakStateGlobal() == 0) && (GetFazzaLostLastGameLocal() == 1));
	return int1;
}
