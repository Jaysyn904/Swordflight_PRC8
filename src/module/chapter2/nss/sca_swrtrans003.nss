void main()
{
 object oPC=GetPCSpeaker();
 string sArea=GetTag(GetArea(OBJECT_SELF));
 int nDir=GetLocalInt(OBJECT_SELF,"DIRECTION");
 int nAmbush=GetLocalInt(GetModule(),"AMBUSHB");
 int nRnd=d4(1);
 int nQuestA=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_tyrswr");
 object oDoor=GetObjectByTag("dr_tmplqst001");
 int nQuestB=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_bamot");
 int nClose=GetLocalInt(GetModule(),"TQCLOSE");

 if (nAmbush >= 8)
  {
   nRnd=d4(2);
  }

 if (sArea != "ambushzone002" && nRnd == 2 && nDir == 1)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_ambushentrance004")));
  }

 else if (sArea != "ambushzone002" && nRnd == 2)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_ambushentrance003")));
  }

 else if (nDir != 1 && nQuestA >= 10)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_sewerexit302")));

   if (nQuestB > 1 && nClose==FALSE)
    {
     AssignCommand(oDoor,ActionCloseDoor(oDoor));
     SetLocked(oDoor,TRUE);
     SetLocalInt(oDoor,"PCTALK",2);
     SetLocalInt(GetModule(),"TQCLOSE",TRUE);
    }
  }

 else
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_sewerexit301")));

   if (nQuestB > 1 && nClose==FALSE)
    {
     AssignCommand(oDoor,ActionCloseDoor(oDoor));
     SetLocked(oDoor,TRUE);
     SetLocalInt(oDoor,"PCTALK",2);
     SetLocalInt(GetModule(),"TQCLOSE",TRUE);
    }
  }
}
