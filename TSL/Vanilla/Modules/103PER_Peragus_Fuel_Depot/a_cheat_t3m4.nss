void SwitchToT3M4();

void SwitchToT3M4() {
	if ((!IsAvailableCreature(NPC_T3_M4))) {
		AddAvailableNPCByTemplate(NPC_T3_M4, "p_t3m4");
	}
	SwitchPlayerCharacter(NPC_T3_M4);
}

void main() {
	DelayCommand(1.0, SwitchToT3M4());
}
