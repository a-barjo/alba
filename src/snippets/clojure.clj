;; immutable data structures, functional composition, threading macros
(def data [{:name "Alice" :age 30}
           {:name "Bob"   :age 25}
           {:name "Eve"   :age 35}])

(->> data
     (filter #(> (:age %) 28))
     (map :name)
     (sort)
     (clojure.string/join ", ")
     (println "Guests over 28:"))
