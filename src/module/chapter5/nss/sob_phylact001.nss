void main()
{
 object oPC=GetFirstPC();
 object oArea=GetObjectByTag("ar_abyssorcus008");
 object oLich=GetNearestObjectByTag("lich001");
 effect eDeath=SupernaturalEffect(EffectDeath());
 effect eVis=EffectVisualEffect(VFX_FNF_IMPLOSION);
 location lSelf=GetLocation(OBJECT_SELF);
 //int nCount=GetLocalInt(oArea,"LICHDEATH");
 int nXP=300;

 if (!GetIsDead(oLich))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDeath,oLich);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,GetLocation(oLich));
  }

 SendMessageToPC(oPC,"You have ended a lich's unlife permanently.");
 GiveXPToCreature(oPC,nXP);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_uncover003",lSelf);
 SetLocalInt(oArea,"PHYLACTDEAD",TRUE);
}
