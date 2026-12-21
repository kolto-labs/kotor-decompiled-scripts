#include "k_inc_kor35"

int StartingConditional() {

	int nGlobal = GetSharState() == 1 || GetSharState() == 2;

	return nGlobal;
}
