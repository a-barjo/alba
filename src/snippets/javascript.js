const user = { name: "Alice", address: { city: "Paris" } };
const city = user.address?.city ?? "unknown";

const greet = ({ name, ...rest }) =>
   `Hello ${name}, from ${rest.address?.city ?? "somewhere"}`;

console.log(greet(user));
