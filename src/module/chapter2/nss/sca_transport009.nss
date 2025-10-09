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

 int nMurder=GetLocalInt(GetModule(),"MURDER");

 if (nMurder >= 5)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_watchambush001")));
   DelayCommand(4.0,FloatingTextStringOnCreature("You encounter something on the way to your destination.",oPC));
  }

 else if (sArea != "ambushzone001" && nRnd == 2 && nDir == 1)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_ambushentrance001")));
  }

 else if (sArea != "ambushzone001" && nRnd == 2 && nDir == 2)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_ambushentrance002")));
  }

 else if (nDir==2)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_cfireexit002")));
  }

 else
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_cfireexit001")));
  }
}
