void main()
{
 object oSelf=OBJECT_SELF;
 int nCount=GetLocalInt(GetArea(oSelf),"SEARCHCOUNT");

 SetLocalInt(oSelf,"SEARCHDONE",TRUE);
 SetLocalInt(GetArea(oSelf),"SEARCHCOUNT",nCount+1);
}
