#include "k_inc_glob_party"

void main() {
	if ((GetEnteringObject() == GetFirstPC())) {
		AurPostString("tr_sion_arrives: setting Sion's arrival (kreia joins), Atton's gamebuster codes (admlog)!", 5, 5, 5.0);
		AddAvailableNPCByTemplate(6, "p_kreia");
		SpawnIndividualPartyMember(6, "MN_MORGUE");
		SetGlobalNumber("101PER_Sion_Arrives", 1);
		SetGlobalNumber("101PER_Know_Adm_Code", 1);
	}
}
