void main()
{
 string sChair=GetLocalString(OBJECT_SELF,"MYCHAIR");
 object oChair=GetNearestObjectByTag(sChair);
 ActionSit(oChair);
}
