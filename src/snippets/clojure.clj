(ns myapp.core
  (:require [clojure.string :as str]))

(defn greet [name]
  (str "Hello, " name "!"))

(println (greet "world"))

(defn fac [n]
  (if (<= n 1)
    1
    (* n (fac (dec n)))))

(map inc [1 2 3])
