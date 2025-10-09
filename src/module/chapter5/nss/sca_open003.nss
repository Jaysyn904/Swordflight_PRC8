void main()
{
 object oZar=GetObjectByTag("zarala001");
 object oSelf=OBJECT_SELF;
 string sTag=GetTag(oSelf);
 string sID=GetStringRight(sTag,3);
 object oDoor=GetObjectByTag("dr_clrquest"+sID);


 AssignCommand(oZar,ActionCastFakeSpellAtObject(SPELL_CURE_MINOR_WOUNDS,oSelf));
 SetLocked(oDoor,FALSE);
 PlaySound("gui_picklockopen");
 SpeakString("The door is unlocked.");
 SetLocalInt(oSelf,"PCTALK",3);
}
