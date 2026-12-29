#include "k_inc_utility"

// Globals

	float floatGLOB_1 = 51.870598;
	float floatGLOB_2 = 161.5981;
	float floatGLOB_3 = 15.0;
	float floatGLOB_4 = 51.9771;
	float floatGLOB_5 = 164.281;
	float floatGLOB_6 = 15.0;
	float floatGLOB_7 = 52.215;
	float floatGLOB_8 = 167.57932;
	float floatGLOB_9 = 15.0;
	float floatGLOB_10 = 0.0;
	int intGLOB_28 = 201;
	int intGLOB_29 = 200;

void sub3(int intParam1);
int sub1();

void sub3(int intParam1) {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, intParam1);
}

int sub1() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

void main() {
	object oNPC = GetPartyMemberByIndex(0);
	if ((sub1() == 0) && (GetEnteringObject() == oNPC)) {
		object oK39_door_trap3 = GetObjectByTag("k39_door_trap3", 0);
		AssignCommand(oK39_door_trap3, ActionCloseDoor(oK39_door_trap3));
		SetLocked(oK39_door_trap3, 1);
		object oK39_door_trap4 = GetObjectByTag("k39_door_trap4", 0);
		AssignCommand(oK39_door_trap4, ActionCloseDoor(oK39_door_trap4));
		SetLocked(oK39_door_trap4, 1);
		sub3(1);
	}
}
