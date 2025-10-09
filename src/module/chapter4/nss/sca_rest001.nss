#include "prc_inc_util"
#include "prc_inc_racial"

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
 effect eVis=EffectVisualEffect(VFX_IMP_SLEEP);
 //int nRest=GetLocalInt(OBJECT_SELF,"RESTDONE");
 int nRace=MyPRCGetRacialType(oPC);

 SpeakString("Very well, I and my allies will stand on guard to see you are not disturbed.");
 FadeToBlack(oPC,FADE_SPEED_SLOW);
 PRCForceRest(oPC);

 if (nRace != RACIAL_TYPE_ELF && nRace != RACIAL_TYPE_HALFELF)
  ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eVis,oPC,3.0);

 if (GetIsObjectValid(oAnimal))
      {
       PRCForceRest(oAnimal);
       ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eVis,oAnimal,3.0);
      }

     if (GetIsObjectValid(oFamiliar))
      {
       PRCForceRest(oFamiliar);
       ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eVis,oFamiliar,3.0);
      }

     if (GetIsObjectValid(oHenchman1))
      {
       PRCForceRest(oHenchman1);
       ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eVis,oHenchman1,3.0);
      }

     if (GetIsObjectValid(oHenchman2))
      {
       PRCForceRest(oHenchman2);
       ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eVis,oHenchman2,3.0);
      }

     if (GetIsObjectValid(oHenchman3))
      {
       PRCForceRest(oHenchman3);
       ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eVis,oHenchman3,3.0);
      }

     if (GetIsObjectValid(oHenchman4))
      {
       PRCForceRest(oHenchman4);
       ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eVis,oHenchman4,3.0);
      }

     if (GetIsObjectValid(oHenchman5))
      {
       PRCForceRest(oHenchman5);
       ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eVis,oHenchman5,3.0);
      }

     if (GetIsObjectValid(oHenchman6))
      {
       PRCForceRest(oHenchman6);
       ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eVis,oHenchman6,3.0);
      }

     if (GetIsObjectValid(oHenchman7))
      {
       PRCForceRest(oHenchman7);
       ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eVis,oHenchman7,3.0);
      }

 //SetLocalInt(OBJECT_SELF,"RESTDONE",nRest+1);
 DelayCommand(1.5,FadeFromBlack(oPC,FADE_SPEED_SLOW));
 DelayCommand(3.5,AssignCommand(oPC,SpeakString("You take advanatage of a rare opportunity to rest without fear of disturbance.")));
}
