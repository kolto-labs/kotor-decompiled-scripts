#include "k_inc_fab"

void main() {
	int nParam1 = GetScriptParameter(1);
	switch (nParam1) {
		case 0:
			FAB_Spawn("n_mandalorian001", 0);
			FAB_Spawn("n_mandalorian_fr", 1);
			FAB_Spawn("n_mandalorian_fr", 2);
			FAB_Spawn("n_mandalorian_fr", 3);
			FAB_Spawn("n_mandalorian_fr", 4);
			break;
		case 1:
			SetLocalBoolean(GetObjectByTag("mandalorian_sentry", 0), 10, 1);
			break;
		case 2:
			FAB_Spawn("mand_sentry2", 0);
			FAB_Spawn("n_mandalorian_fr", 10);
			FAB_Spawn("n_mandalorian_fr", 11);
			FAB_Spawn("n_mandalorian_fr", 12);
			AssignCommand(GetFirstPC(), ActionJumpToObject(GetObjectByTag("wp_sentry_pc", 0), 1));
			break;
	}
}
