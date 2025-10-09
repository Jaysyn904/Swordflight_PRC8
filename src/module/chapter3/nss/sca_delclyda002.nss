//triggers combat on end of conversation
//removes plog flag if called for

#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 object oElfA=GetObjectByTag("elf101");
 object oElfB=GetObjectByTag("elf102");
 object oElfC=GetObjectByTag("elf103");
 object oElfD=GetObjectByTag("elf104");
 object oElfE=GetObjectByTag("elf105");
 object oElfF=GetObjectByTag("elf106");
 object oArea=GetArea(OBJECT_SELF);

 /*int nAlign=GetGoodEvilValue(oPC);

 if (nAlign==0)
  {
   GiveXPToCreature(oPC,3);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly evil alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
 FloatingTextStringOnCreature("You are a ruthless killer.",oPC);*/

 SetLocalInt(oArea,"CONVODONE",TRUE);
 SetImmortal(OBJECT_SELF,FALSE);
 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
 SetImmortal(oElfA,FALSE);
 SetIsTemporaryEnemy(oPC,oElfA);
 AssignCommand(oElfA,DetermineCombatRound());
 SetImmortal(oElfB,FALSE);
 SetIsTemporaryEnemy(oPC,oElfB);
 AssignCommand(oElfB,DetermineCombatRound());

 if (GetIsObjectValid(oElfC) && !GetIsDead(oElfC))
  {
   SetImmortal(oElfC,FALSE);
   SetIsTemporaryEnemy(oPC,oElfC);
   AssignCommand(oElfC,DetermineCombatRound());
  }

 if (GetIsObjectValid(oElfD) && !GetIsDead(oElfD))
  {
   SetImmortal(oElfD,FALSE);
   SetIsTemporaryEnemy(oPC,oElfD);
   AssignCommand(oElfD,DetermineCombatRound());
  }

 if (GetIsObjectValid(oElfE) && !GetIsDead(oElfE))
  {
   SetImmortal(oElfE,FALSE);
   SetIsTemporaryEnemy(oPC,oElfE);
   AssignCommand(oElfE,DetermineCombatRound());
  }

 if (GetIsObjectValid(oElfF) && !GetIsDead(oElfF))
  {
   SetImmortal(oElfF,FALSE);
   SetIsTemporaryEnemy(oPC,oElfF);
   AssignCommand(oElfF,DetermineCombatRound());
  }

 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
 DelayCommand(1.0,SpeakString("NW_I_WAS_ATTACKED", TALKVOLUME_SILENT_TALK));
}
