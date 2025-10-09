void main()
{
 object oPC=GetEnteringObject();
 int nLevel=GetHitDice(oPC);
 int nXP=500/nLevel;
 int nDone=GetLocalInt(OBJECT_SELF,"SETUPDONE");
 effect eStone=EffectPetrify();
 object oBtlA=GetObjectByTag("btlbomb201");
 object oBtlB=GetObjectByTag("btlbomb202");
 object oBtlC=GetObjectByTag("btlbomb203");
 object oHookA=GetObjectByTag("hookhorror201");
 object oHookB=GetObjectByTag("hookhorror202");
 object oHookC=GetObjectByTag("hookhorror203");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eStone,oBtlA);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eStone,oBtlB);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eStone,oBtlC);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eStone,oHookA);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eStone,oHookB);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eStone,oHookC);

 SendMessageToPC(oPC,"Your explorations have brought you to an interesting new region.");
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"SETUPDONE",TRUE);
}
