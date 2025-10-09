void main()
{
 object oPC=GetPCSpeaker();
 string sArea=GetTag(GetArea(OBJECT_SELF));
 int nDir=GetLocalInt(OBJECT_SELF,"DIRECTION");
 int nAmbush=GetLocalInt(GetModule(),"AMBUSHA");
 int nRnd=d4(1);
 int nCount=GetLocalInt(GetModule(),"SLUMAREA");

 if (nAmbush >= 8)
  {
   nRnd=d4(2);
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

 else if (nCount < 2)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_slumambush001")));
   DelayCommand(4.0,FloatingTextStringOnCreature("As you approach your destination in the slums, you hear what sounds like armed men moving about not far ahead. Trouble, perhaps?",oPC));
   SetLocalInt(GetModule(),"SLUMAREA",2);
  }

 else if (sArea != "ambushzone001" && nRnd == 2 && nDir == 1)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_ambushentrance001")));
  }

 else if (sArea != "ambushzone001" && nRnd == 2 && nDir == 2)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_ambushentrance002")));
  }

 else if (nDir == 2)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_slumexit001")));
  }

 else if (d2() > 1)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_slumexit002")));
  }

 else
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_slumexit003")));
  }
}
