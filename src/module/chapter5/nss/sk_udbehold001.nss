//User-Defined Event for Beholder

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
void main()
{
 int nUser = GetUserDefinedEventNumber();
 int nRndA=Random(10)+1;
 object oPC=GetFirstPC();

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
 {
  int nRndB;
  int nSaveW=GetWillSavingThrow(oPC);
  int nSaveF=GetFortitudeSavingThrow(oPC);
  int nSave=nSaveW+nSaveF;

  if (nSave < 30)
   nRndB=Random(3)+1;

  else if (nSave < 40)
   nRndB=Random(5)+2;

  else if (nSave < 50)
   nRndB=Random(7)+3;

  else
   nRndB=Random(9)+4;

  effect eCha=EffectAbilityIncrease(ABILITY_CHARISMA,nRndB);
  object oBand=GetItemInSlot(INVENTORY_SLOT_BELT,OBJECT_SELF);

  ApplyEffectToObject(DURATION_TYPE_PERMANENT,eCha,OBJECT_SELF);

  if (nRndA > 7)
   {
    SetDroppableFlag(oBand,TRUE);
   }
 }
}
