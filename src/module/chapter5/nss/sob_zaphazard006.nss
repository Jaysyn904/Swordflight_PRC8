//regularly casts "Isaac's Greater Missile Storm"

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
 float fSize=GetLocalFloat(OBJECT_SELF,"MYSPHERE");
 //float fSize=15.0;
 object oTarget=GetFirstObjectInShape(SHAPE_SPHERE, fSize, lSelf);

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

 while(GetIsObjectValid(oTarget))
  {
   if (GetObjectType(oTarget)==OBJECT_TYPE_CREATURE && GetIsEnemy(oTarget))
    {
     ActionCastSpellAtObject(SPELL_ISAACS_GREATER_MISSILE_STORM,oTarget,METAMAGIC_ANY,TRUE);
    }

   oTarget=GetNextObjectInShape(SHAPE_SPHERE, fSize, GetLocation(OBJECT_SELF));
  }
}
