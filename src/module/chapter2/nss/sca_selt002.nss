void main()
{
 object oPC=GetPCSpeaker();
 location lMoveA=GetLocation(GetObjectByTag("wp_seltquest002"));
 location lMoveB=GetLocation(GetObjectByTag("wp_seltquest004"));
 object oVandal=GetNearestObjectByTag("vandalmonk001");
 object oCommon=GetObjectByTag("seltcommon001");
 int nDir=GetLocalInt(GetModule(),"SELTDIR");

 if (GetLocalInt(OBJECT_SELF,"PCTALK") != 1)
  return;

 if (nDir==1 && GetIsObjectValid(oCommon))
  SetLocalString(oCommon,"MYNOTE","wp_seltquest005");

 else if (nDir==2 && GetIsObjectValid(oCommon))
  SetLocalString(oCommon,"MYNOTE","wp_seltquest006");

 AddJournalQuestEntry("j_seltemple",2,oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 AssignCommand(oVandal,ActionMoveToLocation(lMoveA,TRUE));
 AssignCommand(oVandal,ActionMoveToLocation(lMoveB,TRUE));
 DestroyObject(oVandal,5.0);
 DelayCommand(240.0,ExecuteScript("s_selttimer001",OBJECT_SELF));
}
