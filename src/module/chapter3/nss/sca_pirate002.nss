#include "s_library002"

void main()
{
 object oPC=GetPCSpeaker();
 location lJump=GetLocation(GetObjectByTag("wp_pirate001"));
 object oQrd=GetObjectByTag("quord001");
 object oSir=GetObjectByTag("valksailor004");
 object oSar=GetObjectByTag("valksailor005");

 HireHench(oPC,oQrd);
 SetPlotFlag(oQrd,FALSE);
 HireHench(oPC,oSir);
 SetPlotFlag(oSir,FALSE);
 SetLocalInt(oSir,"PCTALK",1);
 HireHench(oPC,oSar);
 SetPlotFlag(oSar,FALSE);
 SetLocalInt(oSar,"PCTALK",1);

 DelayCommand(1.5,AssignCommand(oPC,JumpToLocation(lJump)));
 DelayCommand(3.0,AddJournalQuestEntry("j_pirate",3,oPC));
}
