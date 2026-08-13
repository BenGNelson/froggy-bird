.PHONY: serve test

# Static server for the demo harness on :8091 (no host Node required).
serve:
	docker run --rm -it -p 8091:80 -v "$(PWD)":/usr/local/apache2/htdocs/:ro httpd:2.4-alpine

test:
	scripts/test.sh
