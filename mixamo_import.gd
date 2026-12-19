@tool
extends EditorScenePostImport

var hip_path = "Armature/Skeleton3D:mixamorig_Hips"
var CoM_bones = ["Armature/Skeleton3D:mixamorig_Hips",
"Armature/Skeleton3D:mixamorig_Spine",
"Armature/Skeleton3D:mixamorig_Spine1",
"Armature/Skeleton3D:mixamorig_Spine2",
"Armature/Skeleton3D:mixamorig_Neck",
"Armature/Skeleton3D:mixamorig_Head"]

func _post_import(scene: Node) -> Object:
	var skeleton: Skeleton3D = scene.find_child("*Skeleton3D", true, false)
	skeleton.add_bone("Root")
	var root_bone := skeleton.find_bone("Root")
	var hips_bone := skeleton.find_bone("mixamorig_Hips")
	skeleton.set_bone_parent(hips_bone, root_bone)
	var player: AnimationPlayer = scene.find_child("AnimationPlayer", true, false)

	for anim_name in player.get_animation_list():
		var anim := player.get_animation(anim_name)
		var hip_id = anim.find_track(hip_path, Animation.TYPE_POSITION_3D)
		if hip_id == -1:
			print("Hip Position track not found for", anim_name)
			continue
			
		var root_id = anim.add_track(Animation.TYPE_POSITION_3D)
		anim.track_set_path(root_id, NodePath("Armature/Skeleton3D:Root"))
		
		for key in anim.track_get_key_count(hip_id):
			var time := anim.track_get_key_time(hip_id, key)
			var value: Vector3 = anim.track_get_key_value(hip_id, key)
			var root_pos = Vector3(value.x, value.y, 0)
			anim.position_track_insert_key(root_id, time, root_pos)
			anim.track_set_key_value(hip_id, key, value - root_pos)
			
	return scene
