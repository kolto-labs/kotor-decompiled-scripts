#include "k_inc_debug"

void main() {
	SetGlobalNumber("Tar_Matrik", 40);
	Db_PostString(("DEBUG:  TAR_MATRIK = " + IntToString(GetGlobalNumber("Tar_Matrik"))), 5, 5, 5.0);
}
