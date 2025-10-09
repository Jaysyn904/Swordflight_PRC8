void main()
{
 object oPC=GetFirstPC();
 object oArea=GetObjectByTag("ar_nrcave005");
 object oLich=GetNearestObjectByTag("alhoon001");
 effect eDeath=SupernaturalEffect(EffectDeath());
 effect eVis=EffectVisualEffect(VFX_FNF_IMPLOSION);
 location lSelf=GetLocation(OBJECT_SELF);
 //int nCount=GetLocalInt(oArea,"LICHDEATH");
 int nXP=150;

 if (!GetIsDead(oLich))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDeath,oLich);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,GetLocation(oLich));
  }

 SendMessageToPC(oPC,"You have ended the Alhoon's unlife permanently.");
 GiveXPToCreature(oPC,nXP);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
 SetLocalInt(oArea,"PHYLACTDEAD",TRUE);
}
