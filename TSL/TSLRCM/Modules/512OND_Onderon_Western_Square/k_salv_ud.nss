#include "k_inc_generic"
#include "k_inc_utility"

// Prototypes
void sub1();

void sub1() {
	ActionWait(IntToFloat((Random(4) + 4)));
	ActionPlayAnimation(33, 1.0, 1.0);
	ActionDoCommand(sub1());
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
		if (!GetLocalBoolean(OBJECT_SELF, 40)) {
			ActionDoCommand(sub1());
			SetLocalBoolean(OBJECT_SELF, 40, 1);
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
												SetLocalBoolean(OBJECT_SELF, 40, 0);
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
