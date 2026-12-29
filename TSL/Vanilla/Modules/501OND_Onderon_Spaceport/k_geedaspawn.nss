#include "k_inc_utility"

void main() {
	object oEntering = GetEnteringObject();
	if ((oEntering == GetFirstPC())) {
		if ((GetGlobalNumber("506OND_End") == 0)) {
			object oWP_spawn_geeda = GetObjectByTag("WP_spawn_geeda", 0);
			location location1 = GetLocation(oWP_spawn_geeda);
			object oGeeda = CreateObject(1, "geeda", location1, 0);
			string string1 = "WP_geedagoods_0";
			int int2 = 1;
			while ((int2 <= 4)) {
				{
					string string2 = (string1 + IntToString(int2));
					object object8 = GetObjectByTag(string2, 0);
					location location3 = GetLocation(object8);
					object oGeedagoods = CreateObject(64, "geedagoods", location3, 0);
					(int2++);
				}
			}
		}
	}
}
