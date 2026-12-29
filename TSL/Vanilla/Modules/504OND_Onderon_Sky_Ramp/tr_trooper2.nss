#include "k_inc_fab"

// Prototypes
void sub1(int intParam1);

void sub1(int intParam1) {
	if (GetLocalBoolean(GetObjectByTag("tr_trooper1", 0), 40)) {
		return;
	}
	{
		object object2;
		object oFrom_502OND = GetObjectByTag("From_502OND", 0);
		object2 = FAB_Spawn("ds_mil_droid", 1);
		AssignCommand(object2, ActionMoveToObject(oFrom_502OND, 1, 1.0));
		object2 = FAB_Spawn("ds_mil_droid", 2);
		AssignCommand(object2, ActionMoveToObject(oFrom_502OND, 1, 1.0));
		object2 = FAB_Spawn("ds_mil_droid", 3);
		AssignCommand(object2, ActionMoveToObject(oFrom_502OND, 1, 1.0));
	}
}

void main() {
	object oEntering = GetEnteringObject();
	if (!GetIsPartyLeader(oEntering)) {
		return;
	}
	if (!GetLocalBoolean(GetObjectByTag("term_acc", 0), 50)) {
		return;
	}
	if (GetLocalBoolean(OBJECT_SELF, 40)) {
		return;
	}
	object oVaklu_lt;
	if (GetGlobalNumber("500OND_DarkSide_Iziz") == 1) {
		DelayCommand(4.0, sub1(0));
		DelayCommand(16.0, sub1(0));
		oVaklu_lt = GetObjectByTag("ds_ro_sold_sp2", 0);
	}
	else {
		oVaklu_lt = GetObjectByTag("vaklu_lt", 0);
	}
	AurPostString("Starting vaklu_lt conversation", 5, 5, 5.0);
	AssignCommand(oVaklu_lt, ActionStartConversation(oEntering, "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0));
	SetLocalBoolean(OBJECT_SELF, 40, 1);
}
