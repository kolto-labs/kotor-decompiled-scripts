#include "k_inc_debug"
#include "k_inc_utility"

void main() {
	Db_PostString("CHANGED FACTION", 5, 5, 5.0);
	UT_PlotMoveObject(GetObjectByTag("tar10_pooldrddie", 0), 0);
}
