#!/bin/sh

if [ "$#" -ne 2 ]; then
	echo "Usage: ./builder.sh <github-repo> <docker-image>"
	exit 1
fi

repo_github="$1"
repo_docker="$2"
myrepo=$(basename "$repo_github")

#./builder.sh mluukkai/express_app mluukkai/testing

#download a repository from github
git clone "https://github.com/$repo_github" $myrepo
cd $myrepo

#builds a Dockerfile located in the root, and then
docker build -t $repo_docker .

echo "$DOCKER_PWD" | docker login -u "$DOCKER_USER" --password-stdin

#publishes it to Docker Hub
docker push $repo_docker
