// GetStringByStrRef hotfix

#include "k_inc_generic"
#include "k_inc_utility"

 	int intGLOB_145 = 1;
 	int intGLOB_146 = 2;
 	int intGLOB_147 = 0;
 	int intGLOB_148 = 1;
 	int intGLOB_149 = 2;
 	int intGLOB_150 = 3;
 	int intGLOB_151 = 4;
 	int intGLOB_152 = 2382;
 	int intGLOB_153 = 2325;
 	int intGLOB_154 = 2250;
 	int intGLOB_155 = 2248;
 	int intGLOB_156 = 3;
 	int intGLOB_157 = 4;
 	int intGLOB_158 = 25;
 	string stringGLOB_1 = GetStringByStrRef(32289);
 	string stringGLOB_2 = "man27_visstm0";
 	string stringGLOB_3 = "man26_repdip";

 // Prototypes
 int sub2();
 int sub1();

 int sub2() {
 	return GetGlobalNumber("tat_QueedleState");
 }

 int sub1() {
 	return GetGlobalNumber("man_ManaanRaceState");
 }

 int StartingConditional() {
 	if ((sub1() == 3) && (sub2() == 2)) {
 		return 1;
 	}
 	else {
 		return 0;
 	}
 }
