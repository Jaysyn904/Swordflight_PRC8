void main()
{
 object oPC=GetPCSpeaker();
 string sArea=GetTag(GetArea(OBJECT_SELF));
 int nDir=GetLocalInt(OBJECT_SELF,"DIRECTION");
 int nAmbush=GetLocalInt(GetModule(),"AMBUSHB");
 int nRnd=d4(1);
 object oMap=GetObjectByTag("pl_travelmap001");
 int nMapDone=GetLocalInt(GetModule(),"MAPSETDONE");

 if (nMapDone==FALSE)
  {
   SetUseableFlag(oMap,TRUE);
   SetLocalInt(GetModule(),"MAPSETDONE",TRUE);
  }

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

 else if (nDir == 1)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_sewerexit101")));
  }

 else
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_sewerexit102")));
  }
}
