#include "k_inc_hawk"

// Prototypes
void sub1();

void sub1() {
	int nRandom = Random(2);
	if (nRandom == 0) {
		ActionPlayAnimation(16, 1.0, 3.0);
	}
	else {
		ActionPlayAnimation(17, 1.0, 3.0);
	}
	ActionDoCommand(sub1());
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
		if (GetLocalBoolean(OBJECT_SELF, 55) == FALSE) {
			SetLocalBoolean(OBJECT_SELF, 55, 1);
			sub1();
		}
	}
	else {
		if (int1 == 1002) {
		}
		else {
			if (int1 == 1003) {
			}
			else {
				if (int1 == 1004) {
				}
				else {
					if (int1 == 1005) {
					}
					else {
						if (int1 == 1006) {
						}
						else {
							if (int1 == 1007) {
							}
							else {
								if (int1 == 1008) {
								}
								else {
									if (int1 == 1009) {
									}
									else {
										if (int1 == 1010) {
										}
										else {
											if (int1 == 1011) {
											}
											else {
												if (int1 == HOSTILE_RETREAT) {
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
