#include "k_inc_kas"

int StartingConditional() {
	int bResult = ((GetKashyyykPazaakPlayedLocal() == 1) && (GetLastPazaakResult() == 0));
	return bResult;
}
