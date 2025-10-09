#include "NW_I0_GENERIC"

void WolfTransform (object oWolf)
 {
  effect eShape=EffectPolymorph(POLYMORPH_TYPE_WEREWOLF);
  effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_UNDEAD);
  effect eHaste=SupernaturalEffect(EffectHaste());
  effect eRegen=SupernaturalEffect(EffectRegenerate(1,6.0));
  effect ePower=EffectDamageIncrease(DAMAGE_BONUS_1d4);

  DelayCommand(1.0, ApplyEffectToObject(DURATION_TYPE_PERMANENT,eShape,oWolf));
  DelayCommand(1.0, ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,GetLocation(oWolf)));
  SetLocalInt(oWolf,"NW_LYCANTHROPE",1);
  //Buffs:
  DelayCommand(1.1, ApplyEffectToObject(DURATION_TYPE_PERMANENT,eHaste,oWolf));
  DelayCommand(1.1, ApplyEffectToObject(DURATION_TYPE_PERMANENT,eRegen,oWolf));
  DelayCommand(1.1, ApplyEffectToObject(DURATION_TYPE_PERMANENT,ePower,oWolf));
  DelayCommand(1.1, AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(3),GetItemInSlot(INVENTORY_SLOT_CWEAPON_B,oWolf)));
  DelayCommand(1.1, AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(3),GetItemInSlot(INVENTORY_SLOT_CWEAPON_L,oWolf)));
  DelayCommand(1.1, AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAttackBonus(3),GetItemInSlot(INVENTORY_SLOT_CWEAPON_R,oWolf)));
 }

void main()
{
 object oPC=GetPCSpeaker();
 object oWolfA=GetObjectByTag("werewolf101");
 object oWolfB=GetObjectByTag("werewolf102");
 object oWolfC=GetObjectByTag("werewolf103");
 int nAlign=GetAlignmentGoodEvil(oPC);
 int nXP=100;

 if (nAlign==0)
  nXP=nXP+d6();

 SetIsTemporaryEnemy(oPC,oWolfA);
 SetIsTemporaryEnemy(oPC,oWolfB);
 SetIsTemporaryEnemy(oPC,oWolfC);
 WolfTransform(oWolfA);
 WolfTransform(oWolfB);
 WolfTransform(oWolfC);
 DelayCommand(1.3,AssignCommand(oWolfA,DetermineCombatRound()));
 DelayCommand(1.3,AssignCommand(oWolfB,DetermineCombatRound()));
 DelayCommand(1.3,AssignCommand(oWolfC,DetermineCombatRound()));
 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
 SendMessageToPC(oPC,"You adopted a ruthless solution to the problem of the captives infected with lycanthropy against their will.");
 GiveXPToCreature(oPC,nXP);

 if (nAlign==ALIGNMENT_GOOD)
  AdjustAlignment(oPC,ALIGNMENT_EVIL,2);

 else
  AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
}
