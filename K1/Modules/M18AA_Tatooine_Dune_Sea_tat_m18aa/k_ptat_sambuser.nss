#include "k_inc_tat"

 void main() {
 	int int1 = GetUserDefinedEventNumber();
 	if ((int1 == 1001)) {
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
 								object oPC = GetFirstPC();
 								object oTat18_tusken_spk = GetObjectByTag("tat18_tusken_spk", 0);
 								SetGlobalNumber("tat_AmbushDead", (GetGlobalNumber("tat_AmbushDead") + 1));
 								if (((GetGlobalNumber("tat_AmbushDead") == 4) || (GetGlobalNumber("tat_AmbushDead") == 8))) {
 									CancelCombat(oPC);
 									AssignCommand(oTat18_tusken_spk, ActionStartConversation(oPC, "tat18_tuskamb", 0, 0, 1, "", "", "", "", "", ""));
 								}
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
