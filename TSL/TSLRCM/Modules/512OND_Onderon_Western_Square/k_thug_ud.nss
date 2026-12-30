#include "k_inc_generic"
#include "k_inc_utility"

// Prototypes
void sub1();

void sub1() {
	DelayCommand(4.0, DestroyObject(OBJECT_SELF, 0.0, 0, 0.0, 0));
}

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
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
												ActionWait(4.0);
												ActionMoveToObject(GetObjectByTag("wp_dhagons_thug", 0), 0, 1.0);
												ActionDoCommand(sub1());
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
