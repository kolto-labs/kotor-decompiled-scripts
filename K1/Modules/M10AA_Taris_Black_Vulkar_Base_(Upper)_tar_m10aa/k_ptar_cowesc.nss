#include "k_inc_utility"

void main() {
	object object1 = OBJECT_SELF;
	DelayCommand(12.0, DestroyObject(object1, 0.0, 0, 0.0));
	UT_PlotMoveObject(GetObjectByTag("wp_03_02", 0), 1);
}
