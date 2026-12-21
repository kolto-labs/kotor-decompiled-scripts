#include "k_inc_tar"

void main() {
	object object1 = OBJECT_SELF;
	TAR_MarkForCleanup(object1);
	UT_PlotMoveObject(GetObjectByTag("tar03_wpnpcext", 0), 0);
}
