void main()
{
 object oPC=GetClickingObject();
 int nQuest=GetLocalInt(GetModule(),"DRAGONQUEST");
 location lBlockA=GetLocation(GetObjectByTag("wp_dragong007"));
 location lBlockB=GetLocation(GetObjectByTag("wp_dragong008"));

 if (nQuest < 3)
  {
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_bigrubble001",lBlockA);
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_bigrubble001",lBlockB);
   SetLocalInt(GetModule(),"DRAGONQUEST",3);
   AddJournalQuestEntry("j_bountyA",2,oPC);
   ExecuteScript("nw_g0_transition",OBJECT_SELF);
  }

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
