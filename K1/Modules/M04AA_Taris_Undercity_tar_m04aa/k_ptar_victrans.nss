#include "k_inc_utility"

// Prototypes
void sub2(object objectParam1, location locationParam2);
void sub1(object objectParam1);

void sub2(object objectParam1, location locationParam2) {
	if ((!GetIsObjectValid(objectParam1))) {
		return;
	}
	if ((GetCurrentHitPoints(objectParam1) < 1)) {
		ApplyEffectToObject(0, EffectResurrection(), objectParam1, 0.0);
		ApplyEffectToObject(0, EffectHeal(1), objectParam1, 0.0);
	}
	SetCommandable(1, objectParam1);
	AssignCommand(objectParam1, ClearAllActions());
	AssignCommand(objectParam1, ActionJumpToLocation(locationParam2));
}

void sub1(object objectParam1) {
	location location1 = GetLocation(objectParam1);
	object oPtar_wpgraveyard = GetObjectByTag("ptar_wpgraveyard", 0);
	sub2(objectParam1, GetLocation(oPtar_wpgraveyard));
	CreateObject(1, "tar04_rakghoul", location1, 0);
}

void main() {
	sub1(GetObjectByTag("rakghoulvic00", 0));
	sub1(GetObjectByTag("rakghoulvic01", 0));
	sub1(GetObjectByTag("rakghoulvic02", 0));
}
