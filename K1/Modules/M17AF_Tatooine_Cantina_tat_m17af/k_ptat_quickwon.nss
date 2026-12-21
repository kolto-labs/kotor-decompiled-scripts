#include "k_inc_tat"

int StartingConditional() {
	int bResult = ((GetPazzakJustPlayedLocal() == 1) && (GetLastPazaakResult() == 1));
	return bResult;
}
