//Has Kobold jump out of box
void ActionCreate(string sCreature, location lLoc)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);
}

void main()
{
 int nUser=GetUserDefinedEventNumber();
 location lSelf=GetLocation(OBJECT_SELF);
 effect eHit=EffectDamage(500);

 if (nUser==100)
  {
   SetPlotFlag(OBJECT_SELF,FALSE);
   DelayCommand(0.1,ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,OBJECT_SELF));
   DelayCommand(0.3,ActionCreate("kobold009",lSelf));
   DelayCommand(0.3,SpeakString("A kobold commando bursts out of this crate where he was hiding."));
  }

 else if (nUser==101)
  {
   SetPlotFlag(OBJECT_SELF,FALSE);
   DelayCommand(0.1,ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,OBJECT_SELF));
   DelayCommand(0.3,ActionCreate("kobold007",lSelf));
   DelayCommand(0.3,SpeakString("A kobold warrior bursts out of this crate where he was hiding."));
  }

 else if (nUser==102)
  {
   SetPlotFlag(OBJECT_SELF,FALSE);
   DelayCommand(0.1,ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,OBJECT_SELF));
   DelayCommand(0.3,ActionCreate("kobold002",lSelf));
   DelayCommand(0.3,SpeakString("A kobold warrior bursts out of this crate where he was hiding."));
  }
}
