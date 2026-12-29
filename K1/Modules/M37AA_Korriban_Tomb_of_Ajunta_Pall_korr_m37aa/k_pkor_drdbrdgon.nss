void main() {
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	object oEntering = GetEnteringObject();
	if (((oEntering == oNPC) || (oEntering == oMember)) || (oEntering == oMember2)) {
		object oK37_plc_obelisk = GetObjectByTag("k37_plc_obelisk", 0);
		SetPlotFlag(oK37_plc_obelisk, 0);
	}
}
