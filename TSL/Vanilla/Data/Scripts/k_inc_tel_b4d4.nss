// Reconstructed helpers shared by the Citadel Station B-4D4 scenes.

void SwitchToB4D4() {
	RemovePartyMember(0);
	RemovePartyMember(1);
	RemovePartyMember(2);
	RemovePartyMember(11);
	RemovePartyMember(3);
	RemovePartyMember(4);
	RemovePartyMember(10);
	RemovePartyMember(5);
	RemovePartyMember(6);
	RemovePartyMember(7);
	RemovePartyMember(8);
	RemovePartyMember(9);
	object oB4D4 = GetObjectByTag("203_b4d4", 0);
	AddAvailableNPCByObject(1, oB4D4);
	SwitchPlayerCharacter(1);
	DestroyObject(oB4D4, 0.0, 1, 0.0, 0);
}

void RestorePlayerCharacter() {
	SwitchPlayerCharacter(0xFFFFFFFF);
}
