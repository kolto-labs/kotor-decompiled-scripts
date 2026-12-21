#include "k_inc_tat"

int StartingConditional() {
	int int1 = (((GetFazzaPazzakPlayedLocal() == 1) && (GetLastPazaakResult() == 1)) && (GetFazzaPazzakStateGlobal() == 9));
	return int1;
}
