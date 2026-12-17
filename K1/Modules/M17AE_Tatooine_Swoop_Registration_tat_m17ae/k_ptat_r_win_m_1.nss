#include "k_inc_tat_old"

int StartingConditional() {
	int iGender = GetGender(GetFirstPC());
	return ((GetRaceCompleteGlobal() == 3) && (iGender == 0));
}
