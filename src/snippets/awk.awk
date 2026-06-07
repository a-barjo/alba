# Count word frequency: pattern matching + associative arrays
{
   for (i = 1; i <= NF; i++)
      count[tolower($i)]++
}
END {
   for (w in count)
      if (count[w] > 1)
         print w, count[w]
}
