#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oNearestSta_bastila = GetNearestObjectByTag("sta_bastila", OBJECT_SELF, 1);
	object oNearestBastila = GetNearestObjectByTag("Bastila", OBJECT_SELF, 1);
	object oPC = GetFirstPC();
	if ((((((GetGlobalNumber("G_FinalChoice") == 2) && (!GetIsObjectValid(oNearestSta_bastila))) && (!GetIsObjectValid(oNearestBastila))) && (!GetGlobalBoolean("STA_BASTSITH"))) && (GetEnteringObject() == oPC))) {
		object oSta_way_bastila = GetObjectByTag("sta_way_bastila", 0);
		location lLocation = GetLocation(oSta_way_bastila);
		DelayCommand(0.5, UT_CreateObject(1, "sta_bastila", lLocation));
		SetGlobalBoolean("STA_BASTSITH", 1);
		Db_PostString("Bastila created", 10, 10, 5.0);
	}
	else {
		if ((((GetGlobalNumber("G_FinalChoice") == 1) && (!GetGlobalBoolean("STA_BASTSITH"))) && (GetEnteringObject() == oPC))) {
			object oSta_way_sith1 = GetObjectByTag("sta_way_sith1", 0);
			object oSta_way_sith2 = GetObjectByTag("sta_way_sith2", 0);
			object oSta_way_sith3 = GetObjectByTag("sta_way_sith3", 0);
			location location3 = GetLocation(oSta_way_sith1);
			location location5 = GetLocation(oSta_way_sith2);
			location location7 = GetLocation(oSta_way_sith3);
			DelayCommand(0.5, UT_CreateObject(1, "sta_sith1", location3));
			DelayCommand(0.5, UT_CreateObject(1, "sta_sith2", location5));
			DelayCommand(0.5, UT_CreateObject(1, "sta_sith3", location7));
			Db_PostString("Sith created", 10, 10, 5.0);
			SetGlobalBoolean("STA_BASTSITH", 1);
		}
		else {
			if ((GetEnteringObject() == oPC)) {
				Db_PostString("Nothing created", 10, 10, 5.0);
			}
		}
	}
}
