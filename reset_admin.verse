using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }

reset_admin := class(creative_device):

    @editable
    ResetTrigger : trigger_device = trigger_device{}

    @editable
    TargetClass : class_designer_device = class_designer_device{}

    @editable
    ScoreManager : score_manager_device = score_manager_device{}

    @editable
    ClassSelector : class_and_team_selector_device = class_and_team_selector_device{}

    @editable
    Teleporter : teleporter_device = teleporter_device{}

    @editable
    HudMessage : hud_message_device = hud_message_device{}

    @editable
    PlayerMarker : player_marker_device = player_marker_device{}

    @editable
    MinimumScore : int = 25

    @editable
    MarkerDuration : float = 30.0

    var MarkerIds : [agent]int = map{}

    OnBegin<override>()<suspends> : void =
        ResetTrigger.TriggeredEvent.Subscribe(OnTriggered)

    OnTriggered(Instigator : ?agent) : void =
        var HasTargets : logic = false

        for (Player : TargetClass.GetClassMembers()):
            if (ScoreManager.GetCurrentScore(Player) < MinimumScore):
                set HasTargets = true
                spawn { ResetPlayer(Player) }

        if (HasTargets?):
            HudMessage.Show()

    ResetPlayer(Player : agent)<suspends> : void =
        ClassSelector.ChangeClass(Player)

        Sleep(0.5)
        Teleporter.Teleport(Player)

        var MarkerId : int = 1
        if (PreviousId := MarkerIds[Player]):
            set MarkerId = PreviousId + 1
        if (set MarkerIds[Player] = MarkerId) {}

        PlayerMarker.Attach(Player)
        Sleep(MarkerDuration)

        if (MarkerIds[Player] = MarkerId):
            PlayerMarker.Detach(Player)
