void main()
{
 object oPC=GetFirstPC();
 object oKrak=GetObjectByTag("krakach001");
 int nDone=GetLocalInt(oKrak,"DONECOUNT")+1;
 string sIDA=GetTag(GetArea(oKrak));
 string sIDB=GetTag(GetArea(oPC));

 if (nDone==3)
  return;

 if (nDone==1)
  {
   SetLocalInt(oKrak,"DONECOUNT",nDone);
   DelayCommand(45.0,ExecuteScript("sk_udkrak002",oKrak));
  }

 else if (nDone==2 && sIDA==sIDB && !GetIsDead(oPC))
  {
   SignalEvent(oKrak,EventUserDefined(100));
   SetLocalInt(oKrak,"DONECOUNT",nDone);
  }

 else
  {
   DelayCommand(15.0,ExecuteScript("sk_udkrak002",oKrak));
  }
}
