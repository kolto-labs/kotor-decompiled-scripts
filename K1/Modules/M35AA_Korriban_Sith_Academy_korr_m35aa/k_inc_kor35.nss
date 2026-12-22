// Reconstructed Sith Academy include. The original include name is unknown.
#include "k_inc_utility"
#include "k_inc_generic"

string sSithSword = "k35_itm_sithrwrd";

int GetJoinSith() {
	return GetGlobalNumber("KOR_SITHJOIN");
}

int GetKelDoubt() {
	return GetGlobalNumber("KOR_KEL_DOUBT");
}

int GetKnowExcav() {
	return GetGlobalNumber("KOR_KNOW_EXCAV");
}

int GetSharState() {
	return GetGlobalNumber("KOR33_SHAARDAN");
}

int GetSithHostile() {
	return GetGlobalNumber("KOR_SITH_HOSTILE");
}

int GetSithTalk() {
	return GetGlobalNumber("KOR_SITH_TALK");
}

int GetTestState() {
	return GetGlobalNumber("KOR_SITHTEST");
}

int GetYuthuraState1() {
	return GetGlobalNumber("KOR_YUTHURA1");
}

int GetYuthuraState2() {
	return GetGlobalNumber("KOR_YUTHURA2");
}

void SetJoinSith(int nValue) {
	SetGlobalNumber("KOR_SITHJOIN", nValue);
}

void SetKelDoubt(int nValue) {
	SetGlobalNumber("KOR_KEL_DOUBT", nValue);
}

void SetSithHostile(int nValue) {
	SetGlobalNumber("KOR_SITH_HOSTILE", nValue);
}

void SetSithTalk(int nValue) {
	SetGlobalNumber("KOR_SITH_TALK", nValue);
}

void SetTestState(int nValue) {
	SetGlobalNumber("KOR_SITHTEST", nValue);
}

void SetYuthuraState1(int nValue) {
	SetGlobalNumber("KOR_YUTHURA1", nValue);
}

void SetYuthuraState2(int nValue) {
	SetGlobalNumber("KOR_YUTHURA2", nValue);
}

void SetEncounterState(int nState) {
	UT_SetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01, nState);
}

int GetEncounterState() {
	return UT_GetPlotBooleanFlag(OBJECT_SELF, SW_PLOT_BOOLEAN_01);
}

void Patrol() {
	SetGlobalBoolean("KOR_UTHAR_TALK", FALSE);

	object oGuard2 = GetObjectByTag("kor35_sithguard2", 0);
	object oGuard3 = GetObjectByTag("kor35_sithguard3", 0);
	object oGuard4 = GetObjectByTag("kor35_sithguard4", 0);
	object oStudentF = GetObjectByTag("k35_stdnt_wndrf", 0);
	object oStudentM = GetObjectByTag("k35_stdnt_wndrm", 0);

	AssignCommand(oGuard2, GN_WalkWayPoints());
	AssignCommand(oGuard3, GN_WalkWayPoints());
	AssignCommand(oGuard4, GN_WalkWayPoints());
	AssignCommand(oStudentF, GN_WalkWayPoints());
	AssignCommand(oStudentM, GN_WalkWayPoints());
}
