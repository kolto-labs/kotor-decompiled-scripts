#include "k_inc_debug"

void main() {
	int int1 = GetStandardFaction(GetObjectByTag("jolee", 0));
	Db_PostString(("Jolee " + IntToString(int1)), 2, 5, 3.0);
	int1 = GetStandardFaction(GetObjectByTag("juhani", 0));
	Db_PostString(("Juhani " + IntToString(int1)), 2, 6, 3.0);
}
