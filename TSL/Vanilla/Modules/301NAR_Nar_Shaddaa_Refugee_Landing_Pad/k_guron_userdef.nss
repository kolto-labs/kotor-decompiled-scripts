#include "k_inc_generic"
#include "k_inc_utility"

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
											if ((nUser == 1011)) {
												object oPartpile = GetObjectByTag("partpile", 0);
												if (GetIsObjectValid(oPartpile)) {
													location lLocation = GetLocation(oPartpile);
													vector struct2 = GetPositionFromLocation(lLocation);
													object oGuron = GetObjectByTag("guron", 0);
													if (GetIsObjectValid(oGuron)) {
														AssignCommand(oGuron, SetFacingPoint(struct2));
														AssignCommand(oGuron, ActionPlayAnimation(29, 1.0, (-1.0)));
													}
												}
											}
											else {
												if ((nUser == HOSTILE_RETREAT)) {
													UT_ReturnToBase("wp_homebase");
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
}
