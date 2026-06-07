type shape =
   | Circle of float
   | Rect   of float * float

let area = function
   | Circle r -> Float.pi *. r *. r
   | Rect (w, h) -> w *. h

module ShapePrinter = struct
   let print s =
      Printf.printf "Area: %.2f\n" (area s)
end

let () = List.iter ShapePrinter.print [Circle 3.0; Rect 4.0 5.0]
