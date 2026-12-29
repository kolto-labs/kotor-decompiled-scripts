#include "k_inc_debug"

void main() {
	if (GetGlobalBoolean("YAV_SUVAMA") == TRUE) {
		Db_PostString("area enter: TRUE", 5, 5, 5.0);
	}
	else {
		Db_PostString("area enter: FALSE", 5, 5, 5.0);
	}
	Db_PostString(("suvam number: " + IntToString(GetGlobalNumber("YAV_SUVAM"))), 5, 6, 5.0);
	Db_PostString(("star maps: " + IntToString(GetGlobalNumber("K_STAR_MAP"))), 5, 7, 5.0);
}
