{
  flake.modules.nixos.security = { pkgs, ... }: {
    boot.kernel.sysctl = {
      # The Magic SysRq key is a key combo that allows users connected to the
      # system console of a Linux kernel to perform some low-level commands.
      # Disable it, since we don't need it, and is a potential security concern.
      "kernel.sysrq" = 0;

      ## TCP hardening
      # Prevent bogus ICMP errors from filling up logs.
      "net.ipv4.icmp_ignore_bogus_error_responses" = 1;
      # Reverse path filtering causes the kernel to do source validation of
      # packets received from all interfaces. This can mitigate IP spoofing.
      "net.ipv4.conf.default.rp_filter" = 1;
      "net.ipv4.conf.all.rp_filter" = 1;
      # Do not accept IP source route packets (we're not a router)
      "net.ipv4.conf.all.accept_source_route" = 0;
      "net.ipv6.conf.all.accept_source_route" = 0;
      # Don't send ICMP redirects (again, we're not a router)
      "net.ipv4.conf.all.send_redirects" = 0;
      "net.ipv4.conf.default.send_redirects" = 0;
      # Refuse ICMP redirects (MITM mitigations)
      "net.ipv4.conf.all.accept_redirects" = 0;
      "net.ipv4.conf.default.accept_redirects" = 0;
      "net.ipv4.conf.all.secure_redirects" = 0;
      "net.ipv4.conf.default.secure_redirects" = 0;
      "net.ipv6.conf.all.accept_redirects" = 0;
      "net.ipv6.conf.default.accept_redirects" = 0;
      # Protects against SYN flood attacks
      "net.ipv4.tcp_syncookies" = 1;
      # Incomplete protection again TIME-WAIT assassination
      "net.ipv4.tcp_rfc1337" = 1;

      ## TCP optimization
      # TCP Fast Open is a TCP extension that reduces network latency by packing
      # data in the sender’s initial TCP SYN. Setting 3 = enable TCP Fast Open for
      # both incoming and outgoing connections:
      "net.ipv4.tcp_fastopen" = 3;
      # Bufferbloat mitigations + slight improvement in throughput & latency
      "net.ipv4.tcp_congestion_control" = "bbr";
      "net.core.default_qdisc" = "cake";

      ## Kernel hardening
      # Hide kernel pointers from all users (including root). Makes it harder for
      # an attacker to defeat KASLR using leaked kernel addresses.
      "kernel.kptr_restrict" = 2;
      # Restrict access to the kernel log (dmesg) to root. The log can leak
      # kernel addresses and hardware details useful for exploitation.
      "kernel.dmesg_restrict" = 1;
      # Only allow root to load eBPF programs. eBPF has been a common source of
      # local privilege escalation bugs.
      "kernel.unprivileged_bpf_disabled" = 1;
      # Harden the eBPF JIT compiler (blind constants) against JIT spraying.
      # Applies to all users, including root. Small performance cost.
      "net.core.bpf_jit_harden" = 2;

      ## Extra network hardening
      # Log packets with impossible source addresses (martians). Useful for
      # spotting spoofing attempts. Can be noisy on unusual networks.
      "net.ipv4.conf.all.log_martians" = 1;
      "net.ipv4.conf.default.log_martians" = 1;
      # Ignore pings sent to broadcast addresses (smurf attack mitigation).
      # Already the kernel default, kept here to make it explicit.
      "net.ipv4.icmp_echo_ignore_broadcasts" = 1;
      # Also apply the source route ban to newly created interfaces ("default"),
      # not just the existing ones ("all").
      "net.ipv4.conf.default.accept_source_route" = 0;
      "net.ipv6.conf.default.accept_source_route" = 0;
    };

    security = {
    polkit = { 
    enable = true;
    };
      rtkit.enable = true;
      sudo = {
        execWheelOnly = true;
        extraConfig = # sh
          ''
            Defaults pwfeedback
          '';
      };
    };
    systemd.user.services.polkit-gnome-authentication-agent-1 = {
      description = "polkit-gnome-authentication-agent-1";
      wantedBy = [ "graphical-session.target" ];
      wants = [ "graphical-session.target" ];
      after = [ "graphical-session.target" ];
      serviceConfig = {
        Type = "simple";
        ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
        Restart = "on-failure";
        RestartSec = 1;
        TimeoutStopSec = 10;
      };
    };
  };
}
