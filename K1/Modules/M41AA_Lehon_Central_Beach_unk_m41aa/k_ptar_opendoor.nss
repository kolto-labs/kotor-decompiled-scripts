#include "k_inc_utility"
#include "k_inc_generic"

void main() {
	object oEntering = GetEnteringObject();
	object oUnk41_templedoor = GetObjectByTag("unk41_templedoor", 0);
	if (GetIsOpen(oUnk41_templedoor)) {
		AssignCommand(oUnk41_templedoor, ActionCloseDoor(oUnk41_templedoor));
		DelayCommand(1.0, AssignCommand(oUnk41_templedoor, ActionLockObject(oUnk41_templedoor)));
	}
	else {
		if (IsAvailableCreature(5)) {
			if ((((((IsNPCPartyMember(5) && IsNPCPartyMember(4)) && (!IsNPCPartyMember(1))) && (!IsNPCPartyMember(2))) && (!IsNPCPartyMember(6))) && (!IsNPCPartyMember(8)))) {
				AssignCommand(oUnk41_templedoor, ActionUnlockObject(oUnk41_templedoor));
				return;
			}
		}
		else {
			if (((((IsNPCPartyMember(4) && (!IsNPCPartyMember(1))) && (!IsNPCPartyMember(2))) && (!IsNPCPartyMember(6))) && (!IsNPCPartyMember(8)))) {
				AssignCommand(oUnk41_templedoor, ActionUnlockObject(oUnk41_templedoor));
				return;
			}
		}
	}
}
