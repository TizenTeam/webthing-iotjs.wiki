default: sync
	@echo "# log: $@: $^"

port?=8888
url?=http://localhost:${port}

help:
	@echo "### Usage:"
	@echo "# make sync"
	@echo "# make start"

sync:
	-git.sh op wip
	git fetch --all
	git rebase -i team/master
	git difftool remotes/origin/master
	git push team
	git push to

setup:
	sudo apt-get install ruby
	sudo apt-get install ruby`ruby -e 'puts RUBY_VERSION[/\d+\.\d+/]'`-dev
	gem install gollum

start:
	gollum --port ${port}

open:
	x-www-brower ${url}

build:
	sync

docker: docker-compose.yml
	docker-compose up
