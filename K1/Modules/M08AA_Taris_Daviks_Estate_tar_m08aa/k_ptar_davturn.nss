#include "k_inc_utility"

void sub2(object objectParam1);
void sub1(object objectParam1);

void sub2(object objectParam1) {
	SignalEvent(objectParam1, EventUserDefined(2000));
	CreateObject(64, "tar08_rubblebar", GetLocation(objectParam1), 0);
}

void sub1(object objectParam1) {
	object oArea = GetArea(OBJECT_SELF);
	SignalEvent(objectParam1, EventUserDefined(2000));
}

void main() {
	object oNearestTar08_ceilingfall = GetNearestObjectByTag("tar08_ceilingfall", GetObjectByTag("tar08_wpcollapse1", 0), 1);
	object object4 = GetNearestObjectByTag("tar08_ceilingfall", GetObjectByTag("tar08_wpcollapse0", 0), 1);
	AssignCommand(GetObjectByTag("Davik082", 0), SetFacing(GetFacing(GetObjectByTag("tar08_wpdavtour4", 0))));
	AssignCommand(GetObjectByTag("Calo082", 0), SetFacing(GetFacing(GetObjectByTag("tar08_wpspcalo2", 0))));
	sub1(GetNearestObjectByTag("tar08_wpexplosion", oNearestTar08_ceilingfall, 1));
	sub2(oNearestTar08_ceilingfall);
}
