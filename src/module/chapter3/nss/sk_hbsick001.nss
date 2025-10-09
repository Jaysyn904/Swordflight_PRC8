//Script to afflict NPC w/disease
//Regularly applies disease effect - save will eventually be failed.
void main()
{
 object oSelf=OBJECT_SELF;
 effect eSick=EffectDisease(DISEASE_SOLDIER_SHAKES);
 effect eType=GetFirstEffect(oSelf);

 if (GetLocalInt(oSelf,"DISEASED")==FALSE)
  {
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eSick,oSelf);

   while (GetIsEffectValid(eType))
    {
     if (GetEffectType(eType)==EFFECT_TYPE_DISEASE)
      {
       SetLocalInt(oSelf,"DISEASED",TRUE);
      }

     eType=GetNextEffect(oSelf);
    }
  }

 ExecuteScript("nw_c2_default1",oSelf);
}
