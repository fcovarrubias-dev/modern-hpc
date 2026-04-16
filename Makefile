# Makefile para proyecto modern-hpc
# ---------------------------------
# Variables
IMAGE_NAME := pytorch-gpu
WORKFLOWS := workflows
SCRIPTS := scripts
BENCHMARKS := benchmarks

# -----------------------------
# 1️⃣ Preparar scripts
setup:
	@echo "🔧 Giving execution permissions to scripts..."
	chmod +x $(WORKFLOWS)/*.sh $(SCRIPTS)/*.sh $(BENCHMARKS)/*.sh
	@echo "✅ Scripts ready"

# -----------------------------
# 2️⃣ Construir imagen Docker
build:
	@echo "🐳 Building Docker image $(IMAGE_NAME)..."
	docker build -t $(IMAGE_NAME) -f docker/Dockerfile .
	@echo "✅ Image built"

# -----------------------------
# 3️⃣ Ejecutar contenedor local con GPU
run: build
	@echo "🚀 Running training container..."
	./$(WORKFLOWS)/run_local_gpu.sh

# -----------------------------
# 4️⃣ Ejecutar benchmarking
benchmark:
	@echo "📊 Running GPU benchmarks..."
	./$(BENCHMARKS)/benchmark_gpu.sh

# -----------------------------
# 5️⃣ Limpiar contenedores custom
clean:
	@echo "🧹 Removing running containers for $(IMAGE_NAME)..."
	docker rm -f $(shell docker ps -aq --filter ancestor=$(IMAGE_NAME)) 2>/dev/null || true
	@echo "✅ Containers cleaned"

# -----------------------------
# 6️⃣ Limpiar todo: contenedores + imagen
cleanall: clean
	@echo "🧹 Removing Docker image $(IMAGE_NAME)..."
	docker rmi -f $(IMAGE_NAME) 2>/dev/null || true
	@echo "✅ Clean all done"

# -----------------------------
# 7️⃣ Recomiendo agregar help
help:
	@echo "Makefile commands:"
	@echo "  setup      -> give execution permissions to scripts"
	@echo "  build      -> build Docker image"
	@echo "  run        -> run training container (builds first)"
	@echo "  benchmark  -> run GPU benchmark"
	@echo "  clean      -> remove containers of $(IMAGE_NAME)"
	@echo "  cleanall   -> remove containers and Docker image $(IMAGE_NAME)"