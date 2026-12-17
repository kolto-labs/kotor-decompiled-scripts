#include "k_inc_utility"

void main() {
	AssignCommand(GetFirstPC(), ClearAllActions());
	DelayCommand(0.1, AssignCommand(GetFirstPC(), ActionMoveToObject(GetObjectByTag("WP_PC_WALK_4", 0), 0, 1.0)));
}
