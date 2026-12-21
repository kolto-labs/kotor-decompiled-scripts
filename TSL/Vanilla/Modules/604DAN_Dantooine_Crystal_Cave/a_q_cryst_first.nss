#include "k_inc_utility"

// Prototypes
int sub12();
int sub11();
int sub10();
int sub9();
int sub8();
int sub7();
int sub6();
int sub5();
int sub4();
string sub3();
int sub2();
int sub1();

int sub12() {
	int nAlign = GetGoodEvilValue(GetPCSpeaker());
	if ((nAlign == 100)) {
		return 1;
	}
	else {
		return 0;
	}
}

int sub11() {
	int nAlign = GetGoodEvilValue(GetPCSpeaker());
	if ((nAlign == 0)) {
		return 1;
	}
	else {
		return 0;
	}
}

int sub10() {
	int nAlign = GetGoodEvilValue(GetPCSpeaker());
	if ((nAlign >= 81)) {
		return 1;
	}
	else {
		return 0;
	}
}

int sub9() {
	int nAlign = GetGoodEvilValue(GetPCSpeaker());
	if (((nAlign >= 61) && (nAlign < 81))) {
		return 1;
	}
	else {
		return 0;
	}
}

int sub8() {
	if ((sub9() || sub10())) {
		return 1;
	}
	else {
		return 0;
	}
}

int sub7() {
	if (((!sub4()) && (!sub8()))) {
		return 1;
	}
	else {
		return 0;
	}
}

int sub6() {
	int nAlign = GetGoodEvilValue(GetPCSpeaker());
	if (((nAlign >= 0) && (nAlign < 20))) {
		return 1;
	}
	else {
		return 0;
	}
}

int sub5() {
	int nAlign = GetGoodEvilValue(GetPCSpeaker());
	if (((nAlign >= 20) && (nAlign < 40))) {
		return 1;
	}
	else {
		return 0;
	}
}

int sub4() {
	if ((sub5() || sub6())) {
		return 1;
	}
	else {
		return 0;
	}
}

string sub3() {
	string string1;
	if (sub4()) {
		string1 = "1";
	}
	if (sub7()) {
		string1 = "2";
	}
	if (sub8()) {
		string1 = "3";
	}
	if (sub11()) {
		string1 = "0";
	}
	if (sub12()) {
		string1 = "4";
	}
	return string1;
}

int sub2() {
	int nGlobal = GetGlobalNumber("G_PC_LEVEL");
	return nGlobal;
}

int sub1() {
	int int1 = (1 + ((sub2() - 9) / 3));
	if ((int1 < 1)) {
		int1 = 1;
	}
	if ((int1 > 9)) {
		int1 = 9;
	}
	return int1;
}

void main() {
	if ((!GetLocalBoolean(OBJECT_SELF, 45))) {
		SetLocalBoolean(OBJECT_SELF, 45, 1);
		int nGlobal = GetGlobalNumber("000_Quest_Crystal");
		string string1 = IntToString(nGlobal);
		object oPC = GetFirstPC();
		string string3 = (((("qcrystal" + "_") + GetStringLeft(string1, 1)) + "_") + GetStringRight(string1, 1));
		object object3 = GetItemPossessedBy(oPC, string3);
		if ((GetIsObjectValid(object3) || (nGlobal == 0))) {
			int int5 = sub1();
			string string6 = IntToString(int5);
			string string8 = sub3();
			string string10 = (((("qcrystal" + "_") + string6) + "_") + string8);
			SetGlobalNumber("000_Quest_Crystal", StringToInt((string6 + string8)));
			AurPostString(IntToString(nGlobal), 10, 11, 2.5);
			AurPostString(IntToString(GetGlobalNumber("000_Quest_Crystal")), 10, 12, 2.5);
			ActionTakeItem(object3, oPC);
			CreateItemOnObject(string10, OBJECT_SELF, 1, 0);
			AurPostString(string10, 10, 10, 5.0);
		}
	}
}
