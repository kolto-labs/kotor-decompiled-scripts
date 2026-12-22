#include "k_inc_generic"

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
								SetGlobalBoolean("Tar_GadonDead", 1);
								if (!GetGlobalBoolean("Tar_SwoopRace")) {
									SignalEvent(GetObjectByTag("ptar_contbox1", 0), EventUserDefined(1000));
								}
								else {
									SetLocked(GetObjectByTag("ptar_secdoor", 0), 0);
								}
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
