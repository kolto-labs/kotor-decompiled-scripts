// GetStringByStrRef hotfix

#include "k_inc_tat_old"

 int StartingConditional() {
 	int int1 = GetGender(GetFirstPC());
 	return (((Random(3) == 0) && (GetRaceCompleteGlobal() == 3)) && (int1 == 1));
 }
