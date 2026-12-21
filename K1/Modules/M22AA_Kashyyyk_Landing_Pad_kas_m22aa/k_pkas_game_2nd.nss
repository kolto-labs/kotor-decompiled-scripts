#include "k_inc_kas"

int StartingConditional() {
	int bResult = ((GetKashyyykPazaakStateGlobal() == 0) && (GetKashyyykLostLastGameLocal() == 1));
	return bResult;
}
