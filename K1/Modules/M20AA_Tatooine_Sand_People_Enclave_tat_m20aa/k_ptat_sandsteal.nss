// GetStringByStrRef hotfix

#include "k_inc_tat"

 // Prototypes
 int sub2(object objectParam1, int intParam2);
 int sub1(object objectParam1);

 int sub2(object objectParam1, int intParam2) {
 	int nLocalBool;
 	if (((intParam2 >= 0) && (intParam2 <= 19)) && GetIsObjectValid(objectParam1)) {
 		nLocalBool = GetLocalBoolean(objectParam1, intParam2);
 		if (nLocalBool > 0) {
 			return 1;
 		}
 	}
 	return 0;
 }

 int sub1(object objectParam1) {
 	return sub2(GetArea(objectParam1), SW_PLOT_BOOLEAN_01);
 }

 int StartingConditional() {
 	if (sub1(OBJECT_SELF) == 0) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
