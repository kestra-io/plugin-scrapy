#!/bin/sh
# Smoke test run inside the freshly built image by the publish-docker-images workflow, before it is pushed.
set -eu
python --version
scrapy version -v
python -c "import itemadapter, pandas, PIL, scrapy_playwright"
cat > /tmp/smoke_spider.py <<'PY'
import scrapy


class SmokeSpider(scrapy.Spider):
    name = "smoke"
    start_urls = []
PY
scrapy runspider /tmp/smoke_spider.py --nolog
echo "smoke test passed"
