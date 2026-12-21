#include "k_inc_kor33b"

int StartingConditional() {
	int bResult;
	object oKor33_mekel = GetObjectByTag("kor33_mekel", 0);
	bResult = (GetMekelRevealGlobal() && GetIsObjectValid(oKor33_mekel));
	return bResult;
}
