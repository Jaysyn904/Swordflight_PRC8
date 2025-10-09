void main()
{
 object oPC=GetPCSpeaker();
 effect ePC=GetFirstEffect(oPC);

    while(GetIsEffectValid(ePC))
    {
     int nEfftypeA=GetEffectType(ePC);
     int nEfftypeB=GetEffectSubType(ePC);

     if (nEfftypeA==EFFECT_TYPE_VISUALEFFECT && nEfftypeB==SUBTYPE_EXTRAORDINARY)
      {
       RemoveEffect(oPC,ePC);
      }

     ePC=GetNextEffect(oPC);
    }

 //FadeFromBlack(oPC,FADE_SPEED_FASTEST); //Fading blacks out conversation window too so let's try something different
}
