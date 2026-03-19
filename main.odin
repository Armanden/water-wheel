package main

import rl "vendor:raylib"
import "core:math"

main :: proc() {
    rl.InitWindow(800, 600, "Water-Wheel")
    defer rl.CloseWindow()

    rl.SetTargetFPS(60)

	
	r: f32 = 50 
  	R: f32 = 100

    for !rl.WindowShouldClose() {
       
        rl.BeginDrawing()
        rl.ClearBackground(rl.BLACK)

//creating the box
		rl.DrawRectangle(250, 200, 300, 200, rl.GRAY)
		rl.DrawRectangle(252, 202, 296, 196, rl.BLACK)
//creating the pipes
		rl.DrawRectangle(200, 270, 150, 20, rl.BLUE)   // Left pipe
		rl.DrawRectangle(200, 330, 150, 20, rl.BLUE)   // Right pipe
		rl.DrawRectangle(200,300,150, 3, rl.GRAY)

//creating the water whell
		rl.DrawCircle(400,300,f32(r), rl.WHITE) //for now just to show outlines
		rl.DrawCircle(400,300,48, rl.BLACK) //

	
		cx: f32 = 400
		cy: f32 = 300
		
		R: f32 = 100
		half: f32 = R * 0.5
		
		angle: f32 = f32(rl.GetTime())
	
		
		for i in 0..<10 {
		    a := angle + f32(i) * (2 * math.PI / f32(10))
		
		    dx := math.cos(a)
		    dy := math.sin(a)
		
		    rl.DrawLine(
		        i32(cx - dx * half), i32(cy - dy * half),
		        i32(cx + dx * half), i32(cy + dy * half),
		        rl.WHITE,
		    )
		}

        rl.EndDrawing()
    }
}
