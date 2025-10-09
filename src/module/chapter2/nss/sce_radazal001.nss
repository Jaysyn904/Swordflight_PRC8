void main()
{
 object oPC=GetPCSpeaker();
 object oMphtA=GetObjectByTag("xfirempht001");
 object oMphtB=GetObjectByTag("xairmpht001");
 int nXP=GetJournalQuestExperience("j_radazal");

 if (GetLocalInt(GetModule(),"HAMADTOLD1") < 2)
  {
   DestroyObject(oMphtA);
   DestroyObject(oMphtB);
   GiveXPToCreature(oPC,nXP/2);
   AddJournalQuestEntry("j_radazal",2,oPC);
   SetLocalInt(GetModule(),"HAMADTOLD1",2);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
  }
}
