#include "k_inc_utility"

// Globals

	float floatGLOB_1 = 51.870598;
	float floatGLOB_2 = 161.5981;
	float floatGLOB_3 = 15.0;
	float floatGLOB_4 = 51.9771;
	float floatGLOB_5 = 164.281;
	float floatGLOB_6 = 15.0;
	float floatGLOB_7 = 52.215;
	float floatGLOB_8 = 167.57932;
	float floatGLOB_9 = 15.0;
	float floatGLOB_10 = 0.0;
	int intGLOB_28 = 201;
	int intGLOB_29 = 200;

// Prototypes
int sub2();
int sub1();

int sub2() {
	return GetGlobalNumber("KOR_PILLARL");
}

int sub1() {
	return GetGlobalNumber("KOR_PILLARR");
}

int StartingConditional() {
	int int1 = sub1();
	int int3 = sub2();
	if (int1 > 999) {
		int1 = 1000;
	}
	else {
		if (int1 > 99) {
			int1 = 100;
		}
		else {
			if (int1 > 9) {
				int1 = 10;
			}
			else {
				int1 = 1;
			}
		}
	}
	if (int1 < int3) {
		return 1;
	}
	return 0;
}
