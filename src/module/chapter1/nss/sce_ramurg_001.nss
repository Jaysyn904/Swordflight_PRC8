void main()
{
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 object oCoffin=GetNearestObjectByTag("ramurgcoffin001");

 if (nTalk >= 1)
  {
   AssignCommand(OBJECT_SELF,ActionMoveToObject(oCoffin));
   SpeakString("Ramurg returns to his sarcophagus");
   DestroyObject(OBJECT_SELF,2.0);
  }
}
