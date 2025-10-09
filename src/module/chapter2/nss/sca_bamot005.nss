void main()
{
 object oPC=GetPCSpeaker();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nXP=GetJournalQuestExperience("j_bamot");

 if (nTalk==1)
  {
   SendMessageToPC(oPC,"You avoided a potentially troublesome and perhaps ethically dubious entanglement.");
   GiveXPToCreature(oPC,nXP*2);
   SetLocalInt(OBJECT_SELF,"PCTALK",3);
  }
}
