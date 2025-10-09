void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);
 object oSpawn=GetObjectByTag("wp_pirate007");
 location lSpawn=GetLocation(oSpawn);
 int nXP=GetJournalQuestExperience("j_pirateC");
 int nDone=GetLocalInt(oArea,"GULLDONE");

 if (nDone==FALSE)
  {
   SetMapPinEnabled(oSpawn,1);
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_treaschest003",lSpawn);
   GiveXPToCreature(oPC,nXP/4);
   SetLocalInt(oArea,"GULLDONE",TRUE);
  }

 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
