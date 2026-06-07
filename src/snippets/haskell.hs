-- Binary search tree
module BST where

data Tree a
    = Empty
    | Node {
        value :: a,
        left  :: Tree a,
        right :: Tree a
    }
    deriving (Show, Eq)

-- insert an element into the tree
insert :: Ord a => a -> Tree a -> Tree a
insert x Empty = Node x Empty Empty
insert x node@(Node v l r)
    | x < v     = node { left = insert x l }
    | x > v     = node { right = insert x r }
    | otherwise = node

-- in-order traversal
inorder :: Tree a -> [a]
inorder Empty       = []
inorder (Node v l r) = inorder l ++ [v] ++ inorder r
