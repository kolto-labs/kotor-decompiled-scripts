#include "k_inc_generic"

void main() {
	object oWP_DROID_1_1 = GetObjectByTag("WP_DROID_1_1", 0);
	object oWP_DROID_1_2 = GetObjectByTag("WP_DROID_1_2", 0);
	object oWP_DROID_2_1 = GetObjectByTag("WP_DROID_2_1", 0);
	object oWP_DROID_2_2 = GetObjectByTag("WP_DROID_2_2", 0);
	object o106DROID1 = GetObjectByTag("106DROID1", 0);
	object o106DROID2 = GetObjectByTag("106DROID2", 0);
	location lLocation = GetLocation(oWP_DROID_1_1);
	location location3 = GetLocation(oWP_DROID_1_2);
	location location5 = GetLocation(oWP_DROID_2_1);
	location location7 = GetLocation(oWP_DROID_2_2);
	ClearAllActions();
	ActionPauseConversation();
	AssignCommand(o106DROID1, ActionMoveToObject(oWP_DROID_1_2, 1, 1.0));
	AssignCommand(o106DROID2, ActionMoveToObject(oWP_DROID_2_2, 1, 1.0));
	DelayCommand(3.0, ActionResumeConversation());
}
