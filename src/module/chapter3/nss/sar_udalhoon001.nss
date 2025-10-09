void RestoreLich()
{
 object oLich=GetObjectByTag("alhoon001");
 effect eVis=EffectVisualEffect(VFX_IMP_HARM);
 effect eRaise=EffectResurrection();
 effect eHeal=EffectHeal(GetMaxHitPoints(oLich));
 int nPhylact=GetLocalInt(OBJECT_SELF,"PHYLACTDEAD");

 if (GetIsObjectValid(oLich) && GetIsDead(oLich) && nPhylact==FALSE)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eRaise,oLich);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeal,oLich);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,GetLocation(oLich));
   AssignCommand(oLich,SpeakString("So long as his phylactery remains intact, the Alhoon cannot be permanently destroyed."));
  }
}

void main()
{
 int nEvent = GetUserDefinedEventNumber();

 if(nEvent==100)
  {
   DelayCommand(160.0,RestoreLich()); //160.0
  }
}
