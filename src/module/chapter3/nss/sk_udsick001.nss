/*int StartingConditional()
{
 object oSelf=OBJECT_SELF;
 int nSick=GetLocalInt(oSelf,"DISEASED");
 effect eSelf=GetFirstEffect(oSelf);
 int nCheck=0;

 while (GetIsEffectValid(eSelf) && nCheck==0)
  {
   if (GetEffectType(eSelf)==EFFECT_TYPE_DISEASE)
    nCheck=1;

   eSelf=GetNextEffect(oSelf);
  }

 if (nCheck==1)
  return FALSE;

 if (nSick==FALSE)
  return FALSE;

 return TRUE;
}*/

//Inflicts disease on the NPC

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 object oSelf=OBJECT_SELF;
 effect eSick=EffectDisease(DISEASE_SOLDIER_SHAKES);
 effect eType=GetFirstEffect(oSelf);


 if(nUser == EVENT_HEARTBEAT ) //HEARTBEAT
  {
   if (GetLocalInt(oSelf,"DISEASED")==TRUE)
    return;

   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eSick,oSelf);

   while (GetIsEffectValid(eType))
    {
     if (GetEffectType(eType)==EFFECT_TYPE_DISEASE)
      {
       SetLocalInt(oSelf,"DISEASED",TRUE);
      }

     eType=GetNextEffect(oSelf);
    }
  }
}
