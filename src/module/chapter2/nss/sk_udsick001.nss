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
