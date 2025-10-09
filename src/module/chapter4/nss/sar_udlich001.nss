void RestoreLich(object oLich)
{
 //object oLich=GetObjectByTag("lich001");
 effect eVis=EffectVisualEffect(VFX_IMP_HARM);
 effect eRaise=EffectResurrection();
 effect eHeal=EffectHeal(GetMaxHitPoints(oLich));
 int nPhylact=GetLocalInt(OBJECT_SELF,"PHYLACTDEAD");

 if (GetIsObjectValid(oLich) && GetIsDead(oLich) && nPhylact==FALSE)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eRaise,oLich);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeal,oLich);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,GetLocation(oLich));
   AssignCommand(oLich,SpeakString("So long as his phylactery remains intact, a Lich cannot be permanently destroyed."));
   SetLocalInt(oLich,"PCTALK",1);
  }
}

void main()
{
 int nEvent = GetUserDefinedEventNumber();
 object oLich=GetObjectByTag("lich001");

 if(nEvent==100)
  {
   DelayCommand(160.0,RestoreLich(oLich)); //160.0
  }
}
