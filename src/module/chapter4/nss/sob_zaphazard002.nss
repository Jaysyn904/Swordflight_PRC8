//Hits nearby objects with lightning bolts
//loosely based on "hx_denfire_hb" from the HOTU campaign

void main()
{
 //Make it simple to activate or de-activate through scripting elsewhere
 if (GetLocalInt(OBJECT_SELF,"DEACTIVATE")==TRUE)
  return;

 // Only active if PC is in area.
 if(GetArea(GetFirstPC()) != GetArea(OBJECT_SELF))
  return;

 float fSize=GetLocalFloat(OBJECT_SELF,"MYSPHERE");
 object oTarget=GetFirstObjectInShape(SHAPE_SPHERE, fSize, GetLocation(OBJECT_SELF));
 int nStrike=GetLocalInt(OBJECT_SELF,"STRIKEROLL");
 effect eVis=EffectVisualEffect(VFX_IMP_LIGHTNING_M);
 effect eStrike=EffectDamage(d6(nStrike),DAMAGE_TYPE_ELECTRICAL);
 effect eZap=EffectLinkEffects(eVis,eStrike);
 string sMessage=GetLocalString(OBJECT_SELF,"MYMESSAGE");

 while(GetIsObjectValid(oTarget))
  {
   if (GetObjectType(oTarget)==OBJECT_TYPE_CREATURE && GetIsEnemy(oTarget) && !IsInConversation(oTarget) && !IsInConversation(GetMaster(oTarget)))
    ApplyEffectToObject(DURATION_TYPE_INSTANT,eZap,oTarget);

   if (GetIsPC(oTarget))
    SendMessageToPC(oTarget,sMessage);

   oTarget=GetNextObjectInShape(SHAPE_SPHERE, fSize, GetLocation(OBJECT_SELF));
  }
}
