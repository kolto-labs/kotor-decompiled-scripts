#include "k_inc_tar"

void main() {
	object object1 = OBJECT_SELF;
	TAR_MarkForCleanup(OBJECT_SELF);
	UT_PlotMoveObject(GetObjectByTag("ptar_wpnpcext", 0), 1);
}
