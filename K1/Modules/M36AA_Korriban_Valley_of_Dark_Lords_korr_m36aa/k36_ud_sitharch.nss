void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
	}
	else {
		if ((nUser == 1002)) {
			object oPC = GetFirstPC();
			object object3 = GetItemPossessedBy(oPC, "k35_itm_sithpass");
			if (((oPC == GetLastPerceived()) && (!GetIsObjectValid(object3)))) {
				ChangeToStandardFaction(OBJECT_SELF, 1);
			}
		}
		else {
			if ((nUser == 1003)) {
			}
			else {
				if ((nUser == 1004)) {
				}
				else {
					if ((nUser == 1005)) {
					}
					else {
						if ((nUser == 1006)) {
						}
						else {
							if ((nUser == 1007)) {
							}
							else {
								if ((nUser == 1008)) {
								}
							}
						}
					}
				}
			}
		}
	}
}
