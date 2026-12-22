.PHONY: generate gen

# Позволяет запускать генерацию как через `make generate`, так и через `make gen`
gen: generate

generate:
	@mkdir -p ./gen/go
	@protoc -I proto proto/sso/*.proto \
		--go_out=./gen/go/ --go_opt=paths=source_relative \
		--go-grpc_out=./gen/go/ --go-grpc_opt=paths=source_relative
