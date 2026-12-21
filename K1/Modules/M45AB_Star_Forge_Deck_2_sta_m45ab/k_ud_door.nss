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
											}
											else {
												if ((nUser == 4444)) {
													int int3 = 0;
													int int4;
													object object1;
													int4 = 1;
													while ((int4 < 17)) {
														object1 = GetObjectByTag(("sta_turret" + IntToString(int4)), 0);
														if ((GetIsObjectValid(object1) && (!GetIsDead(object1)))) {
															int3 = (int3 + 1);
														}
														(int4++);
													}
													if ((int3 == 0)) {
														SetLocked(OBJECT_SELF, 0);
														ActionOpenDoor(OBJECT_SELF);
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
}
