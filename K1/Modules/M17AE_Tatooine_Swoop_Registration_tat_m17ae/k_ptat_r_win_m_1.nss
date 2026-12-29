// GetStringByStrRef hotfix

#include "k_inc_tat_old"

 int StartingConditional() {
 	int int1 = GetGender(GetFirstPC());
 	return ((GetRaceCompleteGlobal() == 3) && (int1 == 0));
 }
