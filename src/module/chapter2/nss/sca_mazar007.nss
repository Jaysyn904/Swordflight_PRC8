#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 object oDoor=GetNearestObjectByTag("dr_korad003");
 object oGar=GetObjectByTag("garad001");

 LevelHenchmanUpTo(oGar,20,CLASS_TYPE_WEAPON_MASTER,28,PACKAGE_NPC_FT_WEAPONMASTER,PACKAGE_NPC_FT_WEAPONMASTER_VALEN_2);
 ActionMoveToObject(oDoor);
 ActionInteractObject(oDoor);
 ActionWait(1.0);
 ActionSpeakString("The door is unlocked now.");
 SetLocked(oDoor,FALSE);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
