void main()
{
 object oPC=GetLastDisturbed();
 object oItem=GetInventoryDisturbItem();
 string sTag=GetTag(oItem);
 int nDist=GetInventoryDisturbType();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE2");
 int nXP=GetJournalQuestExperience("j_stormthrow");
 int nReward;
 int nAsc=GetAssociateType(oPC);

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 int nCount=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_stormthrow");

   if (GetHasFeat(FEAT_GOOD_AIM,oPC))
    nReward=nXP/2;

   else
    nReward=nXP/6;

 if (nDist==INVENTORY_DISTURB_TYPE_REMOVED && sTag=="hlfbowpart001" && nDone==FALSE)
  {
   if (nCount < 1)
    {
     AddJournalQuestEntry("j_stormthrow",1,oPC);
    }

   else if (nCount==1)
    {
     AddJournalQuestEntry("j_stormthrow",2,oPC);
    }

   else if (nCount==2)
    {
     AddJournalQuestEntry("j_stormthrow",3,oPC);
    }

   GiveXPToCreature(oPC,nReward);
   SetLocalInt(OBJECT_SELF,"ONCEDONE2",TRUE);
  }
}
