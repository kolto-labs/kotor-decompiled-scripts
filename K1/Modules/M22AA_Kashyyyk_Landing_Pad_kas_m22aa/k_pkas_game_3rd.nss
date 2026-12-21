#include "k_inc_kas"

int StartingConditional() {
	int bResult = ((GetKashyyykPazaakStateGlobal() == 1) && (GetKashyyykLostLastGameLocal() == 0));
	return bResult;
}
