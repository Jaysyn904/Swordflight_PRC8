#include "x0_i0_spells"

void main()
{
 object oPC=GetEnteringObject();
 object oArea=GetObjectByTag("ar_sharpwood002");//OBJECT_SELF;
 object oPort=GetObjectByTag("pl_vehllvr005");
 int nPort=GetLocalInt(oPort,"PORTAL");
 int nDoneB=GetLocalInt(oPort,"ONCEDONE2");
 int nAlign=GetAlignmentGoodEvil(oPC);

 if (!GetIsPC(oPC))
  return;

 if (nPort==TRUE)
  {
   if (nDoneB==FALSE)
    {
     if (nAlign==ALIGNMENT_GOOD)
      AdjustAlignment(oPC,ALIGNMENT_EVIL,3);

     else if (nAlign==ALIGNMENT_NEUTRAL)
       AdjustAlignment(oPC,ALIGNMENT_EVIL,2);

     else
      AdjustAlignment(oPC,ALIGNMENT_EVIL,1);

    DelayCommand(4.0,FloatingTextStringOnCreature("You irresponsibly left a portal to the Abyss open when you had the power to close it.",oPC));
    SetLocalInt(oPort,"ONCEDONE2",TRUE);
   }

   //else
   // AdjustAlignment(oPC,ALIGNMENT_EVIL,1);

   //DelayCommand(4.0,FloatingTextStringOnCreature("You irresponsibly left a portal to the Abyss open when you had the power to close it.",oPC));
  }
}
