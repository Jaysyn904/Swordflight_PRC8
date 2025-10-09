void main()
{
 int nEvent=GetUserDefinedEventNumber();
 location lSelf=GetLocation(OBJECT_SELF);
 effect eWall=ExtraordinaryEffect(EffectAreaOfEffect(AOE_PER_WALLFIRE,"ss_firewall001","ss_firewall002","****"));
 object oWall;
 int nCount=1;

 oWall=GetNearestObjectToLocation(OBJECT_TYPE_AREA_OF_EFFECT,lSelf,nCount);

 if (nEvent==100)
  {
   location lWallA=GetLocation(GetObjectByTag("wp_glabfire003"));
   location lWallB=GetLocation(GetObjectByTag("wp_glabfire004"));

   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWall,lWallA);
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eWall,lWallB);
   SetLocalInt(OBJECT_SELF,"ACTIVATED",TRUE);
  }

 if (nEvent==101)
  {
   while (nCount < 76)
    {
     if (GetAreaOfEffectCreator(oWall)==OBJECT_SELF)
      {
       DestroyObject(oWall);
      }

     nCount=nCount+1;
     oWall=GetNearestObjectToLocation(OBJECT_TYPE_AREA_OF_EFFECT,lSelf,nCount);
    }

   SetLocalInt(OBJECT_SELF,"ACTIVATED",FALSE);
  }
}
