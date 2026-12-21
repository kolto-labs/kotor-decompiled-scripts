#include "k_inc_man"

void main() {
	SetGlobalBoolean("MAN_STEAM_OFF", 1);
	SetGlobalBoolean("MAN_ST", 1);
	int int1 = 1;
	object object1 = GetObjectByTag(("man27_steam0" + IntToString(int1)), 0);
	while (GetIsObjectValid(object1)) {
		SetVentActive(0, object1);
		(int1++);
		object1 = GetObjectByTag(("man27_steam0" + IntToString(int1)), 0);
	}
 }
