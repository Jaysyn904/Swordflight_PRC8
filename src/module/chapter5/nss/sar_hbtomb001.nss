void main()
{
 object oArea=OBJECT_SELF;
 int nHere=GetLocalInt(oArea,"PCHERE");
 int nCount=GetLocalInt(oArea,"LEVERCOUNT")+1;
 object oLeverA1=GetObjectByTag("pl_tombblvr101");
 object oLeverA2=GetObjectByTag("pl_tombblvr102");
 object oLeverA3=GetObjectByTag("pl_tombblvr103");
 object oLeverA4=GetObjectByTag("pl_tombblvr104");
 object oLightA=GetObjectByTag("pl_tombblight101");
 object oLeverB1=GetObjectByTag("pl_tombblvr201");
 object oLeverB2=GetObjectByTag("pl_tombblvr202");
 object oLeverB3=GetObjectByTag("pl_tombblvr203");
 object oLeverB4=GetObjectByTag("pl_tombblvr204");
 object oLightB=GetObjectByTag("pl_tombblight102");
 object oLeverC1=GetObjectByTag("pl_tombblvr301");
 object oLeverC2=GetObjectByTag("pl_tombblvr302");
 object oLeverC3=GetObjectByTag("pl_tombblvr303");
 object oLeverC4=GetObjectByTag("pl_tombblvr304");
 object oLightC=GetObjectByTag("pl_tombblight103");
 object oLeverD1=GetObjectByTag("pl_tombblvr401");
 object oLeverD2=GetObjectByTag("pl_tombblvr402");
 object oLeverD3=GetObjectByTag("pl_tombblvr403");
 object oLeverD4=GetObjectByTag("pl_tombblvr404");
 object oLightD=GetObjectByTag("pl_tombblight104");

 if (nHere==FALSE)
  return;

 if (nCount==1)
  {
   DestroyObject(oLightA);
   SetLocalInt(oLeverA1,"ACTIVE",TRUE);
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",GetLocation(oLeverA1),TRUE,"pl_tombblight101");
   SetLocalInt(oLeverA2,"ACTIVE",FALSE);
   SetLocalInt(oLeverA3,"ACTIVE",FALSE);
   SetLocalInt(oLeverA4,"ACTIVE",FALSE);

   DestroyObject(oLightB);
   SetLocalInt(oLeverB1,"ACTIVE",TRUE);
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",GetLocation(oLeverB1),TRUE,"pl_tombblight102");
   SetLocalInt(oLeverB2,"ACTIVE",FALSE);
   SetLocalInt(oLeverB3,"ACTIVE",FALSE);
   SetLocalInt(oLeverB4,"ACTIVE",FALSE);

   DestroyObject(oLightC);
   SetLocalInt(oLeverC1,"ACTIVE",TRUE);
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",GetLocation(oLeverC1),TRUE,"pl_tombblight103");
   SetLocalInt(oLeverC2,"ACTIVE",FALSE);
   SetLocalInt(oLeverC3,"ACTIVE",FALSE);
   SetLocalInt(oLeverC4,"ACTIVE",FALSE);

   DestroyObject(oLightD);
   SetLocalInt(oLeverD1,"ACTIVE",TRUE);
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",GetLocation(oLeverD1),TRUE,"pl_tombblight104");
   SetLocalInt(oLeverD2,"ACTIVE",FALSE);
   SetLocalInt(oLeverD3,"ACTIVE",FALSE);
   SetLocalInt(oLeverD4,"ACTIVE",FALSE);

   SetLocalInt(oArea,"LEVERCOUNT",nCount);
  }

 else if (nCount==2)
  {
   DestroyObject(oLightA);
   SetLocalInt(oLeverA2,"ACTIVE",TRUE);
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",GetLocation(oLeverA2),TRUE,"pl_tombblight101");
   SetLocalInt(oLeverA1,"ACTIVE",FALSE);
   SetLocalInt(oLeverA3,"ACTIVE",FALSE);
   SetLocalInt(oLeverA4,"ACTIVE",FALSE);

   DestroyObject(oLightB);
   SetLocalInt(oLeverB2,"ACTIVE",TRUE);
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",GetLocation(oLeverB2),TRUE,"pl_tombblight102");
   SetLocalInt(oLeverB1,"ACTIVE",FALSE);
   SetLocalInt(oLeverB3,"ACTIVE",FALSE);
   SetLocalInt(oLeverB4,"ACTIVE",FALSE);

   DestroyObject(oLightC);
   SetLocalInt(oLeverC2,"ACTIVE",TRUE);
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",GetLocation(oLeverC2),TRUE,"pl_tombblight103");
   SetLocalInt(oLeverC1,"ACTIVE",FALSE);
   SetLocalInt(oLeverC3,"ACTIVE",FALSE);
   SetLocalInt(oLeverC4,"ACTIVE",FALSE);

   DestroyObject(oLightD);
   SetLocalInt(oLeverD2,"ACTIVE",TRUE);
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",GetLocation(oLeverD2),TRUE,"pl_tombblight104");
   SetLocalInt(oLeverD1,"ACTIVE",FALSE);
   SetLocalInt(oLeverD3,"ACTIVE",FALSE);
   SetLocalInt(oLeverD4,"ACTIVE",FALSE);

   SetLocalInt(oArea,"LEVERCOUNT",nCount);
  }

 else if (nCount==3)
  {
   DestroyObject(oLightA);
   SetLocalInt(oLeverA3,"ACTIVE",TRUE);
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",GetLocation(oLeverA3),TRUE,"pl_tombblight101");
   SetLocalInt(oLeverA1,"ACTIVE",FALSE);
   SetLocalInt(oLeverA2,"ACTIVE",FALSE);
   SetLocalInt(oLeverA4,"ACTIVE",FALSE);

   DestroyObject(oLightB);
   SetLocalInt(oLeverB3,"ACTIVE",TRUE);
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",GetLocation(oLeverB3),TRUE,"pl_tombblight102");
   SetLocalInt(oLeverB2,"ACTIVE",FALSE);
   SetLocalInt(oLeverB1,"ACTIVE",FALSE);
   SetLocalInt(oLeverB4,"ACTIVE",FALSE);

   DestroyObject(oLightC);
   SetLocalInt(oLeverC3,"ACTIVE",TRUE);
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",GetLocation(oLeverC3),TRUE,"pl_tombblight103");
   SetLocalInt(oLeverC2,"ACTIVE",FALSE);
   SetLocalInt(oLeverC1,"ACTIVE",FALSE);
   SetLocalInt(oLeverC4,"ACTIVE",FALSE);

   DestroyObject(oLightD);
   SetLocalInt(oLeverD3,"ACTIVE",TRUE);
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",GetLocation(oLeverD3),TRUE,"pl_tombblight104");
   SetLocalInt(oLeverD2,"ACTIVE",FALSE);
   SetLocalInt(oLeverD1,"ACTIVE",FALSE);
   SetLocalInt(oLeverD4,"ACTIVE",FALSE);

   SetLocalInt(oArea,"LEVERCOUNT",nCount);
  }

 else if (nCount==4)
  {
   DestroyObject(oLightA);
   SetLocalInt(oLeverA4,"ACTIVE",TRUE);
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",GetLocation(oLeverA4),TRUE,"pl_tombblight101");
   SetLocalInt(oLeverA1,"ACTIVE",FALSE);
   SetLocalInt(oLeverA2,"ACTIVE",FALSE);
   SetLocalInt(oLeverA3,"ACTIVE",FALSE);

   DestroyObject(oLightB);
   SetLocalInt(oLeverB4,"ACTIVE",TRUE);
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",GetLocation(oLeverB4),TRUE,"pl_tombblight102");
   SetLocalInt(oLeverB2,"ACTIVE",FALSE);
   SetLocalInt(oLeverB3,"ACTIVE",FALSE);
   SetLocalInt(oLeverB1,"ACTIVE",FALSE);

   DestroyObject(oLightC);
   SetLocalInt(oLeverC4,"ACTIVE",TRUE);
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",GetLocation(oLeverC4),TRUE,"pl_tombblight103");
   SetLocalInt(oLeverC2,"ACTIVE",FALSE);
   SetLocalInt(oLeverC3,"ACTIVE",FALSE);
   SetLocalInt(oLeverC1,"ACTIVE",FALSE);

   DestroyObject(oLightD);
   SetLocalInt(oLeverD4,"ACTIVE",TRUE);
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",GetLocation(oLeverD4),TRUE,"pl_tombblight104");
   SetLocalInt(oLeverD2,"ACTIVE",FALSE);
   SetLocalInt(oLeverD3,"ACTIVE",FALSE);
   SetLocalInt(oLeverD1,"ACTIVE",FALSE);

   SetLocalInt(oArea,"LEVERCOUNT",0);
  }


}
