#include "k_inc_fab"

// Prototypes
void sub1(int intParam1);

void sub1(int intParam1) {
	FAB_Spawn("sith_ass", intParam1);
}

void main() {
	object oEntering = GetEnteringObject();
	if (oEntering == GetFirstPC()) {
		object oTr_sith_ass = GetObjectByTag("tr_sith_ass", 0);
		if (GetIsObjectValid(oTr_sith_ass)) {
			if (!GetLocalBoolean(oTr_sith_ass, 40)) {
				SetLocalBoolean(oTr_sith_ass, 40, 1);
				sub1(0);
				sub1(1);
				DelayCommand(7.0, sub1(2));
				DelayCommand(8.0, sub1(3));
				DelayCommand(3.0, sub1(4));
				DelayCommand(10.0, sub1(5));
				DelayCommand(12.0, sub1(6));
			}
		}
	}
}
