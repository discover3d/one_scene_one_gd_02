extends Node2D

var points = [
	[Vector2(0,0), 0, Vector2(0,0), 50],
	[Vector2(-5,10), 22, Vector2(0,0), 45],
	[Vector2(-5,10), 20, Vector2(0,0), 40],
	[Vector2(-5,10), 17, Vector2(0,0), 35],
	[Vector2(-5,10), 15, Vector2(0,0), 30],
	[Vector2(-5,10), 12, Vector2(0,0), 25]
]

func _process(delta: float) -> void:
	for i in range(len(points)-1, -1, -1):
		if i == 0:
			points[i][2] = get_global_mouse_position()
		else:
			points[i][2] = (points[i][2]+points[i-1][2] + points[i][0])/2
			#points[i][2] = points[i-1][2] + points[i][0]
	for i in range(len(points)):
		if i == 0:
			pass
		else:
			if points[i][2].distance_to(points[i][0] + points[i-1][2]) > points[i][1]:
				var dir = (points[i][0] + points[i-1][2]).direction_to(points[i][2])
				var offest = dir * points[i][1]
				points[i][2] = points[i-1][2] +(points[i][0]) + offest
	#var x = Vector2(0,0)
	#var y = Vector2(1,1)
	#print(x.distance_to(y))
	queue_redraw()

func _draw() -> void:
	for point in points:
		draw_circle(point[2],point[3],Color.HOT_PINK)#自身节点的position加上自身参数的第一个Vector2
