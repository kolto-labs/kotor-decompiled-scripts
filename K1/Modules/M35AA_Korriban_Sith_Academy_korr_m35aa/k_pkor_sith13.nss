#include "k_inc_kor35"

int StartingConditional() {

	int nGlobal = GetJoinSith() == 2 && d100(1) > 25;

	return nGlobal;
}
