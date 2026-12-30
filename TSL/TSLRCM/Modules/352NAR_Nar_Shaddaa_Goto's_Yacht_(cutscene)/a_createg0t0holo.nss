#include "k_inc_utility"

void main() {
	object oWP_G0T0HOLO_1 = GetObjectByTag("WP_G0T0HOLO_1", 0);
	PlaySound("v_imp_stun");
	CreateObject(1, "n_calonord002", GetLocation(oWP_G0T0HOLO_1), 0);
}
