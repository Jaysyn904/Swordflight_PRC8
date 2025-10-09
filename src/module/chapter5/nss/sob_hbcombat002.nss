void main()
{
 object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR,PLAYER_CHAR_IS_PC);
 location lPC=GetLocation(oPC);
 effect eBug=EffectAreaOfEffect(AOE_PER_CREEPING_DOOM,"ss_bugfog001","ss_bugfog002","****");
 object oCirc=GetNearestObjectByTag("pl_arccircle001");
 location lCirc=GetLocation(oCirc);
 float fDist=GetDistanceBetween(oPC,OBJECT_SELF);
 //int nCount=GetLocalInt(OBJECT_SELF,"SUMMONCOUNT");
 int nStatus=GetLocalInt(OBJECT_SELF,"READY");
 effect eBeam=EffectBeam(VFX_BEAM_BLACK,OBJECT_SELF,BODY_NODE_CHEST);
 object oAreaA=GetArea(OBJECT_SELF);
 object oAreaB=GetArea(oPC);

 if (oAreaA != oAreaB)
  return;

 /*if (nCount > 20)
  return;

 else*/ if (fDist > 24.00)
  return;

 else if (nStatus < 6)
  SetLocalInt(OBJECT_SELF,"READY",nStatus+1);

 else
  {
   SpeakString("A mass of stinging insects flies towards you from this boulder.");
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeam,oPC,3.0);
   ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eBug,lPC,35.00);
   //SetLocalInt(OBJECT_SELF,"SUMMONCOUNT",nCount+1);
   SetLocalInt(OBJECT_SELF,"READY",0);
  }
}
