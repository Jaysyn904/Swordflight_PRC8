#include "x3_inc_horse"
void main()
{
 object oEnter=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oRefA=GetObjectByTag("wp_hencastpt001");
 object oRefB=GetObjectByTag("wp_zagpt001");
 object oHitchA=GetObjectByTag("wp_spechitch001");
 object oHitchB=GetObjectByTag("wp_spechitch002");
 object oHitchC=GetObjectByTag("wp_spechitch003");
 object oHorseA=GetNearestObjectByTag("horsemount001",oRefA,1);
 object oHorseB=GetNearestObjectByTag("horsemount001",oRefA,2);
 object oHorseC=GetNearestObjectByTag("horsemount001",oRefA,3);
 object oHorseD=GetNearestObjectByTag("horsemount001",oRefB,1);

 if (GetTag(oEnter)=="barghun001" && nDone==FALSE)
  {
   SetLocalInt(oEnter,"PCTALK",1);
   SetLocalInt(oEnter,"GOLDTAKE",300);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 if (GetIsPC(oEnter))
  {
   if (GetIsObjectValid(oHorseA))
    AssignCommand(oHorseA,JumpToLocation(GetLocation(oHitchA)));

   if (GetIsObjectValid(oHorseB))
    AssignCommand(oHorseB,JumpToLocation(GetLocation(oHitchB)));

   if (GetIsObjectValid(oHorseC))
    AssignCommand(oHorseC,JumpToLocation(GetLocation(oHitchC)));

   if (GetIsObjectValid(oHorseD))
    AssignCommand(oHorseD,JumpToLocation(GetLocation(oHitchA)));
  }
}
