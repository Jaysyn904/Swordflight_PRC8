#include "s_library001"
void main()
{
	object oPC = GetPCSpeaker();
	
	DelayCommand(0.1f, SetClassToken(oPC));
	
	return;
	
}
	