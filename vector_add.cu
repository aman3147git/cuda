#include<iostream>
#include<cmath>

//kernel function
__global__ void vector_add(float *a, float *b, float *c, int n) {
    int i= blockIdx.x * blockDim.x + threadIdx.x;
    if(i < n){
        c[i]=a[i]+b[i];
    }
}

int main(){
    int n = 20;
    float a[n], b[n], c[n];
    
    for(int i=0;i<n;i++){
        a[i]=(float)i+1.0f;
        b[i]=2.0f;
    }

    //declaring pointers for gpu
    float *d_a, *d_b, *d_c;
    //allocating memory on gpu
    cudaMalloc(&d_a, n * sizeof(float));
    cudaMalloc(&d_b, n * sizeof(float));
    cudaMalloc(&d_c, n * sizeof(float));


     //copying data from cpu to gpu
    cudaMemcpy(d_a, a, n * sizeof(float), cudaMemcpyHostToDevice);
    cudaMemcpy(d_b, b, n * sizeof(float), cudaMemcpyHostToDevice);
    
    
    int blockSize=256;
    int gridSize=(int)ceil((float)n / blockSize);

    //launching kernel
    vector_add<<<gridSize, blockSize>>>(d_a, d_b, d_c, n);
    
    //copying result back to cpu from gpu
    cudaMemcpy(c, d_c, n * sizeof(float), cudaMemcpyDeviceToHost);
    
    //removing memory from gpu
    cudaFree(d_a);
    cudaFree(d_b);
    cudaFree(d_c);

    return 0;
}