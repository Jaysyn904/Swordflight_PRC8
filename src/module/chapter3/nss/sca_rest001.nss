#include "prc_inc_util"

void main()
{
 object oPC=GetPCSpeaker();
 object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION,oPC);
 object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR,oPC);
 object oHenchman1=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,1);
 object oHenchman2=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,2);
 object oHenchman3=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,3);
 object oHenchman4=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,4);
 object oHenchman5=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,5);
 object oHenchman6=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,6);
 object oHenchman7=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,7);

 FadeToBlack(oPC,FADE_SPEED_SLOW);
 PRCForceRest(oPC);

 if (GetIsObjectValid(oAnimal))
      {
       PRCForceRest(oAnimal);
      }

     if (GetIsObjectValid(oFamiliar))
      {
       PRCForceRest(oFamiliar);
      }

     if (GetIsObjectValid(oHenchman1))
      {
       PRCForceRest(oHenchman1);
      }

     if (GetIsObjectValid(oHenchman2))
      {
       PRCForceRest(oHenchman2);
      }

     if (GetIsObjectValid(oHenchman3))
      {
       PRCForceRest(oHenchman3);
      }

     if (GetIsObjectValid(oHenchman4))
      {
       PRCForceRest(oHenchman4);
      }

     if (GetIsObjectValid(oHenchman5))
      {
       PRCForceRest(oHenchman5);
      }

     if (GetIsObjectValid(oHenchman6))
      {
       PRCForceRest(oHenchman6);
      }

     if (GetIsObjectValid(oHenchman7))
      {
       PRCForceRest(oHenchman7);
      }

 DelayCommand(2.5,FadeFromBlack(oPC,FADE_SPEED_SLOW));
 DelayCommand(3.5,FloatingTextStringOnCreature("You rest here for some hours.",oPC));
 SetTime(GetTimeHour()+8,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
 SetLocalFloat(GetModule(),"ALCOHOL",0.0);
}
