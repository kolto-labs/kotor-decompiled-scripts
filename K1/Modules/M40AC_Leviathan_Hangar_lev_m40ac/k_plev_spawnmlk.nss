#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oEntering = GetEnteringObject();
	object oLev40_blastdoorb = GetObjectByTag("lev40_blastdoorb", 0);
	object object5;
	object object6;
	location lLocation = GetLocation(GetObjectByTag("lev_malak_spawn_wp", 0));
	int int1;
	string string1;
	if ((GetIsPC(oEntering) && (!UT_GetTalkedToBooleanFlag(OBJECT_SELF)))) {
		if ((((GetClassByPosition(1, GetFirstPC()) == 2) || (GetClassByPosition(2, GetFirstPC()) == 2)) || (GetClassByPosition(3, GetFirstPC()) == 2))) {
			string1 = "lev40_darthmala2";
			Db_PostString("SCOUNDREL MALAK SPAWNED", 5, 5, 5.0);
		}
		else {
			string1 = "lev40_darthmalak";
			Db_PostString("NORMAL MALAK SPAWNED", 5, 5, 5.0);
		}
		UT_SetTalkedToBooleanFlag(OBJECT_SELF, 1);
		UT_CreateObject(1, string1, lLocation);
	}
}
