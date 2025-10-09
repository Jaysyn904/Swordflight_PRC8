void main()
{
 object oEnter=GetEnteringObject();
 string sArea=GetLocalString(OBJECT_SELF,"MYAREA");
 object oArea=GetObjectByTag(sArea);
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 object oZapper=GetObjectByTag("pl_zapball"+sID);
 int nField=GetLocalInt(oArea,"INFIELD"+sID);
 //int nActive=GetLocalInt(oZapper,"ACTIVE");

 if (GetObjectType(oEnter) != OBJECT_TYPE_CREATURE)
  return;

 if (GetFactionEqual(oEnter,OBJECT_SELF))
  return;

 //if (nActive==FALSE)
  //return;

 if (nField < 1)
  {
   DelayCommand(1.0,ExecuteScript("st_trapmsl006",oZapper));
  }

 SetLocalInt(oArea,"INFIELD"+sID,nField+1);
}
