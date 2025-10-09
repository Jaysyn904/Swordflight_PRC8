void RestoreDragon()
{
 object oDrac=GetObjectByTag("miirym001");
 effect eVis=EffectVisualEffect(VFX_IMP_HARM);
 effect eRaise=EffectResurrection();
 effect eHeal=EffectHeal(GetMaxHitPoints(oDrac));

 if (GetIsObjectValid(oDrac) && GetIsDead(oDrac))
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eRaise,oDrac);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeal,oDrac);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,GetLocation(oDrac));
   AssignCommand(oDrac,SpeakString("Miirym's spirit is bound to Candlekeep and cannot be permanently banished from it. She will keep regenerating indefinitely."));
   SetLocalInt(oDrac,"PCTALK",1);
  }
}

void main()
{
 int nEvent = GetUserDefinedEventNumber();

 if(nEvent==100)
  {
   DelayCommand(8640.0,RestoreDragon()); //160.0
  }
}
