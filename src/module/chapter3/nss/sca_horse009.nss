#include "x3_inc_horse"

void main()
{
 object oPC=GetPCSpeaker();
 object oHorseA=GetNearestObjectByTag("horsemount108");
 object oHorseB=GetNearestObjectByTag("horsemount109");

 HorseRemoveOwner(oHorseA);
 HorseRemoveOwner(oHorseB);
 DelayCommand(1.0,AssignCommand(oHorseA,ClearAllActions()));
 DelayCommand(1.0,AssignCommand(oHorseB,ClearAllActions()));
 SetLocalInt(oHorseA,"X3_HORSE_NOT_RIDEABLE_OWNER",1);
 SetLocalInt(oHorseB,"X3_HORSE_NOT_RIDEABLE_OWNER",1);
 SetPlotFlag(oHorseA,TRUE);
 SetPlotFlag(oHorseB,TRUE);
 GiveGoldToCreature(oPC,500);
 SetLocalInt(OBJECT_SELF,"ACTIVEHORSE",FALSE);
}
