#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	Db_PostString("CHANGED FACTION", 5, 5, 5.0);
	UT_PlotMoveObject(GetObjectByTag("tar10_pooldrddie", 0), 0);
}
