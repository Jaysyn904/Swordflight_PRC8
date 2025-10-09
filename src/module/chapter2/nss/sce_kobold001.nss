void main()
{
 SpeakString("Yip! Needs to get home.");
 string sTag=GetLocalString(OBJECT_SELF,"MYDEST");
 ActionMoveToObject(GetObjectByTag(sTag),TRUE);
 DestroyObject(OBJECT_SELF,5.0);
}
