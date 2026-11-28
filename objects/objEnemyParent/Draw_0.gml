

if global.developerModeActive == true
{
	draw_set_font(fontArial28)
	draw_text(x-50, bbox_top-200, "hp = " +string(hp))
	draw_text(x-50, bbox_top-170, "state = " +string(state))	
	draw_text(x-50, bbox_top-140, "xsp = " +string(xsp))	
	draw_text(x-50, bbox_top-110, "ysp = " +string(ysp))
	draw_text(x-50, bbox_top-80, "freeze frames = " +string(freezeFrames))	
	draw_text(x-50, bbox_top-50, "edge detected = " +string(scrEdgeDetection()))	
}

if freezeFrames > 0 {
	shader_set(shaderHitstun);
}

draw_self()

shader_reset();