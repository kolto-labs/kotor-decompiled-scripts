#include "k_inc_generic"
#include "k_inc_debug"

void main() {
	GN_WalkWayPoints();
	Db_PostString("Walkwaypoints working", 10, 10, 5.0);
}
