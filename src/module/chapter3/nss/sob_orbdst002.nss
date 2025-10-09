void main()
{
 object oPC=GetFirstPC();
 int nXP=GetJournalQuestExperience("j_yuanti");
 object oArea=GetArea(GetObjectByTag("pl_raytarget002"));
 object oJalk=GetObjectByTag("jalkesi001");
 //object oZar=GetObjectByTag("zarala001");

 AddJournalQuestEntry("j_yuanti",7,oPC);
 GiveXPToCreature(oPC,nXP/3);
 SetLocalInt(oArea,"ORBSTATUS",0);

 if (!GetIsDead(oJalk))
  {
   AssignCommand(oJalk,SpeakString("The portal should begin collapsing now. Let us return to it before the process is complete."));
  }
}
