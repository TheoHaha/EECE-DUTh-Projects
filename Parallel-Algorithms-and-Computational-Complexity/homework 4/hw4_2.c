#include <mpi.h>
#include <stdio.h>
#include <stdlib.h>
#define M 8
#define N 10

int min(int arr[], int n)
{
	int i;
	int min = arr[0];
	for (i=0; i<n; i++)
	{
		if (arr[i] < min)
			min = arr[i];
	}
	return min;
}

int max(int arr[], int n)
{
	int i;
	int max = arr[0];
	for (i=0; i<n; i++)
	{
		if (arr[i] > max)
			max = arr[i];
	}
	return max;
}

int mean(int arr[], int n)
{
	int i;
	int mean = 0;
	for (i=0; i<n; i++)
	{
		mean += arr[i];
	}
	return mean/n;
}

int main (int argc, char ** argv)
{
	int array[M][N], row[N];
	int i,j, rank, size, tag=1;
	MPI_Status stat;

	for (i=0; i<M; i++)
		for (j=0; j<N; j++)
			array[i][j] = 10+i*j;

    MPI_Init (&argc,&argv);
    MPI_Comm_rank (MPI_COMM_WORLD, &rank);
    MPI_Comm_size (MPI_COMM_WORLD, &size);

	if (rank == 0)
	{
		// send each row's data to all machines
		for (i=0; i<size; i++)
			MPI_Send(&array[i*M/size][0], N, MPI_INT, i, tag, MPI_COMM_WORLD);
	}
	// recieve row data from machine 0
	MPI_Recv(&row[0], N, MPI_INT, 0, tag, MPI_COMM_WORLD, &stat);

	// calculate min, max and mean of each row and store to an array
	int vals[3];
	vals[0] = min(row, N);
	vals[1] = max(row, N);
	vals[2] = mean(row, N);	

	// print each row and local values for debugging purposes
//	printf ("rank=%d, min=%d, max=%d, mean=%d \n", rank, vals[0], vals[1], vals[2]);
//	for (i=0; i<N; i++)
//		printf("%d ", row[i]);
//	printf("\n");

	// send all values to machine 0 for the final calculation
	MPI_Send(&vals[0], 3, MPI_INT, 0, tag, MPI_COMM_WORLD);
	
	if (rank == 0)
	{
		int all_vals[M][3], mins[M], maxs[M], means[M];
		// recieve values from all machines
		for (i=0; i<size; i++)
		{
			MPI_Recv(&all_vals[i*M/size][0], 3, MPI_INT, i, tag, MPI_COMM_WORLD, &stat);
		}
		// fill arrays of mins, maxs and means
		for (i=0; i<M; i++)
		{
			mins[i] = all_vals[i][0];
			maxs[i] = all_vals[i][1];
			means[i] = all_vals[i][2];
		}
		
		// calculate total min, max and mean of matrix
		int total_min = min(mins, M);
		int total_max = max(maxs, M);
		int total_mean = mean(means, M);
		
		// print results
		printf("MIN=%d, MAX=%d, MEAN=%d\n", total_min, total_max, total_mean);
	}

	MPI_Finalize();
}

