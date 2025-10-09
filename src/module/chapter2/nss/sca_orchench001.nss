void main()
{
 object oDoor=OBJECT_SELF;
 object oGun=GetObjectByTag("gunkruzelle001");

 AssignCommand(oGun,ActionMoveToObject(oDoor));
 AssignCommand(oGun,ActionPlayAnimation(ANIMATION_FIREFORGET_STEAL));
 DelayCommand(3.0,SetLocked(oDoor,FALSE));
 DelayCommand(3.0,PlaySound("gui_picklockopen"));
 AssignCommand(oGun,DelayCommand(3.0,SpeakString("There. It is unlocked.")));
}
