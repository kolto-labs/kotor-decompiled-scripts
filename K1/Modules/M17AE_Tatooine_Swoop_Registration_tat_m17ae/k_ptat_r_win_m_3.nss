#include "k_inc_tat_old"

int StartingConditional() {
	int iGender = GetGender(GetFirstPC());
	return (((Random(3) == 0) && (GetRaceCompleteGlobal() == 3)) && (iGender == 0));
}
