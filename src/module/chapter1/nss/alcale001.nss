//Drunkenness Script (Ale or Beer)

#include "x2_inc_switches"
#include "s_library001"
#include "prc_inc_racial"	

void main()
{
 int nEvent =GetUserDefinedItemEventNumber();
 object oPC;
 object oItem;

 if (nEvent ==  X2_ITEM_EVENT_ACTIVATE)
 {
  oPC   = GetItemActivator();
  oItem = GetItemActivated();
  float fAlc=GetLocalFloat(GetModule(),"ALCOHOL")+2.75;
  float fCon=IntToFloat(GetAbilityScore(oPC,ABILITY_CONSTITUTION));
  int nDC=FloatToInt(fAlc);

  AssignCommand(oPC,ActionSpeakString("*glug...glug*"));
  //AssignCommand(oPC,ActionPlayAnimation(ANIMATION_FIREFORGET_DRINK));

  if (fAlc > fCon)
  {
   int nSave=FortitudeSave(oPC,nDC,SAVING_THROW_TYPE_POISON);

   switch (nSave)
    {
     case 0:
     Intoxicate(oPC);
     break;

     case 1:
     FloatingTextStringOnCreature("You hold your liqour well.",oPC);
     GiveXPToCreature(oPC,1);
     break;

     case 2:
     FloatingTextStringOnCreature("Your immunity to poison helps you hold your liquor.",oPC);
     break;
    }
  }

  SetLocalFloat(GetModule(),"ALCOHOL",fAlc);
 }
}
