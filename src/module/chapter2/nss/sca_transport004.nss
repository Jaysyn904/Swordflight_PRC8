void main()
{
 object oPC=GetPCSpeaker();
 string sArea=GetTag(GetArea(OBJECT_SELF));
 int nDir=GetLocalInt(OBJECT_SELF,"DIRECTION");
 int nAmbush=GetLocalInt(GetModule(),"AMBUSHA");
 int nRnd=d6(1);
 object oDoor=GetObjectByTag("dr_tmplqst001");
 int nTQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_bamot");
 int nClose=GetLocalInt(GetModule(),"TQCLOSE");

 if (nAmbush >= 8)
  {
   nRnd=d6(2);
  }

 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_inasletter");
 int nDone=GetLocalInt(GetModule(),"INASDONE");
 int nMurder=GetLocalInt(GetModule(),"MURDER");

 if (nMurder >= 5)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_watchambush001")));
   DelayCommand(4.0,FloatingTextStringOnCreature("You encounter something on the way to your destination.",oPC));
  }

 else if (nQuest==5 && nDone < 1)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_zarqambush001")));
   DelayCommand(4.0,FloatingTextStringOnCreature("You encounter something on the way to your destination.",oPC));
   SetLocalInt(GetModule(),"INASDONE",1);
  }

 else if (sArea != "ambushzone001" && nRnd == 2 && nDir == 1)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_ambushentrance001")));
  }

 else if (sArea != "ambushzone001" && nRnd == 2 && nDir == 2)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_ambushentrance002")));
  }

 else if (nDir == 1)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_templeexit001")));

   if (nTQuest > 1 && nClose==FALSE)
    {
     AssignCommand(oDoor,ActionCloseDoor(oDoor));
     SetLocked(oDoor,TRUE);
     SetLocalInt(oDoor,"PCTALK",2);
     SetLocalInt(GetModule(),"TQCLOSE",TRUE);
    }
  }

 else
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_templeexit002")));

   if (nTQuest > 1 && nClose==FALSE)
    {
     AssignCommand(oDoor,ActionCloseDoor(oDoor));
     SetLocked(oDoor,TRUE);
     SetLocalInt(oDoor,"PCTALK",2);
     SetLocalInt(GetModule(),"TQCLOSE",TRUE);
    }
  }
}
