#include "k_inc_generic"
#include "k_inc_utility"

 void main() {
 	int int1 = GetUserDefinedEventNumber();
 	if (int1 == 1001) {
 	}
 	else {
 		if (int1 == 1002) {
 		}
 		else {
 			if (int1 == 1003) {
 			}
 			else {
 				if (int1 == 1004) {
 					object oNearest = GetNearestCreature(3, 1, GetFirstPC(), 1, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF);
 					if (((!GetIsObjectValid(oNearest)) || (GetDistanceBetween(GetFirstPC(), oNearest) > 15.0)) && (GetDistanceBetween(GetFirstPC(), OBJECT_SELF) < 10.0)) {
 						UT_NPC_InitConversation(GetTag(OBJECT_SELF), "tar05_zaalbar", OBJECT_INVALID);
 					}
 				}
 				else {
 					if (int1 == 1005) {
 					}
 					else {
 						if (int1 == 1006) {
 						}
 						else {
 							if (int1 == 1007) {
 							}
 							else {
 								if (int1 == 1008) {
 								}
 								else {
 									if (int1 == 1009) {
 									}
 									else {
 										if (int1 == 1010) {
 										}
 										else {
 											if (int1 == HOSTILE_RETREAT) {
 												UT_ReturnToBase("wp_homebase");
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
 }
