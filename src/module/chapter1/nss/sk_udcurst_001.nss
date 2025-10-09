//Special User-Defined Event Script for Curst Guards
void main()
{
 int nUser = GetUserDefinedEventNumber();
 string sTag=GetStringRight(GetTag(OBJECT_SELF),3);
 object oAux=GetNearestObjectByTag("orbaux"+sTag);
 object oOrb=GetNearestObjectByTag("necorbplc"+sTag);
 object oGuard=OBJECT_SELF;

 if(nUser == EVENT_DAMAGED && GetIsObjectValid(oOrb)) // DAMAGED
   {
    AssignCommand(oAux,
     ActionCastSpellAtObject(SPELL_NEGATIVE_ENERGY_RAY,oGuard,METAMAGIC_NONE,TRUE));
    SpeakString("The orb glows more brightly as the guard's wounds heal. He must be drawing power from it.");
   }
   //else if(nUser == EVENT_HEARTBEAT ) //HEARTBEAT

   //else if(nUser == EVENT_PERCEIVE) // PERCEIVE

}
