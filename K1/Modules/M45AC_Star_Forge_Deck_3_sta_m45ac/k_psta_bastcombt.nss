// Prototypes
int sub1();

int sub1() {
	int int1 = d2(1);
	int int3 = 0;
	if (int1 == 1) {
		int3 = 9;
	}
	else {
		int3 = 29;
	}
	return int3;
}

void main() {
	object oPC = GetFirstPC();
	object oNPC = GetPartyMemberByIndex(0);
	object oMember = GetPartyMemberByIndex(1);
	object oMember2 = GetPartyMemberByIndex(2);
	if (oPC == oNPC) {
		if (GetIsDebilitated(oMember)) {
			if (GetIsDebilitated(oMember2)) {
				ActionAttack(oNPC, 0);
			}
			else {
				ActionCastSpellAtObject(sub1(), oMember2, 0, 0, 0, 0, 0);
			}
		}
		else {
			ActionCastSpellAtObject(sub1(), oMember, 0, 0, 0, 0, 0);
		}
	}
	else {
		if (oPC == oMember) {
			if (GetIsDebilitated(oNPC)) {
				if (GetIsDebilitated(oMember2)) {
					ActionAttack(oMember, 0);
				}
				else {
					ActionCastSpellAtObject(sub1(), oMember2, 0, 0, 0, 0, 0);
				}
			}
			else {
				ActionCastSpellAtObject(sub1(), oNPC, 0, 0, 0, 0, 0);
			}
		}
		else {
			if (oPC == oMember2) {
				if (GetIsDebilitated(oNPC)) {
					if (GetIsDebilitated(oMember)) {
						ActionAttack(oMember2, 0);
					}
					else {
						ActionCastSpellAtObject(sub1(), oMember, 0, 0, 0, 0, 0);
					}
				}
				else {
					ActionCastSpellAtObject(sub1(), oNPC, 0, 0, 0, 0, 0);
				}
			}
		}
	}
}
