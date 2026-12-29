#include "k_inc_hawk"

// Prototypes
void sub1();

void sub1() {
	int nGlobal = GetGlobalNumber("003EBO_RETURN_DEST");
	string string1;
	switch (nGlobal) {
		case 0:
			string1 = "106PER";
			break;
		case 1:
			string1 = "201TEL";
			break;
		case 2:
			string1 = "262TEL";
			break;
		case 3:
			string1 = "301NAR";
			break;
		case 4:
			string1 = "401DXN";
			break;
		case 5:
			string1 = "601DAN";
			break;
		case 6:
			string1 = "701KOR";
			break;
		case 7:
			string1 = "801DRO";
			break;
		case 8:
			string1 = "ERROR";
			break;
		case 9:
			string1 = "901MAL";
			break;
		case 10:
			string1 = "ERROR";
			break;
		default:
			string1 = "ERROR";
	}
	if ((string1 == "ERROR")) {
		AurPostString("EBO ERROR: No module sepcified!", 5, 15, 10.0);
	}
	else {
		StartNewModule(string1, "WP_from_ebonhawk", "", "", "", "", "", "");
	}
}

void main() {
	object oEntering = GetEnteringObject();
	if ((oEntering == GetFirstPC())) {
		sub1();
	}
}
