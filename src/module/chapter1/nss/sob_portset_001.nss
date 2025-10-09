//Random Portal Setup

void main()
{
 object oPortalA=GetNearestObjectByTag("ruinportal001");
 object oPortalB=GetNearestObjectByTag("ruinportal002");

 if (GetLocalInt(OBJECT_SELF,"ONCEDONE")==FALSE)
  {
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   switch (d2())
    {
     case 1:
     SetLocalInt(GetArea(OBJECT_SELF),"PORTAL",1);
     CreateObject(OBJECT_TYPE_PLACEABLE,"plc_solwhite",GetLocation(oPortalB));
     break;

     case 2:
     SetLocalInt(GetArea(OBJECT_SELF),"PORTAL",2);
     CreateObject(OBJECT_TYPE_PLACEABLE,"plc_solwhite",GetLocation(oPortalA));
     break;
    }
  }
}
