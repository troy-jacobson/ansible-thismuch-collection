# thismuch.homelab

Shared roles used by `ansible-thismuch` and `proxmox-images`.

| Role | Purpose |
|---|---|
| `thismuch.homelab.baseline` | Base packages (sudo, curl, nfs-common, ...) |
| `thismuch.homelab.configure_ssh` | SSH CA trust, signed host keys, standard users |
| `thismuch.homelab.docker` | Docker CE, compose dir, Arcane agent/manager, Traefik |

## Install

```yaml
# requirements.yml
collections:
  - name: git+ssh://git@github.com/troy-jacobson/ansible-thismuch-collection.git#/thismuch.homelab/
    type: git
    version: main
```

Collection modules/collections it needs: `community.docker` (declared as a dependency).
