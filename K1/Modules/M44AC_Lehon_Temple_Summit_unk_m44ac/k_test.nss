#include "k_inc_debug"

void main() {
	int nGlobal = GetGlobalNumber("UNK_AREA");
	string string1 = IntToString(nGlobal);
	Db_PostString(("Area " + string1), 5, 5, 1.0);
}
