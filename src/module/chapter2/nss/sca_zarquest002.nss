void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_kadzialetter");
 object oNote=GetObjectByTag("wp_dr_senkhar002");
 object oInas=GetObjectByTag("inas001");

 GiveGoldToCreature(oPC,50);
 GiveXPToCreature(oPC,nXP);
 AddJournalQuestEntry("j_kadzialetter",6,oPC);
 AddJournalQuestEntry("j_inasletter",1,oPC);
 CreateItemOnObject("zarletter002",oPC);
 SetMapPinEnabled(oNote,1);
 SetLocalInt(oInas,"PCTALK",1);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);


 if (GetLocalInt(GetModule(),"SCHOLARAREA")==FALSE)
  {
   SetLocalInt(GetModule(),"SCHOLARAREA",TRUE);
   SendMessageToPC(oPC,"You now have access to the Scholar's Corner area.");
  }
}
