// GetStringByStrRef hotfix

#include "k_inc_man"

 void main() {
 	SetGlobalBoolean("MAN_STEAM_OFF", 1);
 	SetGlobalBoolean("MAN_ST", 1);
 	int int1 = 1;
 	object oTarget = GetObjectByTag(("man27_steam0" + IntToString(int1)), 0);
 	while (GetIsObjectValid(oTarget)) {
 		SetVentActive(0, oTarget);
 		(int1++);
 		oTarget = GetObjectByTag(("man27_steam0" + IntToString(int1)), 0);
 	}
 }
