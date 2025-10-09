void main()
{
 object oPC=GetPCSpeaker();
 object oSpwn=GetObjectByTag("wp_knm001");
 object oClav=GetObjectByTag("derlson001");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nGold=GetGold(oPC);

 if (nGold < 10)
  {
   ActionPauseConversation();
   SpeakString("Where's the gold?");
  }

 else
  {
   TakeGoldFromCreature(10,oPC,TRUE);
   SendMessageToPC(oPC,"You have made progress in the search for Ben Kenemen");
   GiveXPToCreature(oPC,25);
   AddJournalQuestEntry("j_kenemen",6,oPC);
   CreateObject(OBJECT_TYPE_CREATURE,"kenemen001",GetLocation(oSpwn));
   SetLocalInt(oClav,"PCTALK",2);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
