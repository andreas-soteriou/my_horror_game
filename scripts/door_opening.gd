class_name  DoorOpening extends DoorState

func enter() -> void:
    door.open_door_animation()
    print("[DoorOpeningState]: Entered")
func exited() -> void:
    print("[DoorOpeningState]: Exited")

func on_animation_finished(anim_name: String) -> void:
    print("?")
    if anim_name == "door_open":
        state_machine.transition("door_open")

func get_state_name() -> String:
    return "door_opening"