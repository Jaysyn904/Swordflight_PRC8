//Jumps PC in conversation to an object whose tag is stored on object he is conversing with.

#include "s_library001"
void main()
{
 object oPC=GetPCSpeaker();
 string sJump=GetLocalString(OBJECT_SELF,"MYJUMP");
 location lJump=GetLocation(GetObjectByTag(sJump));
 object oGhost=GetObjectByTag("hhghost001");
 object oGJump=GetObjectByTag("wp_hhghost003");
 int nXP=GetJournalQuestExperience("j_haunt");
 object oSpectre=GetObjectByTag("spectres101");
 int nLevel=GetHitDice(oPC);

 AddJournalQuestEntry("j_haunt",5,oPC);
 GiveXPToCreature(oPC,nXP/4);
 FullJump(oPC,lJump);
 SetLocalInt(oGhost,"PCTALK",3);
 AssignCommand(oGhost,JumpToObject(oGJump));

 if (nLevel > 7)
  {
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,ExtraordinaryEffect(EffectAttackIncrease(1)),oSpectre);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,ExtraordinaryEffect(EffectACIncrease(1)),oSpectre);
  }

 else if (nLevel > 9)
  {
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,ExtraordinaryEffect(EffectAttackIncrease(2)),oSpectre);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,ExtraordinaryEffect(EffectACIncrease(2)),oSpectre);
  }
}
