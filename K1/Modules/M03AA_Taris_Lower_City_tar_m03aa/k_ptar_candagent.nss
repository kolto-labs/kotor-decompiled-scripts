#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	object oCanderous032 = GetObjectByTag("canderous032", 0);
	Db_PostString("FLAG SET", 5, 5, 5.0);
	SignalEvent(oCanderous032, EventUserDefined(2000));
	DestroyObject(GetObjectByTag("blackvulka034", 0), 0.0, 1, 0.0);
	DestroyObject(GetObjectByTag("blackvulka035", 0), 0.0, 1, 0.0);
}
