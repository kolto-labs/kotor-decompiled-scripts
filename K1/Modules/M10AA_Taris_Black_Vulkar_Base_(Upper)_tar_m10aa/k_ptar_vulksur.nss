#include "k_inc_utility"

void main() {
	object object1 = OBJECT_SELF;
	DelayCommand(6.0, DestroyObject(object1, 0.0, 0, 0.0));
	UT_PlotMoveObject(GetObjectByTag("tar10_sw10aa", 0), 1);
}
