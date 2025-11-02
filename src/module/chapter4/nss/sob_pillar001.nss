void main()
{
 object oPC=GetLastUsedBy();
 string sPort=GetLocalString(OBJECT_SELF,"MYPORT");
 object oPort=GetNearestObjectByTag(sPort);
 int nStatus=GetLocalInt(OBJECT_SELF,"ORBSTATUS");
 string sJournal=GetLocalString(OBJECT_SELF,"MYJOURNAL");
 int nXP=GetJournalQuestExperience(sJournal);
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nStatus < 3 || nTalk==3)
  {
   ActionStartConversation(oPC);
  }

 else
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   PlaySound("as_mg_telepout1");
   DestroyObject(oPort);
   SetLocalInt(OBJECT_SELF,"ORBSTATUS",nStatus+1);
   SetLocalInt(OBJECT_SELF,"ACTIVE",FALSE);
   SetLocalInt(OBJECT_SELF,"PCTALK",3);
   AddJournalQuestEntry(sJournal,5,oPC);
   SendMessageToPC(oPC,"With the last pillar shut down, the portal closes.");
   GiveXPToCreature(oPC,nXP);

   if (sJournal=="j_portalc" && GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_duergar")==1)
    {
     AddJournalQuestEntry("j_duergar",2,oPC);
     DoSinglePlayerAutoSave();
    }
  }
}
