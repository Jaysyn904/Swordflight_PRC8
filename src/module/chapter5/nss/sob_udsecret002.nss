//Slightly modified version of:
//x2_ud_secretdoor (XP2 Campaign Secret Door Trigger that goes in the OnUserDefined slot).
//Changes blueprint of door to be created to custom door in module.
//Further modified for trapdoors: alters system for determining destination.

void main()
{
    string  sTag   = GetTag(OBJECT_SELF);
    int     nEvent = GetUserDefinedEventNumber();
    int nDifficulty = GetWillSavingThrow(OBJECT_SELF);
    object oPC = GetLocalObject(OBJECT_SELF,"PCUSE");

    if(nEvent == 101) // reveal door
    {

        int nDoOnce = GetLocalInt(OBJECT_SELF, "X2_L_DOOR_DO_CREATE_ONCE");
        if(nDoOnce == 1)
        {
            return;
        }
        else
        {
            SetLocalInt(OBJECT_SELF, "X2_L_DOOR_DO_CREATE_ONCE", 1);
        }


        location locLoc = GetLocation (OBJECT_SELF);
        object oidDoor;
        oidDoor = CreateObject(OBJECT_TYPE_PLACEABLE,"secretdoor002",locLoc,TRUE);         // yes we found it, now create the appropriate door
        if (GetLocalInt(GetModule(),"X2_SWITCH_DISABLE_SECRET_DOOR_FLASH") == FALSE)
        {
            // flash secret door if not disabled
            effect eVis = EffectVisualEffect(VFX_DUR_GLOW_LIGHT_GREEN);
            ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eVis,oidDoor,10.0f);
        }

        string sNote="note_"+sTag;
        object oNote=GetObjectByTag(sNote);
        if (GetIsObjectValid(oNote))
         SetMapPinEnabled(oNote,1);

        SetLocalObject(oidDoor, "SECRET_TRIGGER", OBJECT_SELF);

        /*int nLen = GetStringLength(sTag);
        string sNewTag = GetStringLeft(sTag, nLen - 1);
        if(GetStringRight(sTag, 1) == "a")
        {
            SetLocalString( oidDoor, "Destination" , sNewTag + "b" );
        }
        else
        {
            SetLocalString( oidDoor, "Destination" , sNewTag + "a" );
        }*/

        AssignCommand(oidDoor, PlayAnimation(ANIMATION_PLACEABLE_OPEN));
        SetLocalInt(oidDoor,"IS_OPEN",TRUE);
        GiveXPToCreature(oPC,(nDifficulty/3));

        SetLocalInt(OBJECT_SELF,"D_"+sTag,1);
        SetPlotFlag(oidDoor,1);
        SetLocalObject(OBJECT_SELF,"Door",oidDoor);
    }
}
