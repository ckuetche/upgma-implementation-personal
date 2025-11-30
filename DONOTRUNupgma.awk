#!/usr/bin/awk -f

BEGIN {FS="\t"}
#store the header row
NR == 1{
	for (i=2;i<=NF;i++) header[i]=$i
	next
}
#populate the leafpairs array, skip zeroes
{
	leaf=$1 
	for (j=2;j<=NF;j++) {
		if ($j == 0) continue
		leafpairs[leaf,header[j]]=$j
	}
} 
#do the calculations
END {
	#create an iterative loop
	
	while (1) {
	delete new_distance
	#find minimum distance
	min=999999
	for (pair in leafpairs) {
		if (leafpairs[pair]<min) {
			min=leafpairs[pair]
			minpair=pair
		}
	}
	#find all the distances	
	split(minpair, arr, SUBSEP)
	a=arr[1]; b=arr[2]
	
	#calculate distance for remaining leaves
	for (k in leafpairs) {
		split(k, x, SUBSEP)
		leaf=x[2]
		if (leaf == a || leaf == b) continue
		new_distance[a SUBSEP b, leaf]=(leafpairs[a, leaf]+leafpairs[b, leaf])/2

	}
	#store branch distance
	branch_distance[a SUBSEP b]=leafpairs[minpair]/2
	#remove old entries
	delete leafpairs[a, b]
	delete leafpairs[b, a]
	delete leafpairs[a, a]
	delete leafpairs[b, b]
	for (k in leafpairs) {
		split(k, x, SUBSEP)
		if (x[1] == a || x[1] == b || x[2] == a || x[2] == b) delete leafpairs[k]
	}
	
	#add merged distances
	for (k in new_distance) leafpairs[k] = new_distance[k] #update cluster-leaf differences in the main array

	delete unique
	for (k in leafpairs) {
		split(k, x, SUBSEP)
		unique[x[1]]++
		unique[x[2]]++
		}
		if (length(unique) == 1) break
	
	}
	for (k in branch_distance) print k, branch_distance[k]
	
}
