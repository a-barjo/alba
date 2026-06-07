trait Speak {
   fn greet(&self) -> String;
}

enum Name { Known(String), Unknown }

impl Speak for Name {
   fn greet(&self) -> String {
      match self {
         Name::Known(n) => format!("Hello, {}!", n),
         Name::Unknown  => "Hello, stranger!".into(),
      }
   }
}

fn main() -> Result<(), Box<dyn std::error::Error>> {
   let n = Name::Known("Alice".into());
   println!("{}", n.greet());
   Ok(())
}
