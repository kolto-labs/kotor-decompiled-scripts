#include "k_inc_dan"

void SetPartySelectability(int bSelectable);

void SetPartySelectability(int bSelectable) {
	int nNPC = 0;
	while ((nNPC <= 8)) {
		if ((GetNPCSelectability(nNPC) != bSelectable)) {
			SetNPCSelectability(nNPC, bSelectable);
		}
		(nNPC++);
	}
}

void main() {
	object object1 = OBJECT_SELF;
	if ((IsAvailableCreature(2) == 0)) {
		AddAvailableNPCByTemplate(2, "p_carth");
	}
	SetGlobalBoolean("DAN_CARTH_AT_JEDI", 0);
	SetGlobalBoolean("DAN_CARTH_BACKUP", 1);
	SetPartySelectability(1);
	SetNPCSelectability(0, 0);
	AssignCommand(GetFirstPC(), ShowPartySelectionGUI("", 0xFFFFFFFF, 0xFFFFFFFF));
	DestroyObject(object1, 0.0, 1, 0.0);
}
