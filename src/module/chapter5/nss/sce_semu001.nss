void main()
{
 object oPC=GetPCSpeaker();
 object oMove;
 object oSemu=OBJECT_SELF;
 int nQuest=GetLocalInt(GetModule(),"DRAGONQUEST");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (d2()==2)
  oMove=GetObjectByTag("wp_dragong007");

 else
  oMove=GetObjectByTag("wp_dragong008");

 if (nTalk < 2)
  {
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   SpeakString("It seems you do not want to be reasonable. Unfortunate. In that case I will be on my way.");
  }

 ActionMoveToObject(oMove,TRUE);
 DestroyObject(oSemu,5.0);

 if (nQuest < 2)
  {
   SetLocalInt(GetModule(),"DRAGONQUEST",1);
   AddJournalQuestEntry("j_tkeep",2,oPC);
  }
}
