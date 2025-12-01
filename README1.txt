UPGMA distance method (Unweighted Pair Group with Arithmetic Mean) README.txt 1st Draft

Things you need:
a. Monitoring for how many clusters remain
b. function to slowly create the newick format
c. repeated division


General idea + brainstorming

In the matrix,
merge both rows (j) and columns (i) as keys, and the p value as the value, load into an array. NR>1 && if cell empty, skip the combination.
search the values for the minimum, those two keys are now a cluster. value must not be 0. add to array, for every key there is, remove it from the array.
to find the distance of the cluster to other leaves, or sequences, find difference(cluster, leaf). perform division with values of (key1, leaf), and (key2, leaf). branching distance is the value/2.
repeat until no clusters remain (how to monitor this with the array?) #maybe not the easiest way, but probably the fastest.
how to format cluster distance + branching distance? create an array storing both information?
for simplicity create newick format later.
how to output results? or output a matrix and keep passing it until nothing remains? must repeatedly "expand and contract" matrix if going to reuse it.
could mimic how things are compressed? or temporarily append something to pattern space, use sed?


output format is with iterative file passing, create a subshell in bash that loops the execution of the awk script until the matrix it outputs is empty or something.
a. Bash calls upgma.awk script with current matrix file
b. awk finds nearest pair, merges, prints new smaller matrix
c. bash replaces the old one or saves it, in case visualization is preferred (probably better for debugging)
d. loop continues until awk reports only one cluster remains
	i. stopping condition could be one of the following:
		> matrix has one row or column left
		> awk prints a sentinel like #done
		> file quite literally becomes empty

Example matrix below
Note that your rows are i, and your column is j.


	A 	B	C	D
A       0	

B	0.1	0

C	0.2	0.4	0
	
D	0.3	0.5	0.6	0


First step to work with, step (b): awk parses a matrix file, merges, prints a new smaller matrix

Pseudocode
Matrix should be a .txt file
Merge both leaf(i) and leaf(j) as keys, with the value under leaf(i) being the value for both merged keys. skip if leaf(i) and leaf(f) are the same, or if the value is 0, load this into an array.
search array for the smallest p value, load (key1, key2) as a cluster into a separate array, remove them from the first key-value array.
calculate distances -> for any remaining leaf that isn't in the cluster, add D(key1, leaf)/2 and D(key2, leaf)/2 (from original array), store this in an array, like dist[(A,B),C]=new distance (note merged keys too), what is the stopping condition?

after stopping condition is satisfied, you should have two arrays:
one for new distances: dist[(cluster),leaf]=float and one for branching distances
dist[(A,B),C]=float1; dist[(A,B),D]=float2
all unique keys are your columns and rows,
print ("\t"(cluster), leaf, leaf)
print ((cluster), 0, float1, float2)
print to new .txt file, append branching distances to a new document or something?

stopping condition:
for (k in dist)
	if (dist[k] != "") unique[prefix(k)]++
if (length(unique) == 1) stop

stop when your number of unique cluster is one.

leaf is the row



