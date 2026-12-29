#include "k_inc_tat"

 void main() {
 	int int1 = GetUserDefinedEventNumber();
 	object object1 = UT_GetNearestPCToObject(OBJECT_SELF);
 	if ((int1 == 1001)) {
 		if ((UT_GetTalkedToBooleanFlag(OBJECT_SELF) == 0)) {
 			SetFacingPoint(GetPosition(object1));
 			ActionPlayAnimation(106, 1.0, 0.0);
 		}
 	}
 	else {
 		if ((int1 == 1002)) {
 		}
 		else {
 			if ((int1 == 1003)) {
 			}
 			else {
 				if ((int1 == 1004)) {
 				}
 				else {
 					if ((int1 == 1005)) {
 					}
 					else {
 						if ((int1 == 1006)) {
 						}
 						else {
 							if ((int1 == 1007)) {
 								SetGlobalBoolean("tat_TanisDead", 1);
 							}
 							else {
 								if ((int1 == 1008)) {
 								}
 								else {
 									if ((int1 == 1009)) {
 									}
 									else {
 										if ((int1 == 1010)) {
 										}
 									}
 								}
 							}
 						}
 					}
 				}
 			}
 		}
 	}
 }
