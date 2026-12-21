#include "k_inc_utility"

void main() {
	int nAmount = UT_DeterminesItemCost(5, 0);
	SetCustomToken(32, IntToString(nAmount));
}
