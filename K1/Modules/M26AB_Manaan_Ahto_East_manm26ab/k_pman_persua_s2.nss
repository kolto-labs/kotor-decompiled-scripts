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

 void sub1(int intParam1);

 void sub1(int intParam1) {
 	if ((intParam1 == 1) || (intParam1 == 0)) {
 		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_02, intParam1);
 	}
 }

 void main() {
 	object oPC = GetFirstPC();
 	sub1(1);
 	TakeGoldFromCreature(50, oPC, 0);
 }
