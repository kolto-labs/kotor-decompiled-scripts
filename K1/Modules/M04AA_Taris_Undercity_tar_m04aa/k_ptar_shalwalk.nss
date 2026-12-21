#include "k_inc_utility"
#include "k_inc_generic"
#include "k_inc_debug"

void main() {

	Db_PostString("WALKING", 5, 5, 5.0);

	DelayCommand(0.1, GN_WalkWayPoints());
}
