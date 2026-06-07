enum Shape:
   case Circle(r: Double)
   case Rect(w: Double, h: Double)

def area(s: Shape): Double = s match
   case Shape.Circle(r)   => math.Pi * r * r
   case Shape.Rect(w, h)  => w * h

val shapes = for
   r <- List(1.0, 2.0)
   s <- List(Shape.Circle(r))
yield area(s)

@main def run() = shapes.foreach(println)
