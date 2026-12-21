#include "k_inc_kas"

void main() {
	object oKas24_droidnorth = GetWaypointByTag("kas24_droidnorth");
	object oKas24_droidsouth = GetWaypointByTag("kas24_droidsouth");
	if ((GetDroidNorthLocal() == 1)) {
		DelayCommand(1.0, ActionMoveToObject(oKas24_droidnorth, 0, 1.0));
	}
	else {
		if ((GetDroidSouthLocal() == 1)) {
			DelayCommand(1.0, ActionMoveToObject(oKas24_droidsouth, 0, 1.0));
		}
	}
}
