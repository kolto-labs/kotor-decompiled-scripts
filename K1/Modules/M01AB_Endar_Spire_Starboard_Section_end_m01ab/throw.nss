#include "k_inc_end"

void sub2(string stringParam1, int intParam2, int intParam3, float floatParam4);

void sub2(string stringParam1, int intParam2, int intParam3, float floatParam4) {
}

void main() {
	string string1;
	object object1 = GetTrask();
	if (GetIsObjectValid(object1)) {
		string1 = "Valid ";
	}
	else {
		string1 = "Not Valid ";
	}
	if (IsObjectPartyMember(object1)) {
		string1 = (string1 + "Is Party ");
	}
	else {
		string1 = (string1 + "Not Party ");
	}
	sub2(string1, 5, 5, 5.0);
	AssignCommand(object1, ClearAllActions());
	AssignCommand(object1, ActionMoveToObject(GetObjectByTag("testwp", 0), 0, 1.0));
}
