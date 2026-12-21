#include "k_inc_utility"

// Prototypes
int sub7();
int sub6();
int sub5();
int sub4();
int sub3();
int sub2();
int sub1();

int sub7() {
	int nAlign = GetGoodEvilValue(GetPCSpeaker());
	if (((nAlign >= 0) && (nAlign < 20))) {
		return 1;
	}
	else {
		return 0;
	}
}

int sub6() {
	int nAlign = GetGoodEvilValue(GetPCSpeaker());
	if (((nAlign >= 20) && (nAlign < 40))) {
		return 1;
	}
	else {
		return 0;
	}
}

int sub5() {
	if ((sub6() || sub7())) {
		return 1;
	}
	else {
		return 0;
	}
}

int sub4() {
	if (((!sub5()) && (!sub1()))) {
		return 1;
	}
	else {
		return 0;
	}
}

int sub3() {
	int nAlign = GetGoodEvilValue(GetPCSpeaker());
	if ((nAlign >= 81)) {
		return 1;
	}
	else {
		return 0;
	}
}

int sub2() {
	int nAlign = GetGoodEvilValue(GetPCSpeaker());
	if (((nAlign >= 61) && (nAlign < 81))) {
		return 1;
	}
	else {
		return 0;
	}
}

int sub1() {
	if ((sub2() || sub3())) {
		return 1;
	}
	else {
		return 0;
	}
}

int StartingConditional() {
	int int1;
	if ((sub1() || sub4())) {
		int1 = 1;
	}
	else {
		int1 = 0;
	}
	return int1;
}
