#include "k_inc_kor37"

int StartingConditional() {
	int bResult = (((GetStatueSwordCorrect() == 0) && GetTombTalkedTo()) && GetGlobalBoolean("KOR_SWORD_PLACED"));
	return bResult;
}
