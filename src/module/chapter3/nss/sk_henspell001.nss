//Modified version of x2_hen_spell
//Henchmen: On Spell Cast At
//Altered procedures for raised henchman slightly

//#include "X0_INC_HENAI"
#include "x2_i0_spells"
#include "s_library002"

void main()
{
    object oCaster = GetLastSpellCaster();

    if(GetLastSpellHarmful())
    {

    // * GZ Oct 3, 2003
        // * Really, the engine should handle this, but hey, this world is not perfect...
        // * If I was hurt by my master or the creature hurting me has
        // * the same master
        // * Then clear any hostile feelings I have against them
        // * After all, we're all just trying to do our job here
        // * if we singe some eyebrow hair, oh well.
        object oMyMaster = GetMaster(OBJECT_SELF);
        if ((oMyMaster != OBJECT_INVALID) && (oMyMaster == oCaster || oMyMaster  == GetMaster(oCaster) ))
        {
            ClearPersonalReputation(oCaster, OBJECT_SELF);
            ClearAllActions(TRUE);
            DelayCommand(1.2, ActionDoCommand(HenchmenCombatRound(OBJECT_INVALID)));
            // Send the user-defined event as appropriate
            if(GetSpawnInCondition(NW_FLAG_SPELL_CAST_AT_EVENT))
            {
                SignalEvent(OBJECT_SELF, EventUserDefined(EVENT_SPELL_CAST_AT));
            }
            return;
        }


        SetCommandable(TRUE);
        int bAttack = TRUE;
        // * AOE Behavior

        if (MatchAreaOfEffectSpell(GetLastSpell()) == TRUE)
        {
             //* GZ 2003-Oct-02 : New AoE Behavior AI
            int nAI = (GetBestAOEBehavior(GetLastSpell()));
            switch (nAI)
            {
                case X2_SPELL_AOEBEHAVIOR_DISPEL_L:
                case X2_SPELL_AOEBEHAVIOR_DISPEL_N:
                case X2_SPELL_AOEBEHAVIOR_DISPEL_M:
                case X2_SPELL_AOEBEHAVIOR_DISPEL_G:
                case X2_SPELL_AOEBEHAVIOR_DISPEL_C:
                        bAttack = FALSE;
                        ActionCastSpellAtLocation(nAI, GetLocation(OBJECT_SELF));
                        ActionDoCommand(SetCommandable(TRUE));
                        SetCommandable(FALSE);
                        break;


                case X2_SPELL_AOEBEHAVIOR_FLEE:
                         ClearActions(CLEAR_NW_C2_DEFAULTB_GUSTWIND);
                         ActionForceMoveToObject(oCaster, TRUE, 2.0);
                         ActionMoveToObject(GetMaster(), TRUE, 1.1);
                            DelayCommand(1.2, ActionDoCommand(HenchmenCombatRound(OBJECT_INVALID)));
                         bAttack = FALSE;
                         break;

                case X2_SPELL_AOEBEHAVIOR_IGNORE:
                         // well ... nothing
                        break;

                case X2_SPELL_AOEBEHAVIOR_GUST:
                        ActionCastSpellAtLocation(SPELL_GUST_OF_WIND, GetLocation(OBJECT_SELF));
                        ActionDoCommand(SetCommandable(TRUE));
                        SetCommandable(FALSE);
                         bAttack = FALSE;
                        break;
                }

        }

        if(
         (!GetIsObjectValid(GetAttackTarget()) &&
         !GetIsObjectValid(GetAttemptedSpellTarget()) &&
         !GetIsObjectValid(GetAttemptedAttackTarget()) &&
         !GetIsObjectValid(GetNearestCreature(CREATURE_TYPE_REPUTATION, REPUTATION_TYPE_ENEMY, OBJECT_SELF, 1, CREATURE_TYPE_PERCEPTION, PERCEPTION_SEEN)) &&
         !GetIsFriend(oCaster)) && bAttack
        )
        {
            SetCommandable(TRUE);
            //Shout Attack my target, only works with the On Spawn In setup
            SpeakString("NW_ATTACK_MY_TARGET", TALKVOLUME_SILENT_TALK);
            //Shout that I was attacked
            SpeakString("NW_I_WAS_ATTACKED", TALKVOLUME_SILENT_TALK);
            HenchmenCombatRound(oCaster);
        }
    }

    else if(GetLastSpell() == SPELL_RAISE_DEAD || GetLastSpell()  == SPELL_RESURRECTION)
    {

     if (GetLocalInt(OBJECT_SELF,"NORAISE")==TRUE)
      {
       FloatingTextStringOnCreature("Raising does not work in this case.",oCaster);
       return;
      }


       //restore merchant faction to neutral?
       //SetStandardFactionReputation(STANDARD_FACTION_MERCHANT, 100, oCaster);

       ClearPersonalReputation(oCaster, OBJECT_SELF);
       AssignCommand(OBJECT_SELF, SurrenderToEnemies());
        object oHench = OBJECT_SELF;
        AssignCommand(oHench, ClearAllActions(TRUE));
        string sFile = GetDialogFileToUse(oCaster);

        //*Customized
        string sTag=GetTag(OBJECT_SELF);

        // * reset henchmen attack state - Oct 28 (BK)
        SetAssociateState(NW_ASC_MODE_DEFEND_MASTER, FALSE, oHench);
        SetAssociateState(NW_ASC_MODE_STAND_GROUND, FALSE, oHench);

         // Feb 11, 2004 - Jon: Don't fire the HireHenchman function if the
         // henchman is already oCaster's associate. Fixes a silly little problem
         // that occured when you try to raise a henchman who wasn't actually dead.

         // Add GetPlayerHasHired(GetPCSpeaker()))in case raising potential henchman before first hiring

         //*Customized
        if(GetMaster(oHench)!=oCaster && GetPlayerHasHired(oCaster,oHench))
         {
          HireHench(oCaster, oHench, TRUE);

          if (sTag=="zarala001")
           {
            SpeakString("Thanks for raising me. I thought that I had met my doom.");
           }

          else if (sTag=="quord001")
           {
            SpeakString("Been a while since I've needed a raising. I must be slipping.");
           }

          else if (sTag=="jalkesi001")
           {
            SpeakString("I return so that these snakes cannot boast of victory over me.");
           }

          else if (sTag=="korzob001")
           {
            SpeakString("Even death cannot restrain my ferocity!");
           }

          else if (sTag=="nierva001")
           {
            SpeakString("Ilmater has permitted my return. It seems my penance is not yet done.");
           }

          else if (sTag=="garad001")
           {
            SpeakString("I shall not fall so easily.");
           }

          else if (sTag=="broadfoot001")
           {
            SpeakString("Well, I'm back.");
           }

          else if (sTag=="broadfoot002")
           {
            SpeakString("That was a nasty hit...thanks for making sure it didn't take me out for good.");
           }

          else if (sTag=="golemdf002")
           {
            SpeakString("While not technically dead, since it was not truly alive to begin with, the golem still somehow absorbs energies from this spell that restore it to functionality.");
           }

          else
           {
            SpeakString("That was a nasty blow...but I'm back now.");
           }
         }
     }

}
