BIN=vectorAdd

NVCC ?= nvcc

all: $(BIN)

vectorAdd: vectorAdd.cu
	$(NVCC) -o vectorAdd vectorAdd.cu $(NVCFLAGS) $(NVLDFLAGS)

clean:
	rm -f $(BIN)
