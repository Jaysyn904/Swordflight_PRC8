void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 location lPC=GetLocation(oPC);
 location lZar=GetLocation(oZar);
 effect eShake=EffectVisualEffect(VFX_FNF_SCREEN_SHAKE);
 int nDamageA=15+d6(5);
 int nDamageB=15+d6(5);
 effect eRock=EffectVisualEffect(VFX_COM_CHUNK_STONE_MEDIUM);
 object oBlockA=OBJECT_SELF;
 object oBlockB=GetNearestObjectByTag("pl_rockblock102");
 object oBlockC=GetNearestObjectByTag("pl_rockblock105");
 int nXP=15;

 int nSavePC=ReflexSave(oPC,25);
 int nSaveZar=ReflexSave(oZar,25);

 if (nSavePC==1)
  {
   nDamageA=nDamageA/2;
   nXP=nXP*2;
  }

 if (nSaveZar==1)
  {
   nDamageB=nDamageB/2;
   nXP=nXP+3;
  }

 effect eDamageA=EffectDamage(nDamageA,DAMAGE_TYPE_BLUDGEONING);
 effect eDamageB=EffectDamage(nDamageB,DAMAGE_TYPE_BLUDGEONING);


 AssignCommand(oPC,PlaySound("as_na_rockfalgl1"));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eShake,oPC);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,lPC);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,lZar);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageA,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageB,oZar);
 SendMessageToPC(oPC,"You and Zarala are struck by falling rocks.");
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 //DestroyObject(oBlockA,2.5);
 DestroyObject(oBlockB,0.1);
 DestroyObject(oBlockC,0.1);
}
