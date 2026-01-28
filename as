import turtle
import random
import time
# Setup window and turtle
screen = turtle.Screen()
screen.setup(width=800, height=600)
t = turtle.Turtle()
t.color("blue")
t.speed(0)
# Boundary size
WIDTH = screen.window_width() // 2 - 20   # slightly inside edge
HEIGHT = screen.window_height() // 2 - 20
CENTER = (0, 0)
# Draw boundary box
t.penup()
t.goto(-WIDTH, -HEIGHT)
t.pendown()
t.goto(WIDTH, -HEIGHT)
t.goto(WIDTH, HEIGHT)
t.goto(-WIDTH, HEIGHT)
t.goto(-WIDTH, -HEIGHT)
t.penup()
# Move back to center
t.goto(CENTER)
t.pendown()
# Main loop
while True:
   angle = random.randint(0, 359)
   t.setheading(angle)
   start = time.time()
   # Move for 3 seconds
   while time.time() - start < 0.2:
       t.forward(5)
       x, y = t.position()
       # Bounce off boundary instead of crossing it
       if not (-WIDTH <= x <= WIDTH and -HEIGHT <= y <= HEIGHT):
           t.penup()
           t.goto(CENTER)
           t.pendown()
