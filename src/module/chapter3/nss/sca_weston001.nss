#include "s_library001"

void main()
{
 object oMaus=GetObjectByTag("maus001");
 object oKey=GetItemPossessedBy(oMaus,"mauskey001");
 object oChest=GetObjectByTag("pl_mauschest001");
 //object oStand=GetObjectByTag("pl_mausorb001");
 //effect eDark=EffectDarkness();
 object oNote=GetObjectByTag("wp_maus001");
 object oDoor=GetObjectByTag("dr_maus001");

 //ApplyEffectToObject(DURATION_TYPE_PERMANENT,eDark,oStand);
 SetPickpocketableFlag(oKey,TRUE);
 MakeIndestructible(oChest);
 SetMapPinEnabled(oNote,1);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 SetLocalInt(oDoor,"PCTALK",1);
}
