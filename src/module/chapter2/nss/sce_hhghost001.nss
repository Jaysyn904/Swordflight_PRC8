void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;
 int nTalk=GetLocalInt(oSelf,"PCTALK");
 object oJumpA=GetObjectByTag("wp_hhghost001");
 int nXP=GetJournalQuestExperience("j_haunt");

 if (nTalk < 1)
  {
   SetLocalInt(oSelf,"PCTALK",1);
   AddJournalQuestEntry("j_haunt",3,oPC);
   DelayCommand(0.5,JumpToObject(oJumpA));
  }

 else if (nTalk==4)
  {
   GiveXPToCreature(oPC,nXP);
   AddJournalQuestEntry("j_haunt",7,oPC);
   DestroyObject(oSelf,1.5);
  }
}
