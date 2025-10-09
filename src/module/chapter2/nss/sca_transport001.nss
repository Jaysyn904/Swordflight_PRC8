void main()
{
 object oPC=GetPCSpeaker();
 string sArea=GetTag(GetArea(OBJECT_SELF));
 int nDir=GetLocalInt(OBJECT_SELF,"DIRECTION");
 int nAmbush=GetLocalInt(GetModule(),"AMBUSHA");
 int nRnd=d8(1);
 object oMap=GetObjectByTag("pl_travelmap001");
 int nMapDone=GetLocalInt(GetModule(),"MAPSETDONE");

 if (nMapDone==FALSE)
  {
   SetUseableFlag(oMap,TRUE);
   SetLocalInt(GetModule(),"MAPSETDONE",TRUE);
  }

 if (nAmbush >= 8)
  {
   nRnd=d8(2);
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

 else if (nDir==1)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_nobleexit002")));
  }

 else
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_nobleexit001")));
  }
}
