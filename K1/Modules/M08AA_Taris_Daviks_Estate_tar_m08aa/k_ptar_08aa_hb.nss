#include "k_inc_utility"

void sub2(object objectParam1);
void sub1(object objectParam1);

void sub2(object objectParam1) {
	object oArea = GetArea(OBJECT_SELF);
	SignalEvent(objectParam1, EventUserDefined(2000));
}

void sub1(object objectParam1) {
	int int1;
	object oNPC;
	sub2(objectParam1);
	int1 = 0;
	while (int1 < GetPartyMemberCount()) {
		oNPC = GetPartyMemberByIndex(int1);
		if (GetDistanceBetween(objectParam1, oNPC) <= 5.0) {
			ApplyEffectToObject(0, EffectDamage((Random(16) + 5), 8, 0), oNPC, 0.0);
		}
		(int1++);
	}
}

void main() {
	if (GetGlobalBoolean("TAR_ESTATEEXPLOSIONS")) {
		object oTar08_wpexplosion;
		int nRandom;
		int int3 = 0;
		while (int3 < 3) {
			nRandom = Random(30);
			oTar08_wpexplosion = GetObjectByTag("tar08_wpexplosion", nRandom);
			DelayCommand((int3 * 1.0), sub1(oTar08_wpexplosion));
			(int3++);
		}
	}
}
