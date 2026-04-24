#!/bin/bash

docker build -t komi:1.0.0 .

docker rm komikazec

docker run --name komikazec -it -p 8003:83 -p 8002:82 -v $(pwd)/data:/var/lib/mysql komi:1.0.0
