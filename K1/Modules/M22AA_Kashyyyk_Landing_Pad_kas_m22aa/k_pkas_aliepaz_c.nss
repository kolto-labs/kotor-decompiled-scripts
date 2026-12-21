#include "k_inc_kas"

int StartingConditional() {
	int bResult = (((GetKashyyykPazaakPlayedLocal() == 1) && (GetLastPazaakResult() == 1)) && (GetKashyyykPazaakStateGlobal() == 10));
	return bResult;
}
