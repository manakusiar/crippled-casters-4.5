extends CanvasLayer

@export_subgroup("Nodes")
@export var anim_player: AnimationPlayer

# Variables
var current_scene_path: String
const scenes = {
	"title_screen": "res://components/levels/maps/title_screen/title_screen.tscn",
	"player_join": "res://components/levels/maps/player_join/player_join.tscn",
	"main": "res://components/levels/maps/main/main_game.tscn"
}

const worlds = {
	"01": "res://components/levels/maps/main/worlds/world_0_1/world_0_1.tscn"
}

# Engine Callback
func _ready() -> void:
	fade_in()

# Main functions
func switch_to_scene(scene_name: String):
	var scene_path = scenes[scene_name]
	current_scene_path = scene_path
	
	anim_player.play("fade_out")
	
	await anim_player.animation_finished
	
	var error = get_tree().change_scene_to_file(scene_path)
	if error != OK:
		print("Error changing scene to: ", scene_name)
		return
	anim_player.play("fade_in")

func switch_world(world_name: String) -> void:
	var world_path = worlds[world_name]
	if current_scene_path != scenes["main"]: switch_to_scene("main")
	anim_player.play("fade_out")
	
	await anim_player.animation_finished
	
	var root_scene = get_tree().current_scene
	if root_scene == null: return
	
	var level_container = root_scene.get_node("LevelContainer")
	
	# Remove old level
	var levels = level_container.get_children()
	for level in levels:
		level.queue_free()
	
	# Load new level
	var new_world = load(world_path)
	var world_instance = new_world.instantiate()
	level_container.add_child(world_instance)
	
	anim_player.play("fade_in")

# Switch Animations
func fade_in() -> void:
	anim_player.play("fade_in")
func fade_out() -> void:
	anim_player.play("fade_out")
