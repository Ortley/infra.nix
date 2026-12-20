{ ... }:
{
  users.users.podman = {
    description = "Rootless Podman service user";
    group = "podman";
  };
}
