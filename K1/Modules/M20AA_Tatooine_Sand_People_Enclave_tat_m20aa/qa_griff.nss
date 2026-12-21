#include "k_inc_tat"
#include "k_inc_debug"

void main() {
	int nGlobal = GetGlobalNumber("Mis_MissionTalk");
	int int3 = GetGriffSpawnLocal();
	Db_PostString(((("Mis_MissionTalk = " + IntToString(nGlobal)) + " Griff Spawn = ") + IntToString(GetGriffSpawnLocal())), 5, 5, 1.0);
}
