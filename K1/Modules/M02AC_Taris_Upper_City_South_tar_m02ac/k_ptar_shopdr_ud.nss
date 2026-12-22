#include "k_inc_generic"

void main() {
	int int1 = GetUserDefinedEventNumber();
	if (int1 == 1001) {
		int nRandom = Random(3);
		switch (nRandom) {
			case 0:
				ActionPlayAnimation(12, 1.0, 3.0);
				break;
			case 1:
				ActionPlayAnimation(6, 1.0, 3.0);
				break;
			default:
				ActionPlayAnimation(7, 1.0, 3.0);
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
