void main()
{
 object oPC=GetPCSpeaker();
 string sArea=GetTag(GetArea(OBJECT_SELF));
 int nDir=GetLocalInt(OBJECT_SELF,"DIRECTION");
 int nAmbush=GetLocalInt(GetModule(),"AMBUSHA");
 int nRnd=d6(1);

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

 else
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_gateexit001")));

   if (GetLocalInt(GetModule(),"TRAVELERSPAWN")==FALSE)
    {
     CreateObject(OBJECT_TYPE_CREATURE,"commoner010",GetLocation(GetObjectByTag("wp_gateexit002")));
     SetLocalInt(GetModule(),"TRAVELERSPAWN",TRUE);
    }
  }
}
