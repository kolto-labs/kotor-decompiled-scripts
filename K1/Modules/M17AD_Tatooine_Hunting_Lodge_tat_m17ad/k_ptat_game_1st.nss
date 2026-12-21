#include "k_inc_tat"

int StartingConditional() {
	int int1 = ((GetFazzaPazzakStateGlobal() == 0) && (GetFazzaLostLastGameLocal() == 0));
	return int1;
}
