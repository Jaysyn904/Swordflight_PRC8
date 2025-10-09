void main()
{
 object oPC=GetPCSpeaker();
 location lSelf=GetLocation(OBJECT_SELF);
 effect eAOE;
 object oDark;
 int nCount=1;
 effect eVis=EffectVisualEffect(VFX_FNF_DISPEL_GREATER);

 eAOE=GetFirstEffect(oPC);

 while (GetIsEffectValid(eAOE))
  {
   if (GetEffectCreator(eAOE)==OBJECT_SELF)
        {
         RemoveEffect(oPC,eAOE);
        }

   eAOE=GetNextEffect(oPC);
  }

 oDark=GetNearestObjectToLocation(OBJECT_TYPE_AREA_OF_EFFECT,lSelf,nCount);

 while (nCount < 51)
  {
   if (GetAreaOfEffectCreator(oDark)==OBJECT_SELF)
    {
     DestroyObject(oDark);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
    }

   nCount=nCount+1;
   oDark=GetNearestObjectToLocation(OBJECT_TYPE_AREA_OF_EFFECT,lSelf,nCount);
  }

 GiveXPToCreature(oPC,90);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
