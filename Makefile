.PHONY: help generate validate links

help: ## 显示帮助
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-10s\033[0m %s\n", $$1, $$2}'

generate: ## 由 data/*.yaml 重新生成 README.md（需要 yaml-readme）
	yaml-readme -p 'data/*.yaml' --group-by kind -t README.tpl > README.md

validate: ## 校验 data/ 字段、分类与文件名
	python3 .github/scripts/validate_data.py

links: ## 检查所有 link 是否可访问（较慢）
	python3 .github/scripts/check_links.py
