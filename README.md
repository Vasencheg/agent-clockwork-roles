<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
  <img src="images/logo-light.svg" alt="" width="96" align="right">
</picture>

# Roles for Agent Clockwork

Specialists for the crew of [Agent Clockwork](https://github.com/Vasencheg/agent-clockwork) (`cwk`). The program itself brings an architect, a developer, a reviewer, an integrator and a few more. Here are those who know one trade well.

| Folder | For | Roles |
| :--- | :--- | :--- |
| [`embedded/esp32`](embedded/esp32/README.txt) | Firmware on ESP-IDF and FreeRTOS | `esp32-app` |
| [`embedded/yocto`](embedded/yocto/README.txt) | Linux images built with Yocto | `yocto-bsp`, `yocto-distro`, `yocto-multimedia`, `yocto-build-runner` |

The `README.txt` in each folder says what each role does, and what it leaves to others.

## Use a role

In your project:

```sh
cwk role install --from https://github.com/Vasencheg/agent-clockwork-roles.git --folder embedded/yocto
```

It takes all roles of that folder. For one role, name it instead: `--id esp32-app`. If you have a copy of this repository on your machine, its folder does as well as the address.

`cwk` checks that the role fits your version, and tells you if it may do more than usual, such as merge. The architect sees the role from then on and can give it work. It is a copy and yours: change it as your project needs it. To take a newer one later, add `--replace`.

## Add or change a role

A role is one Markdown file with a JSON header, named after the role. Keep it free of anything that is true for one machine or one company only: paths, addresses, serial numbers, names.

Describe it in the `README.txt` of its folder. Before you commit it, install it into a project of yours, with `--replace` if it is there already:

```sh
cwk role install --from <this folder> --folder embedded/yocto
```

If something in the role is wrong, `cwk` says what, and takes nothing.

## Licence

[MIT](LICENSE)
