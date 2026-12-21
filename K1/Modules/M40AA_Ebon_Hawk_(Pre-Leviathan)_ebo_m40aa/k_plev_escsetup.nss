#include "k_inc_utility"
#include "k_inc_debug"

void main() {
	int nGlobal = GetGlobalNumber("Lev_Escape");
	if ((1 == nGlobal)) {
		Db_PostString("MISSION PLOT", 5, 5, 1.0);
		AssignCommand(GetObjectByTag("mission", 0), ActionJumpToObject(GetObjectByTag("lev40_spmission", 0), 0));
	}
	else {
		AssignCommand(GetObjectByTag("mission", 0), ActionJumpToObject(GetObjectByTag("lev40_spmissioncell", 0), 0));
		DestroyObject(GetObjectByTag("LevGuard401", 0), 0.0, 0, 0.0);
	}
	if ((2 == nGlobal)) {
		AssignCommand(GetObjectByTag("t3m4", 0), ActionJumpToObject(GetObjectByTag("lev40_spt3m4", 0), 0));
	}
	else {
		AssignCommand(GetObjectByTag("t3m4", 0), ActionJumpToObject(GetObjectByTag("lev40_spt3m4cell", 0), 0));
	}
	if ((3 == nGlobal)) {
		AssignCommand(GetObjectByTag("jolee", 0), ActionJumpToObject(GetObjectByTag("lev40_spjolee", 0), 0));
	}
	else {
		AssignCommand(GetObjectByTag("jolee", 0), ActionJumpToObject(GetObjectByTag("lev40_spjoleecell", 0), 0));
		DestroyObject(GetObjectByTag("LevGuard403", 0), 0.0, 0, 0.0);
	}
	if ((4 == nGlobal)) {
		AssignCommand(GetObjectByTag("cand", 0), ActionJumpToObject(GetObjectByTag("lev40_spcand", 0), 0));
	}
	else {
		AssignCommand(GetObjectByTag("cand", 0), ActionJumpToObject(GetObjectByTag("lev40_spcandcell", 0), 0));
	}
	if ((5 == nGlobal)) {
		AssignCommand(GetObjectByTag("juhani", 0), ActionJumpToObject(GetObjectByTag("lev40_spjuhani", 0), 0));
	}
	else {
		AssignCommand(GetObjectByTag("juhani", 0), ActionJumpToObject(GetObjectByTag("lev40_spjuhanicell", 0), 0));
	}
	if ((6 == nGlobal)) {
		AssignCommand(GetObjectByTag("hk47", 0), ActionJumpToObject(GetObjectByTag("lev40_sphk47", 0), 0));
	}
	else {
		AssignCommand(GetObjectByTag("hk47", 0), ActionJumpToObject(GetObjectByTag("lev40_sphk47cell", 0), 0));
	}
	AssignCommand(GetObjectByTag("zaalbar", 0), ActionJumpToObject(GetObjectByTag("lev40_spzaalbarcell", 0), 0));
	DestroyObject(GetObjectByTag("carth", 0), 0.0, 0, 0.0);
	DestroyObject(GetObjectByTag("bastilla", 0), 0.0, 0, 0.0);
}
