#include "k_inc_utility"

void main() {
	if ((GetGlobalBoolean("DAN_NSENT") == 1)) {
		UT_MakeInsane("dan16_sent2");
	}
	else {
		UT_MakeHostile1("dan16_sent2");
	}
	if ((GetGlobalBoolean("DAN_SSENT") == 1)) {
		UT_MakeInsane("dan16_sent1");
	}
	else {
		UT_MakeHostile1("dan16_sent1");
	}
	if ((GetGlobalBoolean("DAN_CSENT") == 1)) {
		UT_MakeInsane("dan16_room2");
	}
	else {
		UT_MakeHostile1("dan16_room2");
	}
	if ((GetGlobalBoolean("DAN_RSENT") == 1)) {
		UT_MakeInsane("dan16_room3");
	}
	else {
		UT_MakeHostile1("dan16_room3");
	}
	if ((GetGlobalBoolean("DAN_TSENT") == 1)) {
		UT_MakeInsane("dan16_room1");
	}
	else {
		UT_MakeHostile1("dan16_room1");
	}
}
