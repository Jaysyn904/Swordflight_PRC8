//triggers combat on end of conversation
//removes plog flag if called for

#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 location lSpwnA=GetLocation(GetObjectByTag("wp_illusion003"));
 location lSpwnB=GetLocation(GetObjectByTag("wp_illusion004"));
 location lSpwnC=GetLocation(GetObjectByTag("wp_illusion005"));
 location lSpwnD=GetLocation(GetObjectByTag("wp_illusion006"));

 SetPlotFlag(OBJECT_SELF,FALSE);
 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"wraith002",lSpwnA,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"wraith002",lSpwnB,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"wraith002",lSpwnC,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"wraith002",lSpwnD,TRUE);
 DelayCommand(1.0,SpeakString("NW_I_WAS_ATTACKED", TALKVOLUME_SILENT_TALK));
 //NOT a good idea to use the Shout below. Potential for serious faction bugs.
 //SpeakString("NW_ATTACK_MY_TARGET",TALKVOLUME_SILENT_TALK);
}
