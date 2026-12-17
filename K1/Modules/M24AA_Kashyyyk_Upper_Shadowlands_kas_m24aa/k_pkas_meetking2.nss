#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	object oPC = GetFirstPC();
	object oKas24_basketspwn = GetWaypointByTag("kas24_basketspwn");
	location location1 = GetLocation(oKas24_basketspwn);
	UT_CreateObject(64, "kas24_baskettalk", location1);
	AssignCommand(oPC, DelayCommand(0.5, StartNewModule("kas_m23ad", "kas23_MeetKing", "", "", "", "", "", "")));
	DestroyObject(OBJECT_SELF, 0.0, 0, 0.0);
}
