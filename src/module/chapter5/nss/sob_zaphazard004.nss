//regularly casts "Negative Energy Burst"

void main()
{
 object oArea=GetArea(OBJECT_SELF);

 //Make it simple to activate or de-activate through scripting elsewhere
 if (GetLocalInt(OBJECT_SELF,"DEACTIVATE")==TRUE)
  return;

 /*if (GetLocalInt(oArea,"EVADEOFF")==TRUE)
  return;*/

 // Only active if PC is in area.
 if(GetArea(GetFirstPC()) != oArea)
  return;

 int nActive=GetLocalInt(OBJECT_SELF,"ACTIVATED");
 location lSelf=GetLocation(OBJECT_SELF);

 if (nActive==FALSE)
      {
       ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
       SetLocalInt(OBJECT_SELF,"ACTIVATED",TRUE);
      }

     else
      {
       ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
       SetLocalInt(OBJECT_SELF,"ACTIVATED",FALSE);
      }

 ActionCastSpellAtLocation(SPELL_NEGATIVE_ENERGY_BURST,lSelf,METAMAGIC_ANY,TRUE);
}
