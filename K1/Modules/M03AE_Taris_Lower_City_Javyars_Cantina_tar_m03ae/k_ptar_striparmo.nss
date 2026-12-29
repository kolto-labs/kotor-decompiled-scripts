#include "k_inc_utility"
#include "k_inc_debug"
#include "k_inc_tar"

void sub1();

void sub1() {
	object object1;
	Db_PostString("STRIP", 5, 5, 5.0);
	object1 = TAR_StripSithArmor();
	if (GetIsObjectValid(object1)) {
		SetItemNonEquippable(object1, 1);
	}
}

void main() {
	object oEntering = GetEnteringObject();
	object object3;
	if (GetIsPC(oEntering)) {
		DelayCommand(1.0, sub1());
	}
}
