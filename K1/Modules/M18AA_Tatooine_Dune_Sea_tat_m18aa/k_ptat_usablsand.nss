#include "k_inc_tat"

 void main() {
 	object oEntering = GetEnteringObject();
 	if ((GetIsPC(oEntering) == 1)) {
 		SandpeopleDisguiseUsable();
 	}
 }
