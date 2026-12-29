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
int sub1();

int sub1() {
	return GetGlobalNumber("KOR_PILLARM");
}

int StartingConditional() {
	int int1;
	int int2 = sub1();
	if ((((int2 == 1) || (int2 == 8)) || (int2 == 14)) || (int2 == 21)) {
		int1 = 1;
	}
	else {
		int1 = 0;
	}
	return int1;
}
