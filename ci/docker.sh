# Sourced by the CI scripts: sets $docker to the command that runs Docker on this host.
# Docker directly if the runner's user may, otherwise through sudo, which must not ask for a
# password (-n): a prompt would hang the job.
if docker info >/dev/null 2>&1; then
    docker=docker
else
    docker="sudo -n docker"
fi
