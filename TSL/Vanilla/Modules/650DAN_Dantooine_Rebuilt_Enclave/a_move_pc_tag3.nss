#include "k_inc_utility"

void main() {
	AssignCommand(GetFirstPC(), ClearAllActions());
	DelayCommand(0.5, AssignCommand(GetFirstPC(), ActionForceMoveToObject(GetObjectByTag("WP_PC_WALK_3", 0), 0, 1.0, 30.0)));
}
