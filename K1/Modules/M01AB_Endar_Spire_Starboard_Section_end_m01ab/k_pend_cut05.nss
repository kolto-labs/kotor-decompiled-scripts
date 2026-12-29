#include "k_inc_end"

void main() {
	AssignCommand(GetTrask(), ClearAllActions());
	AssignCommand(GetTrask(), ActionMoveToObject(GetObjectByTag("end_wp_pchurt02", 0), 0, 1.0));
}
