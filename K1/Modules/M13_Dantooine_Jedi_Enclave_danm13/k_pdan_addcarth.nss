#include "k_inc_dan"

void sub1(int intParam1);

void sub1(int intParam1) {
	int int1 = 0;
	while (int1 <= 8) {
		if (GetNPCSelectability(int1) != intParam1) {
			SetNPCSelectability(int1, intParam1);
		}
		(int1++);
	}
}

void main() {
	object object1 = OBJECT_SELF;
	if (IsAvailableCreature(2) == FALSE) {
		AddAvailableNPCByTemplate(2, "p_carth");
	}
	SetGlobalBoolean("DAN_CARTH_AT_JEDI", 0);
	SetGlobalBoolean("DAN_CARTH_BACKUP", 1);
	sub1(1);
	SetNPCSelectability(0, 0);
	AssignCommand(GetFirstPC(), ShowPartySelectionGUI("", 0xFFFFFFFF, 0xFFFFFFFF));
	DestroyObject(object1, 0.0, 1, 0.0);
}
