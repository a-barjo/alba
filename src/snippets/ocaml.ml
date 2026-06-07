(* OCaml example *)
type 'a tree =
  | Leaf of 'a
  | Node of 'a tree * 'a tree

let rec map f = function
  | Leaf x -> Leaf (f x)
  | Node (l, r) -> Node (map f l, map f r)

let () =
  let t = Node (Leaf 1, Leaf 2) in
  let t' = map (fun x -> x + 1) t in
  print_endline "done"
