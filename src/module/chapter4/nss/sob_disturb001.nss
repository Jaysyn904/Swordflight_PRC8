void main()
{
 object oPC=GetLastDisturbed();
 object oItem=GetInventoryDisturbItem();
 string sTag=GetTag(oItem);
 int nDist=GetInventoryDisturbType();
 int nDoneA=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nDoneB=GetLocalInt(OBJECT_SELF,"ONCEDONE2");
 int nAsc=GetAssociateType(oPC);
 object oZar=GetObjectByTag("zarala001");

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 if (nDist==INVENTORY_DISTURB_TYPE_REMOVED && sTag=="mausorb001" && nDoneA==FALSE)
  {
   if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_kuoorb")==1)
     AddJournalQuestEntry("j_kuoorb",2,oPC);

    SendMessageToPC(oPC,"You have recovered one of the orbs of Xerxkatun.");
    GiveXPToCreature(oPC,100);
    SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);


    if (!GetIsDead(oZar) && GetDistanceBetween(oPC,oZar) < 20.0)
     {
      AssignCommand(oZar,SpeakString("I can sense the magical energies emanating from that orb. It's very powerful, but I don't see any indication of how it is meant to be used."));
     }
   }

 if (nDist==INVENTORY_DISTURB_TYPE_REMOVED && GetStringLeft(sTag,7)=="xerxkey" && nDoneB==FALSE)
  {
   SendMessageToPC(oPC,"You have acquired one of Xerxkatun's keys.");
   GiveXPToCreature(oPC,100);
   SetLocalInt(OBJECT_SELF,"ONCEDONE2",TRUE);
  }
}
