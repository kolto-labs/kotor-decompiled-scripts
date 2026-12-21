#include "k_inc_generic"

void main() {
	int nUser = GetUserDefinedEventNumber();
	if ((nUser == 1001)) {
	}
	else {
		if ((nUser == 1002)) {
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
								else {
									if ((nUser == 1009)) {
									}
									else {
										if ((nUser == 1010)) {
										}
										else {
											if ((nUser == 145)) {
												object oSta_way_jedi = GetObjectByTag("sta_way_jedi", 0);
												object oSta_way_east = GetObjectByTag("sta_way_east", 0);
												ActionMoveToObject(oSta_way_jedi, 1, 1.0);
												ActionMoveToObject(oSta_way_east, 1, 1.0);
												ActionDoCommand(ChangeToStandardFaction(OBJECT_SELF, 2));
											}
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
}
