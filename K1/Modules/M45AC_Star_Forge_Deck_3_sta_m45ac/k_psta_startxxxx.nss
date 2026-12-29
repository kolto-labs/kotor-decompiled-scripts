#include "k_inc_utility"

void sub1(location locationParam1);

void sub1(location locationParam1) {
	CreateObject(1, "test_droid", locationParam1, 0);
}

void main() {
	location lLoc = GetLocation(GetObjectByTag("test_droid_spawn", 0));
	object oTest_droid = GetObjectByTag("test_droid", 0);
	if (GetIsObjectValid(oTest_droid)) {
		DestroyObject(oTest_droid, 0.0, 1, 0.0);
		sub1(lLoc);
	}
	else {
		sub1(lLoc);
	}
}
