#include "k_inc_dan"

void main() {
	SetGlobalBoolean("DAN_DORAK_DONE", 0);
	SetGlobalNumber("DAN_PATH_STATE", JEDI_PATH_CONSULAR);
	CreateItemOnObject("dan13_grncryst", GetFirstPC(), 1);
}
