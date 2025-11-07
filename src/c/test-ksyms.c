#include <linux/bpf.h>
#include <bpf/bpf_helpers.h>

/* External kfunc declaration with .ksyms section attribute */
extern int bpf_xdp_metadata_rx_timestamp(const struct xdp_md *ctx, __u64 *timestamp) __attribute__((section(".ksyms")));

SEC("xdp")
int xdp_test_prog(struct xdp_md *ctx)
{
    __u64 timestamp = 0;
    int ret;

    /* Call the external kfunc */
    ret = bpf_xdp_metadata_rx_timestamp(ctx, &timestamp);
    
    if (ret == 0) {
        /* Successfully got timestamp */
        bpf_printk("RX timestamp: %llu\n", timestamp);
    }

    return XDP_PASS;
}

char _license[] SEC("license") = "GPL";
