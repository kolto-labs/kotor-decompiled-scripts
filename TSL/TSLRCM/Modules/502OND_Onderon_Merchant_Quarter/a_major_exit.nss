#include "k_inc_utility"

void main() {
	object oMajor = GetObjectByTag("major", 0);
	AssignCommand(oMajor, ActionForceMoveToObject(GetObjectByTag("sw_exit1", 0), 0, 1.0, 30.0));
	DelayCommand(8.0, DestroyObject(oMajor, 0.0, 0, 0.0, 0));
}
