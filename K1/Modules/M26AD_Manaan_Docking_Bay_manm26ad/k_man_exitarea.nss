#include "k_inc_utility"

void main() {
	AssignCommand(GetObjectByTag("man26ad_to26ac", 0), DelayCommand(4.0, ActionOpenDoor(OBJECT_SELF)));
	DelayCommand(0.5, UT_ExitArea(0));
}
