#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object object1 = OBJECT_SELF;
	Db_PostString("CANDEROUS LEAVE", 5, 5, 5.0);
	DelayCommand(6.0, DestroyObject(object1, 0.0, 0, 0.0));
	UT_PlotMoveObject(GetObjectByTag("tar03_wpnpcext", 0), 0);
}
