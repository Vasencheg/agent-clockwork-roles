# Roles for Agent Clockwork

Specialists for the crew of Agent Clockwork (`cwk`). The program itself brings an architect, a
developer, a reviewer, an integrator and a few more. Here are those who know one trade well.

| Folder | For | Roles |
| :--- | :--- | :--- |
| [`embedded/esp32`](embedded/esp32/README.txt) | Firmware on ESP-IDF and FreeRTOS | `esp32-app` |
| [`embedded/yocto`](embedded/yocto/README.txt) | Linux images built with Yocto | `yocto-bsp`, `yocto-distro`, `yocto-multimedia`, `yocto-build-runner` |

The `README.txt` in each folder says what each role does, and what it leaves to others.

## Use a role

Copy its file into your project, and check it:

```sh
cp embedded/esp32/esp32-app.md ~/door/.agent-clockwork/roles/
cd ~/door
cwk role check --id esp32-app
```

The architect sees it from then on and can give it work. The copy is yours: change it as your
project needs it.

## Add or change a role

A role is one Markdown file with a JSON header, named after the role. Keep it free of anything that
is true for one machine or one company only: paths, addresses, serial numbers, names.

Describe it in the `README.txt` of its folder, then run

```sh
./check.sh
```

It needs `cwk` and `git`, and works in a temporary folder. It says whether every role can be used
with the `cwk` that you have, and whether every role is described.

## Licence

[MIT](LICENSE)
