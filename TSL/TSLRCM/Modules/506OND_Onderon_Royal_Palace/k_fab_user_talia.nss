#include "k_inc_hawk"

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
								DelayCommand(2.0, AssignCommand(GetObjectByTag("vaklu", 0), ActionStartConversation(GetFirstPC(), "", 0, 0, 0, "", "", "", "", "", "", 0, 0xFFFFFFFF, 0xFFFFFFFF, 0)));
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
