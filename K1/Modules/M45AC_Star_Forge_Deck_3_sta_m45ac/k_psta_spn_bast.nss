#include "k_inc_utility"

void main() {
	object oSta_way_bastend = GetObjectByTag("sta_way_bastend", 0);
	location lLocation = GetLocation(oSta_way_bastend);
	UT_CreateObject(1, "sta_bastila", lLocation);
	DelayCommand(0.5, ActionMoveToObject(GetObjectByTag("sta_bastila", 0), 0, 1.0));
}
