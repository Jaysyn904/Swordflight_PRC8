#include "x0_i0_spells"

void main()
{
 effect ePetr=SupernaturalEffect(EffectPetrify());

 if (!GetHasEffect(EFFECT_TYPE_PETRIFY,OBJECT_SELF))
  {
   SetPlotFlag(OBJECT_SELF,FALSE);
   DelayCommand(0.1,ApplyEffectToObject(DURATION_TYPE_PERMANENT,ePetr,OBJECT_SELF));
   DelayCommand(0.5,SetPlotFlag(OBJECT_SELF,TRUE));
  }
}
