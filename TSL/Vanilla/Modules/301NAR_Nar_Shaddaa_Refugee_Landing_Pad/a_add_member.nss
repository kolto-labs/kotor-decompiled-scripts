#include "k_inc_glob_party"

void main() {
	int nParam1 = GetScriptParameter(1);
	string string1 = GetNPCTag(nParam1);
	AurPostString(("Adding in to party: " + string1), 5, 16, 10.0);
	AddPartyMember(nParam1, GetObjectByTag(string1, 0));
}
