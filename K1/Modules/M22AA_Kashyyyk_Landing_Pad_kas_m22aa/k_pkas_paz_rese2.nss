#include "k_inc_kas"

void main() {
	int bResult = GetKashyyykPazaakStateGlobal();
	SetKashyyykPazaakPlayedLocal(0);
	SetKashyyykLostLastGameLocal(0);
}
