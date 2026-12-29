#include "k_inc_generic"

// Prototypes
void sub3(string stringParam1);
void sub1();

void sub3(string stringParam1) {
	if (!ShipBuild()) {
		PrintString(stringParam1);
	}
}

void sub1() {
	GN_ActivateForceField();
}

void main() {
	object oWP_DROID_1_1 = GetObjectByTag("WP_DROID_1_1", 0);
	object oWP_DROID_1_2 = GetObjectByTag("WP_DROID_1_2", 0);
	object oWP_DROID_2_1 = GetObjectByTag("WP_DROID_2_1", 0);
	object oWP_DROID_2_2 = GetObjectByTag("WP_DROID_2_2", 0);
	object o106DROID1 = GetObjectByTag("106DROID1", 0);
	object o106DROID2 = GetObjectByTag("106DROID2", 0);
	location lLoc = GetLocation(oWP_DROID_1_1);
	location lLoc2 = GetLocation(oWP_DROID_1_2);
	location lLoc3 = GetLocation(oWP_DROID_2_1);
	location lLoc4 = GetLocation(oWP_DROID_2_2);
	ActionPauseConversation();
	AssignCommand(o106DROID1, ActionMoveToLocation(lLoc2, 0));
	AssignCommand(o106DROID2, ActionMoveToLocation(lLoc4, 0));
	DelayCommand(3.0, ActionResumeConversation());
	AssignCommand(o106DROID1, ActionDoCommand(sub1()));
	AssignCommand(o106DROID2, ActionDoCommand(sub1()));
}
