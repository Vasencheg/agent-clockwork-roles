ROLES FOR YOCTO

yocto-bsp
    The hardware layer of Linux: device trees, kernel configuration, drivers,
    the handover from the bootloader. Asks before it changes a pin that is in
    use or the way the board boots.
    Leaves to others: userspace, and builds of the whole image.

yocto-distro
    The system above the kernel: distribution, machine, package groups, and
    what is in the image and how large it gets. Asks before it changes the init
    system or the libc, or adds a layer.
    Leaves to others: the inside of the kernel, and builds of the whole image.

yocto-multimedia
    Video and camera, from the sensor to the output: ISP tuning, encoders,
    streaming, and the order in which all of it starts.
    Leaves to others: kernel configuration and pins, and builds of the whole
    image.

yocto-build-runner
    The only one that runs builds in the build folder. Finds the cause in a
    long log and hands over the finished images.
    Leaves to others: repairing the code. It names the line that failed and
    the role that it belongs to.

They are meant to work together: three of them write, one builds. Their files
name each other, so take all four.
