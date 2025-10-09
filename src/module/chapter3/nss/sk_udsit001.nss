//Has creature sit in nearest chair as a Postspawn event
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 string sChair=GetLocalString(OBJECT_SELF,"MYCHAIR");
 object oChair=GetNearestObjectByTag(sChair);

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN && GetIsObjectValid(oChair))
  {
   ActionSit(oChair);
  }
}
