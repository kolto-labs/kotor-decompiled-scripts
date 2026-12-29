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

 int sub1();

 int sub1() {
 	int int1;
 	if (UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_10) == FALSE) {
 		int1 = 1;
 		UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_10, 1);
 	}
 	return int1;
 }

 void main() {
 	object oEntering = GetEnteringObject();
 	if (IsObjectPartyMember(oEntering) && sub1()) {
 		AssignCommand(GetObjectByTag("man26_sithbuy", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 1, "", "", "", "", "", "", 0));
 	}
 }
