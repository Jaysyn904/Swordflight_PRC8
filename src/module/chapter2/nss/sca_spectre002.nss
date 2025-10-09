#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 object oGhostA=GetObjectByTag("spectreht101");
 object oGhostB=GetObjectByTag("spectreht102");
 object oGhostC=GetObjectByTag("spectreht103");
 object oGhostD=GetObjectByTag("spectreht104");
 object oGhostE=GetObjectByTag("spectreht105");
 object oGhostF=GetObjectByTag("spectreht106");
 int nAlign=GetGoodEvilValue(oPC);

 if (nAlign==0)
  {
   GiveXPToCreature(oPC,5);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly evil alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
 CreateItemOnObject("deadball001",oPC);
 GiveXPToCreature(oPC,150);
 AssignCommand(oGhostA,SpeakString("No,you have betrayed us! The orb must be destroyed!"));
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
 SetPlotFlag(oGhostA,FALSE);
 SetPlotFlag(oGhostB,FALSE);
 SetPlotFlag(oGhostC,FALSE);
 SetPlotFlag(oGhostD,FALSE);
 SetPlotFlag(oGhostE,FALSE);
 SetPlotFlag(oGhostF,FALSE);
 SetIsTemporaryEnemy(oPC,oGhostA);
 SetIsTemporaryEnemy(oPC,oGhostB);
 SetIsTemporaryEnemy(oPC,oGhostC);
 SetIsTemporaryEnemy(oPC,oGhostD);
 SetIsTemporaryEnemy(oPC,oGhostE);
 SetIsTemporaryEnemy(oPC,oGhostF);
 DelayCommand(0.5,AssignCommand(oGhostA,DetermineCombatRound()));
 DelayCommand(0.5,AssignCommand(oGhostB,DetermineCombatRound()));
 DelayCommand(0.5,AssignCommand(oGhostC,DetermineCombatRound()));
 DelayCommand(0.5,AssignCommand(oGhostD,DetermineCombatRound()));
 DelayCommand(0.5,AssignCommand(oGhostE,DetermineCombatRound()));
 DelayCommand(0.5,AssignCommand(oGhostF,DetermineCombatRound()));
}
