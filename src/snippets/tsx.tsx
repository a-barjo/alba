import { useState } from "react";

interface Props<T> {
   items: T[];
   renderItem: (item: T) => React.ReactNode;
}

function List<T>({ items, renderItem }: Props<T>) {
   const [selected, setSelected] = useState<T | null>(null);
   return (
      <ul>
         {items.map((item, i) => (
            <li key={i} onClick={() => setSelected(item)}>
               {renderItem(item)}
            </li>
         ))}
      </ul>
   );
}
