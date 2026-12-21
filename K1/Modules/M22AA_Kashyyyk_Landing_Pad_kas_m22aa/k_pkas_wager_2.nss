#include "k_inc_kas"

int StartingConditional() {
	int bResult = (GetKashyyykPazaakStateGlobal() < 8);
	return bResult;
}
