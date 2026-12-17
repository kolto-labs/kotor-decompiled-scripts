#include "k_inc_generic"
#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	int nUser = GetUserDefinedEventNumber();
	switch (nUser) {
		case 1001:
			break;
		case 1002:
			break;
		case 1003:
			break;
		case 1004:
			break;
		case 1005:
			break;
		case 1006:
			break;
		case 1007:
			Db_PostString("ACK!", 5, 5, 3.0);
			SignalEvent(GetObjectByTag("bulliedmer021", 0), EventUserDefined(2000));
			break;
		case 1008:
			break;
		case 1009:
			break;
		case 1010:
			break;
	}
}
