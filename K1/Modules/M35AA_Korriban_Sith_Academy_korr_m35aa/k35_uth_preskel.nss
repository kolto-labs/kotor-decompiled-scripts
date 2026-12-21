#include "k_inc_kor35"

void main() {

	int nGlobal = GetGlobalNumber("KOR_SITH_PRESTIGE");

	SetGlobalNumber("KOR_SITH_PRESTIGE", nGlobal + 1);

	SetKelDoubt(3);
}
