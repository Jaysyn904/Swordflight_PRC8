#include "nw_i0_generic"
void main()
{
 location lSpwnA=GetLocation(GetObjectByTag("wp_harpypt001"));
 location lSpwnB=GetLocation(GetObjectByTag("wp_harpypt002"));
 location lSpwnC=GetLocation(GetObjectByTag("wp_harpypt003"));
 location lSpwnD=GetLocation(GetObjectByTag("wp_harpypt004"));
 object oHran=GetObjectByTag("hrangarak001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nDone==FALSE)
  {
   CreateObject(OBJECT_TYPE_CREATURE,"harpy001",lSpwnA);
   CreateObject(OBJECT_TYPE_CREATURE,"harpy001",lSpwnB);
   CreateObject(OBJECT_TYPE_CREATURE,"harpy001",lSpwnC);
   CreateObject(OBJECT_TYPE_CREATURE,"harpy001",lSpwnD);
   AssignCommand(oHran,SpeakString("Tricky Harpy Monsters! Fight! Kill!"));
   AssignCommand(oHran,DetermineCombatRound());
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
