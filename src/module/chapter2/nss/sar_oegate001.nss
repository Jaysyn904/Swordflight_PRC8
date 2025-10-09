void main()
{
 object oPC=GetEnteringObject();
 int nTaras=GetLocalInt(GetModule(),"TARASKILL");
 object oSpwnA=GetObjectByTag("wp_return_taras002");
 object oSpwnB=GetObjectByTag("wp_taraspt001");
 object oSpwnC=GetObjectByTag("wp_taraspt002");
 object oCmnr=GetNearestObjectByTag("commoner010",oSpwnA,1);
 object oMove=GetObjectByTag("WP_commoner010_01");
 object oRefA=GetObjectByTag("wp_hencastpt001");
 object oRefB=GetObjectByTag("wp_zagpt001");
 object oHitchA=GetObjectByTag("wp_spechitch001");
 object oHitchB=GetObjectByTag("wp_spechitch002");
 object oHitchC=GetObjectByTag("wp_spechitch003");
 object oHorseA=GetNearestObjectByTag("horsemount001",oRefA,1);
 object oHorseB=GetNearestObjectByTag("horsemount001",oRefA,2);
 object oHorseC=GetNearestObjectByTag("horsemount001",oRefA,3);
 object oHorseD=GetNearestObjectByTag("horsemount001",oRefB,1);

 if (GetIsObjectValid(oCmnr))
  {
   AssignCommand(oCmnr,ActionMoveToObject(oMove));
  }

 if (!GetIsPC(oPC))
  return;

 if (nTaras==1)
  {
   CreateObject(OBJECT_TYPE_CREATURE,"taras002",GetLocation(oSpwnA));
   CreateObject(OBJECT_TYPE_CREATURE,"hirekill001",GetLocation(oSpwnB),FALSE,"hirekill101");
   CreateObject(OBJECT_TYPE_CREATURE,"hirekill001",GetLocation(oSpwnC),FALSE,"hirekill102");
   SetLocalInt(GetModule(),"TARASKILL",2);
  }

 if (GetIsObjectValid(oHorseA))
  AssignCommand(oHorseA,JumpToLocation(GetLocation(oHitchA)));

 if (GetIsObjectValid(oHorseB))
  AssignCommand(oHorseB,JumpToLocation(GetLocation(oHitchB)));

 if (GetIsObjectValid(oHorseC))
  AssignCommand(oHorseC,JumpToLocation(GetLocation(oHitchC)));

 if (GetIsObjectValid(oHorseD))
  AssignCommand(oHorseD,JumpToLocation(GetLocation(oHitchA)));
}
