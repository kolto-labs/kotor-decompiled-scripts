#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	if (oEntering == GetFirstPC()) {
		if (GetGlobalNumber("506OND_End") == 0) {
			object oWP_spawn_geeda = GetObjectByTag("WP_spawn_geeda", 0);
			location lLoc = GetLocation(oWP_spawn_geeda);
			object oGeeda = CreateObject(1, "geeda", lLoc, 0);
			string string1 = "WP_geedagoods_0";
			int int2 = 1;
			while (int2 <= 4) {
				{
					string string2 = (string1 + IntToString(int2));
					object oTarget = GetObjectByTag(string2, 0);
					location lLoc2 = GetLocation(oTarget);
					object oGeedagoods = CreateObject(64, "geedagoods", lLoc2, 0);
					(int2++);
				}
			}
		}
	}
}
