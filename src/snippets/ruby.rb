class Greeter
   def initialize(name)
      @name = name
   end

   def method_missing(m, *args, &block)
      puts "#{@name} doesn't know how to #{m}"
   end

   def respond_to_missing?(m, include_all = false)
      true
   end
end

g = Greeter.new("Alice")
g.say_something
