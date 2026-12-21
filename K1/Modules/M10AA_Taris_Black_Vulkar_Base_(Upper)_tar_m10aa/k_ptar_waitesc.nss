#include "k_inc_tar"

void main() {
	TAR_MarkForCleanup(OBJECT_SELF);
	UT_PlotMoveObject(GetObjectByTag("p_exit", 0), 1);
}
