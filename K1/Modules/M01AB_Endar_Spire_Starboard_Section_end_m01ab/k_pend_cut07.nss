#include "k_inc_end"

int StartingConditional() {
	AssignCommand(GetTrask(), ClearAllActions());
	AssignCommand(GetTrask(), ActionMoveToObject(GetObjectByTag("end_wp_pchurt02", 0), 0, 1.0));
	return 1;
}
