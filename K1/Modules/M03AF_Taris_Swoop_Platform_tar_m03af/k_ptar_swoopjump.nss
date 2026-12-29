#include "k_inc_debug"

void main() {
	Db_PostString("Spawn", 5, 5, 5.0);
	object oRedros;
	if (GetGlobalBoolean("Tar_GadonDead") == TRUE) {
		oRedros = GetObjectByTag("Anglu", 0);
	}
	else {
		oRedros = GetObjectByTag("Redros", 0);
	}
	AssignCommand(oRedros, ActionJumpToObject(GetObjectByTag("victory1", 0), 0));
}
