#include "k_inc_tat"

 int StartingConditional() {
 	object oTat17_08yuka_01 = GetObjectByTag("tat17_08yuka_01", 0);
 	if ((GetHK47SoldLocal(oTat17_08yuka_01) == 1)) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
