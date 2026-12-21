Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885788;
	b=LhqDinpEL72PnXTlmrnkxsWzrXRo88XctZC61Tc8575jmjPdo0Idke7Oumjw8YEdj1C5
	 q4QfrgyZy3R80Hej2gVehtFkFQmevunY1Cq/QZIZIom+8MYxMScxfpa3z2Bbi3jM41PgT
	 cRfENFhVsfaYqZwSMmWUED4O+s2qHAx5kpjJE6FZdWyIC9f8wJWrxMQz/uGWSCeEyporc
	 XeXcue8GTflL16i6m88rG3wcBU1xwNucdXpHb64V+bNBxjQ87SzdrgdFZo3992nKz0Akv
	 DQhf/bHtMzH3ZEBD0EEE19rph3d2CjtHHLrIEJsvBOjxPHqXVyG+FagPHz9OPYBzgNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885788;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CFlP+TePrPXMOxxI5CuQ/ELyOTEfmfDQbypGmK1EXuU=;
	b=cM0rRSeYl5KpXoYg6Aj5fSOBIh/Z/uOgRu/7CZchSCp/TJYVC2Uc+Hu9YZa+kTQh18LG
	 yDdfiR9bIoYvHkqaPUQNPQI87Wabs+60/asz2YDtNzFu+pPxHZEZ8iEII8wm/eq72Aim1
	 RVjn1vrgclaTmLHiL0n2U71K3oSRhrgEgHfGJ3Gc1sboql1vzYg8i4Z3tNMHFUbvQpls5
	 uoyyP1SwVPM6JIFpgAJp9xXYsvwSXma/bBcok/GjzUUqENyNQQggN8e3EdyyGmCI8kDKH
	 s3gzaGyb31ivrYm1zkr4Fzy7JGQ0QciceQBxfDLHFVCuKJBYrDP6ju07yFTVha+LP1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLEor7IP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E360B606A31A
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 20:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLEor7IP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AB971F000D9;
	Mon, 21 Dec 2026 20:43:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797885787;
	bh=CFlP+TePrPXMOxxI5CuQ/ELyOTEfmfDQbypGmK1EXuU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dLEor7IPHUX1uIT259uyZrMfg5rFkzaZf1huZmYrIQcFr6nfyTW2pV7zAaEKIXOr/
	 9b9LRRlK2TfdADbhTtOZJxoyT4rqvnE8dO/3SZhM9qG9U6bJLYYj7RRFf1SXiKsP9G
	 9lhXDfvs549XmVm3fGLRSrYVPlWjdKwzXRFyFhvo0lLtybFNlSuB+f325+nE2R6v87
	 s1YI0IEXh0MkQXeB64SApFP/cu4ErbQXQWrQA/vs7EfPr2VJJE5VDsZrvJ2wwT621m
	 F6p23r9jAn1rW+dlYmm8bbhs3/KUvhIHaENwfVc/ChKJHG2VTN5haOP0zEULICbmJd
	 S98BXb6nI7xuw==
Message-ID: <sashiko-outbox-283287@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] Add drivers/crypto/sae support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ying Li" <yingli12@amd.com>, linux-crypto@vger.kernel.org, "Rijo Thomas" <Rijo-john.Thomas@amd.com>, "Mario
 Limoncillo" <Mario.Limonciello@amd.com>, "Alex Deucher" <Alexander.Deucher@amd.com>
Cc: "Tong Qiu" <Tong.Qiu@amd.com>, "Richard Liang" <Richardqi.Liang@amd.com>
In-Reply-To: <20261221202426.3881130-2-yingli12@amd.com>
References: <20261221202426.3881130-1-yingli12@amd.com>
 <20261221202426.3881130-2-yingli12@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:43:06 +0000

Thank you for your contribution! Sashiko AI review found 45 potential
issues to consider:
- [High] commit: missing mandatory Signed-off-by trailer
- [High] crypto: sae: driver unwired from Kbuild and out-of-tree
  Makefile
- [High] crypto: sae: global singleton state and SMN node 0 break
  multi-device
- [High] crypto: sae: premature hw stop and devres UAF in
  amdsae_remove()
- [High] crypto: amdsae - 64-bit DMA mask truncates 48-bit command
  addresses
- [High] crypto: amdsae - broken PCI state save/restore order in
  suspend/resume
- [High] crypto: sae: UAF of amdsae_dev, cdev, and DMA buffers on
  amdsae_remove()
- [High] crypto: sae: Check_connectivity() breaks amdsae_mmap() on IOMMU
  systems
- [High] crypto: sae: send_dae_job() ignores non-zero
  completion->error_code
- [High] crypto: sae: amdsae_send_command() lacks idle/Done checks and
  timeout abort
- [Medium] crypto: sae: missing X86, AMD_NODE, and FW_LOADER Kconfig
  deps
- [Medium] crypto: sae: broken SAE_DAE_JOB UAPI ABI and RTC ioctl
  collision
- [Medium] crypto: sae: early cdev exposure and bad error unwind in
  amdsae_probe()
- [Medium] crypto: sae: license/SPDX mismatch and missing
  MODULE_FIRMWARE
- [Medium] crypto: amdsae - front-door FW DMA allocated before DMA mask
  setup
- [Medium] crypto: amdsae - unbalanced disable_irq() on resume D0
  failure
- [Medium] crypto: amdsae - missing size bounds and endian handling in
  smn_load_bin()
- [Medium] crypto: amdsae - FW_LOAD_AUTO falls back to unsigned SMN load
  on rejection
- [Medium] crypto: amdsae - back-door loader omits PSP signature footer
  stripping
- [Medium] crypto: amdsae - SMN register accesses hardcode node 0
- [Medium] crypto: sae: asymmetric error unwind and unchecked DPM call
  in amdsae_probe()
- [Medium] crypto: sae: amdsae_probe() loads firmware DMA buffer before
  setting DMA mask
- [Medium] crypto: sae: premature cdev_add()/device_create() and
  unsynchronized g_amdsae_dev
- [Medium] crypto: sae: unconditional 256 MiB probe DMA alloc and
  per-mmap sg_table walk
- [Medium] crypto: sae: premature dma_free_coherent() on ASP timeout in
  amdsae_frontdoor_load_fw()
- [Medium] crypto: sae: send_dae_job() leaks stale cmd_buf_paddr in
  request.Status
- [Medium] crypto: sae: init_device() leaves stale command bits in
  reused pCmd
- [Medium] crypto: sae: wait_sae_done() tight-polls SMN under global
  smn_mutex
- [Medium] crypto: sae: failed mremap() clears ctx->uaddr while original
  VMA stays mapped
- [Medium] crypto: sae: premature ctx->uaddr publish and munmap() TOCTOU
  in mmap/ioctl
- [Medium] crypto: sae: pmfm_get_dpm_table() clobbers slice ID and
  publishes dpm_enabled
- [Medium] crypto: sae: mp1_message_call() lacks busy retry and
  permanently disables DPM
- [Medium] crypto: sae: sae_set_dpm_level() polls exact freq after
  soft-min and returns -1
- [Medium] crypto: sae: unsynchronized pmfw_ops lifecycle races with
  max_dpml_set()
- [Medium] crypto: sae: premature dpm_enabled publication and unlocked
  sae_set_dpm_level()
- [Medium] crypto: sae: missing hibernation/shutdown callbacks and dead
  runtime PM ops
- [Low] crypto: sae: Kconfig falsely claims Linux Crypto API
  registration
- [Low] crypto: sae: circular header include and host-endian bitfields
- [Low] crypto: sae: out-of-tree version ifdefs and contradictory
  README.md
- [Low] crypto: amdsae - wrong %pa format specifier for dma_addr_t in
  probe
- [Low] crypto: amdsae - use of deprecated pcim_iomap_regions() and
  table
- [Low] crypto: sae: manual pci_free_irq_vectors() after
  pcim_enable_device()
- [Low] crypto: sae: unzeroed DAE DMA slots leak prior client data
  across openers
- [Low] crypto: sae: missing CAP_SYS_ADMIN check in amdsae_open() allows
  slot exhaustion
- [Low] crypto: sae: 32-bit unsigned multiplication overflow in
  tick2clock()
--

commit 7631e6a3d41acbb5b678d79e537cfde5349e4348
Author: Ying Li <yingli12@amd.com>

> Add drivers/crypto/sae support

[Severity: High]
This commit message is missing a Signed-off-by trailer, which is required
under the Developer's Certificate of Origin for kernel submissions.

> diff --git a/drivers/crypto/sae/Kconfig b/drivers/crypto/sae/Kconfig
> new file mode 100644
> index 0000000000000..162ed70cb6c76
> --- /dev/null
> +++ b/drivers/crypto/sae/Kconfig
> @@ -0,0 +1,11 @@
> +config CRYPTO_DEV_SAE
> +	tristate "Support for SAE storage acceleration engine"
> +	depends on CRYPTO && PCI

[Severity: Medium]
Does CRYPTO_DEV_SAE need to depend on X86 and AMD_NODE, and select
FW_LOADER?

Without X86, amdsae.h cannot find an AMD SMN header and leaves
amd_smn_read() and amd_smn_write() undeclared on non-x86 builds.  Even on
x86, those helpers stub out to -ENODEV when CONFIG_AMD_NODE is disabled,
and request_firmware() stubs out to -EINVAL unless CONFIG_FW_LOADER is
reachable.

> +	help
> +	  Enable support for the SAE PCI-based storage acceleration=20
> +	  engine. This driver registers the hardware with the
> +	  Linux Crypto API and allows supported zstd decompression
> +	  operations to be offloaded from the CPU to the accelerator.

[Severity: Low]
This help text says the driver registers with the Linux Crypto API, but
none of the source files include linux/crypto.h or register any crypto
algorithm; the driver only exposes a /dev/amdsae ioctl and mmap interface.

> diff --git a/drivers/crypto/sae/Makefile b/drivers/crypto/sae/Makefile
> new file mode 100644
> index 0000000000000..47b337d93ecf8
> --- /dev/null
> +++ b/drivers/crypto/sae/Makefile
> @@ -0,0 +1,32 @@
> +#
> +# Makefile for the SAE driver
> +#
> +
> +KDIR ?=3D $(shell uname -r)
> +
> +ccflags-y +=3D -I$(src)/inc
> +
> +obj-m +=3D amdsae.o
> +amdsae-y :=3D src/amdsae_drv.o src/amdsae_fops.o src/amdsae_ioctl.o src/=
amdsae_mmap.o src/amdsae_fw.o \
> +		src/amdsae_pmfw_if.o src/amdsae_sysfs.o
> +
> +KBUILD ?=3D /lib/modules/$(KDIR)/build
> +
> +PWD :=3D $(shell pwd)
> +
> +# Build both the kernel module and userspace applications by default
> +all: kmd

[Severity: High]
Is this driver wired into the in-tree Kbuild?  drivers/crypto/Makefile
was not updated to add obj-$(CONFIG_CRYPTO_DEV_SAE) +=3D sae/, so enabling
CONFIG_CRYPTO_DEV_SAE compiles nothing.

In addition, this Makefile hardcodes obj-m instead of
obj-$(CONFIG_CRYPTO_DEV_SAE) (preventing built-in builds) and carries
out-of-tree KDIR/KBUILD/all/kmd/clean targets that do not belong in an
in-tree Kbuild file.

> diff --git a/drivers/crypto/sae/README.md b/drivers/crypto/sae/README.md
> new file mode 100644
> index 0000000000000..9491cfdcaefbf
> --- /dev/null
> +++ b/drivers/crypto/sae/README.md

[ ... ]

> +## Build
> +In the root of kernel source tree (linux), then run:
> +
> +```sh
> +make all
> +```
> +
> +`make` is equivalent to `make all`. Build only the kernel module with:
> +
> +```sh
> +make kmd
> +```

[ ... ]

> +Build the userspace applications listed in `APP_TARGETS` (currently
> +`test_dae`) with:
> +
> +```sh
> +make app
> +```

[Severity: Low]
README.md contradicts the submitted driver in several places: make kmd,
make app, APP_TARGETS, and test_dae do not exist in the tree, the Kconfig
prompt is named differently, the module is misspelled as amdse.ko, a
4096-byte DMA alignment path is documented that amdsae_ioctl.c does not
implement, and the four profiling debugfs files are omitted.

Similarly, amdsae_drv.c and amdsae_mmap.c carry out-of-tree
LINUX_VERSION_CODE compatibility ifdefs and amdsae.h has a four-way
__has_include() chain for old SMN headers, which should be dropped in
favor of the current kernel APIs.

> diff --git a/drivers/crypto/sae/inc/amdsae.h b/drivers/crypto/sae/inc/amd=
sae.h
> new file mode 100644
> index 0000000000000..a65466b244e74
> --- /dev/null
> +++ b/drivers/crypto/sae/inc/amdsae.h

[ ... ]

> +#else /* __KERNEL__ */
> +#include <stdint.h>
> +#endif /* __KERNEL__ */
> +
> +/* IOCTL commands */
> +#define AMDSAE_IOC_MAGIC 'p'
> +#define AMDSAE_DAE_JOB _IOWR(AMDSAE_IOC_MAGIC, 17, SAE_DAE_JOB)
> +#define AMDSAE_JOB_OFFSET 16
> +
> +#define DRIVER_NAME "amdsae"
> +#define AMDSAE_DAE_BUF_SIZE (256ULL*1024*1024)
> +/* Max concurrent openers; each maps and uses only its own slot. */
> +#define AMDSAE_DAE_SLOTS 2
> +#define AMDSAE_DAE_SLOT_SIZE (AMDSAE_DAE_BUF_SIZE / AMDSAE_DAE_SLOTS)
> +/* User-to-driver request for one DAE transfer within the mapped buffer.=
 */
> +typedef struct _SAE_DAE_JOB
> +{
> +    void *DaeBufPtr;
> +    __u64 DaeBufSize;
> +    __u64 SrcOffset;
> +    __u64 SrcSize;
> +    __u64 DstOffset;
> +    __u64 DstSize;           /* capacity on input; actual size on return=
 */
> +    __u32 Status;            /* SAE command status returned by the drive=
r */
> +} SAE_DAE_JOB, *PSAE_DAE_JOB;

[Severity: Medium]
Can 32-bit compat userspace call AMDSAE_DAE_JOB on a 64-bit kernel?
SAE_DAE_JOB uses a pointer-sized void *DaeBufPtr and ends with 4 bytes of
implicit tail padding on 64-bit, giving different struct sizes and field
offsets between 32-bit and 64-bit, and amdsae_fops does not set
.compat_ioctl.

Using __u64 for DaeBufPtr, adding an explicit __u32 padding field, and
wiring .compat_ioctl =3D compat_ptr_ioctl avoids this.  Also, ioctl magic
'p' command 17 collides with linux/rtc.h in ioctl-number.rst, and the
!__KERNEL__ branch omits linux/types.h and linux/ioctl.h so userspace
cannot include this header standalone (and UAPI belongs under
include/uapi/linux/).

> diff --git a/drivers/crypto/sae/inc/amdsae_service.h b/drivers/crypto/sae=
/inc/amdsae_service.h
> new file mode 100644
> index 0000000000000..4fda0116e51fd
> --- /dev/null
> +++ b/drivers/crypto/sae/inc/amdsae_service.h
> @@ -0,0 +1,286 @@

[ ... ]

> +#ifndef _SAESVC_H_
> +#define _SAESVC_H_
> +#include "amdsae.h"

[Severity: Low]
Does including amdsae_service.h before amdsae.h fail to compile?
amdsae_service.h defines _SAESVC_H_ and includes amdsae.h, which then
skips amdsae_service.h and references PSAE_COMMAND_DESCRIPTOR in the
amdsae_send_command() prototype before it is declared.

Also, the wire-format descriptors in amdsae_service.h, amdsae_aspmbox.h,
and amdsae_pmfw_if.h use host-endian C bitfields instead of
FIELD_PREP()/FIELD_GET(), and REGION_SIZE_TO_BYTE(x) and
GET_SAE_*_ERROR(x) do not parenthesize x.

> diff --git a/drivers/crypto/sae/src/amdsae_drv.c b/drivers/crypto/sae/src=
/amdsae_drv.c
> new file mode 100644
> index 0000000000000..07bf1ab800ded
> --- /dev/null
> +++ b/drivers/crypto/sae/src/amdsae_drv.c

[ ... ]

> +	if (len & 0x3) {
> +		pr_err("SMN loader: firmware size %zu not DWORD aligned\n",
> +		       len);
> +		return -EINVAL;
> +	}

[Severity: Medium]
Should smn_load_bin() reject a zero-length payload and enforce an upper
SRAM size bound?  An empty file or a 0x100-byte signed header-only image
passes len & 0x3 and restarts the SAE CPU with no firmware loaded, while
an oversized image writes past SAE SRAM into arbitrary SMN registers and
can wrap the 32-bit addr variable.

Also, smn_load_bin() reads firmware words via pdata[i] in host byte order
instead of get_unaligned_le32().

> +	ret =3D amd_smn_read(0, NCPUHALT, &val);

[Severity: Medium]
Can SMN accesses target the wrong AMD node on multi-socket or multi-node
systems?  Every amd_smn_read() and amd_smn_write() call across
amdsae_drv.c, amdsae_ioctl.c, and amdsae_sysfs.c hardcodes node 0 instead
of deriving the node ID from pdev (for example with
amd_pci_dev_to_node_id()).

[ ... ]

> +bool enable_power_on(void)
> +{
> +	bool enable;
> +	enable =3D g_amdsae_dev && g_amdsae_dev->pdev &&
> +		 (g_amdsae_dev->pdev->device =3D=3D DEVICE_ID_SAE);
> +	return enable;
> +}

[Severity: Medium]
Is g_amdsae_dev read safely here without locking or READ_ONCE()?
amdsae_probe() and amdsae_remove() update g_amdsae_dev without
synchronization, so concurrent remove/resume or multi-device probe can
observe a torn or NULL pointer between the two dereferences.

In addition, amdsae_probe() calls cdev_add() and device_create() before
setting pci_set_drvdata(), g_amdsae_dev, and sae_set_dpm_level(), so an
early open can race with unlocked DPM setup or retain a stale priv pointer
if class_create() or device_create() fails.

[ ... ]

> +	if (sae_fw_is_signed(fw))
> +		err =3D smn_load_bin(fw->data + 0x100, fw->size - 0x100);
> +	else
> +		err =3D smn_load_bin(fw->data, fw->size);

[Severity: Medium]
Does amdsae_backdoor_load_fw() also need to strip the trailing PSP
signature footer on signed $PS1 images?  Passing fw->size - 0x100 strips
only the 256-byte header and writes the trailing 256- or 512-byte RSA
signature footer into SAE SRAM past the firmware binary.

[ ... ]

> +	case FW_LOAD_AUTO:
> +		err =3D amdsae_frontdoor_load_fw(pdev, priv);
> +		if (!err) {
> +			priv->fw_load_type =3D FW_LOAD_FRONT_DOOR;
> +			return 0;
> +		}
> +		dev_err(&pdev->dev,
> +			"Front-door firmware load failed: %d, trying back-door\n", err);
> +		err =3D amdsae_backdoor_load_fw(&pdev->dev);

[Severity: Medium]
Should FW_LOAD_AUTO fall back to the unauthenticated SMN back-door loader
when the ASP explicitly rejects a firmware image?  Because
amdsae_frontdoor_load_fw() returns -EIO on SAE_ERR_FW_IMG and
amdsae_load_fw() checks neither the rejection reason nor
security_locked_down(), an unsigned or tampered image silently bypasses
ASP signature verification under Secure Boot or kernel lockdown.

[ ... ]

> +	/* --- 4. Map BAR0 (SAE mailbox) --- */
> +	err =3D pcim_iomap_regions(pdev, BIT(0), DRIVER_NAME);

[Severity: Low]
Should this use pcim_iomap_region() instead of pcim_iomap_regions() and
pcim_iomap_table()?  Both are marked deprecated in drivers/pci/devres.c
and should not be used in new drivers.

> +	priv =3D devm_kzalloc(&pdev->dev, sizeof(*priv), GFP_KERNEL);

[Severity: High]
Can amdsae_remove() trigger a use-after-free of priv, its embedded cdev,
and the devres-managed coherent DMA buffers while a file descriptor or
mmap VMA is still open?

amdsae_probe() ties priv and the 256 MiB dae_buf_vaddr to PCI devres, but
cdev_del() does not wait for open files or active VMAs:

CPU0                              CPU1
                                  open("/dev/amdsae")
                                  mmap() -> dma_mmap_coherent(...)
amdsae_remove()
  sae_stop() / turnoff_sae()
  cdev_del(&priv->cdev)
  return
device_unbind_cleanup()
  devres_release_all()
    dma_free_coherent(dae_buf)
    kfree(priv)
                                  ioctl() / close()
                                    mutex_lock(&priv->file_lock) <-- UAF
                                    clear_bit(..., &priv->dae_slot_map)

Live userspace PTEs are also left pointing to freed DMA pages.  priv and
the DMA buffers need reference-counted lifetimes tied to open files and
VMAs rather than PCI devres, and hardware teardown needs to serialize
with priv->file_lock.

[ ... ]

> +	err =3D pmfw_init(&pmfw_ops, NULL);

[Severity: High]
What happens if a second SAE PCI device is probed on the same system?
pmfw_ops and g_amdsae_dev are module-global singletons (and g_amdsae_dev
is exported with EXPORT_SYMBOL despite having no in-tree users), and
class_create(DRIVER_NAME), device_create(..., DRIVER_NAME), and
debugfs_create_dir(DRIVER_NAME, NULL) use fixed names.

Probing a second device re-initializes the active pmfw_ops mutex and
mailbox, fails at class_create() with -EEXIST, and then runs
pmfw_ops.turnoff_sae() and pmfw_exit() in err_pmfw_exit, powering off the
first active device.  All per-device state should live in struct
amdsae_dev with per-device naming and node IDs.

[ ... ]

> +	err =3D amdsae_load_fw(pdev, priv);
> +	if (err)
> +		goto err_pmfw_exit;

[Severity: Medium]
Should dma_set_mask_and_coherent() be called before amdsae_load_fw()?
Front-door firmware loading allocates up to 16 MiB of coherent DMA memory
here while the device still has its default 32-bit DMA mask, creating
avoidable low-4 GiB allocation failures even though SAE_MBOX_ADDR_HI
supports 64-bit addresses.

[ ... ]

> +	/* --- 7. DMA setup --- */
> +	if (dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(64))) {
> +		if (dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32))) {
> +			err =3D -ENODEV;
> +			goto err_free_vectors;
> +		}
> +	}

[Severity: High]
Does setting a 64-bit DMA mask silently truncate command addresses on
systems that hand out DMA addresses above 48 bits?
SAE_COMMAND_DESCRIPTOR.inbound.Address is a 44-bit field for a
16-byte-aligned 48-bit SoC address, so bits [63:48] of cmd_buf_paddr are
silently dropped in init_device() and send_dae_job().

On AMD platforms with SME/SEV C-bit at bit 51 or top-down IOMMU IOVA
allocation, the device will DMA from the wrong truncated address.  Using
DMA_BIT_MASK(48) avoids this truncation.

[ ... ]

> +	priv->dae_buf_size =3D AMDSAE_DAE_BUF_SIZE;
> +	priv->dae_buf_vaddr =3D
> +		dmam_alloc_coherent(&pdev->dev, priv->dae_buf_size,
> +				    &priv->dae_buf_paddr, GFP_KERNEL);

[Severity: Medium]
Is unconditionally allocating and pinning 256 MiB of coherent DMA memory
at probe time safe on systems without an IOMMU?  Without a >=3D256 MiB CMA
pool, __dma_direct_alloc_pages() falls back to alloc_pages_exact_nid(),
which exceeds MAX_PAGE_ORDER and fails probe with -ENOMEM; even when it
succeeds, 256 MiB is pinned while idle.

Additionally, amdsae_mmap() calls Check_connectivity() on every mmap(),
allocating and walking a 65,536-entry sg_table for a buffer that was
allocated once at probe.

> +	dev_info(&pdev->dev, "Allocated DAE buffer: vaddr=3D%p, paddr=3D%pa, si=
ze=3D%zu\n",
> +		 priv->dae_buf_vaddr, &priv->dae_buf_paddr, priv->dae_buf_size);

[Severity: Low]
Should %pa be %pad here?  priv->dae_buf_paddr is a dma_addr_t, whereas
%pa dereferences a phys_addr_t in lib/vsprintf.c:phys_addr_string().

[ ... ]

> +	err =3D cdev_add(&priv->cdev, priv->devno, 1);
> +	if (err)
> +		goto err_chrdev;

[ ... ]

> +	/* --- 10. Final init --- */
> +	pci_set_drvdata(pdev, priv);
> +	g_amdsae_dev =3D priv;
> +
> +	if (enable_power_gating())
> +		sae_set_dpm_level(max_dpm_level);

[Severity: Medium]
Is /dev/amdsae exposed too early here?  cdev_add() and device_create()
publish the device before pci_set_drvdata(), g_amdsae_dev, and
sae_set_dpm_level() complete, so early openers or PM callbacks can see
uninitialized drvdata and NULL g_amdsae_dev.

Also, on probe failures after back-door sae_start(), the error path cuts
power without calling sae_stop(), while early setup_mailbox() or
turnon_sae() failures still jump to err_pmfw_exit and call turnoff_sae().

[ ... ]

> +err_free_vectors:
> +	if (priv->irq > 0)
> +		devm_free_irq(&pdev->dev, priv->irq, priv);
> +	if (irq_allocated)
> +		pci_free_irq_vectors(pdev);

[Severity: Low]
Should pci_free_irq_vectors() be omitted here and in amdsae_remove()?
Because the device was enabled with pcim_enable_device(),
drivers/pci/msi/api.c documents that IRQ vectors are automatically freed
by pcim_msi_release() and warns against calling pci_free_irq_vectors()
manually.  Also, checking priv->irq > 0 misses IRQ 0 (should be >=3D 0).

> +err_pmfw_exit:
> +	pmfw_ops.turnoff_sae(&pmfw_ops, 7);
> +	pmfw_exit(&pmfw_ops);
> +	return err;

[Severity: Medium]
Does err_pmfw_exit handle all probe failure points symmetrically?  If
setup_mailbox() or turnon_sae() failed, this sends turnoff_sae() to an
uninitialized or unpowered mailbox, and if a later step failed after
back-door sae_start(), it powers off the SAE without calling sae_stop().

Also, amdsae_probe() and amdsae_remove() call sae_set_dpm_level() without
checking pmfw_ops.dpm_enabled, even though probe explicitly allows
get_dpm_table() to fail and leave dpm_enabled false.

[ ... ]

> +	exit_amdsae_sysfs(priv);
> +	if (priv->fw_load_type =3D=3D FW_LOAD_BACK_DOOR)
> +		sae_stop();
> +	if (priv->pdev->device =3D=3D DEVICE_ID_SAE && enable_power_on()) {
> +		if (enable_power_gating())
> +			sae_set_dpm_level(0);
> +		pmfw_ops.turnoff_sae(&pmfw_ops, 7);
> +		pmfw_exit(&pmfw_ops);
> +	}
> +	/* --- destroy user interfaces --- */
> +	if (priv->device)
> +		device_destroy(priv->class, priv->devno);
> +
> +	if (priv->class)
> +		class_destroy(priv->class);
> +
> +	cdev_del(&priv->cdev);

[Severity: High]
Can amdsae_remove() power off the SAE while an ioctl is actively using it,
and then free priv while open files still reference it?  sae_stop(),
turnoff_sae(), and pmfw_exit() run before device_destroy() and cdev_del()
and without holding priv->file_lock, racing with send_dae_job().

Once amdsae_remove() returns, devres immediately frees priv, its embedded
cdev, and the coherent DMA buffers even if userspace still holds an open
fd or active VMA, causing use-after-free on subsequent ioctl, close, or
memory access.

[ ... ]

> +	recovery_needed =3D true;
> +	ret =3D pmfw_ops.turnoff_sae(&pmfw_ops, 7);
> +	if (ret) {
> +		dev_err(dev, "Failed to turn off SAE via PMFW: %d\n", ret);
> +		err =3D -EIO;
> +		goto suspend_abort;
> +	}
> +	/* Put the device into a low-power state */
> +	pci_save_state(pdev);
> +	pci_state =3D pci_store_saved_state(pdev);
> +	if (!pci_state) {
> +		err =3D -ENOMEM;
> +		goto suspend_abort;
> +	}

[Severity: High]
Is PCI config space saved too late in amdsae_runtime_suspend()?  Calling
pmfw_ops.turnoff_sae() before pci_save_state() risks capturing reset or
all-1s BAR, command, and MSI registers in priv->pci_state, which
amdsae_ready() then restores on resume, breaking MMIO and firmware load.

In addition, setting recovery_needed before turnoff_sae() lets
suspend_abort restore stale priv->pci_state from a prior suspend (or call
amdsae_ready() without returning to PCI_D0 if D3hot failed),
pci_restore_state() in amdsae_runtime_resume() is a no-op after
pci_pm_resume_noirq() clears state_saved, and the runtime PM callbacks
are unreachable because amdsae_probe() never drops the PCI core's runtime
PM reference.

[ ... ]

> +	/* Restore device state */
> +	ret =3D pci_set_power_state(pdev, PCI_D0);
> +	if (ret) {
> +		mutex_unlock(&priv->file_lock);
> +		return ret;
> +	}

[Severity: Medium]
Does this early return leave priv->irq disabled?  amdsae_runtime_suspend()
calls disable_irq(priv->irq), so returning here skips enable_irq() and
leaks the IRQ disable depth.

[ ... ]

> +/* Power management operations */
> +static const struct dev_pm_ops amdsae_pm_ops =3D {
> +	.suspend =3D amdsae_runtime_suspend,
> +	.resume =3D amdsae_runtime_resume,
> +	.runtime_suspend =3D amdsae_runtime_suspend,
> +	.runtime_resume =3D amdsae_runtime_resume,
> +};

[ ... ]

> +/* PCI driver structure */
> +static struct pci_driver amdsae_driver =3D {
> +	.name =3D DRIVER_NAME,
> +	.id_table =3D pcie_ids,
> +	.probe =3D amdsae_probe,
> +	.remove =3D amdsae_remove,
> +	.driver.pm =3D &amdsae_pm_ops, // Add power management operations
> +};

[Severity: Medium]
Does S4 hibernation break the device after restore?  Because amdsae_pm_ops
omits .freeze, .thaw, .poweroff, and .restore (instead of using
DEFINE_SIMPLE_DEV_PM_OPS), pci_pm_restore() skips restoring the device,
leaving SAE powered off without firmware while priv->sae_initialized
remains true.

In addition, amdsae_driver has no .shutdown callback to drain active SMN
jobs, halt SAE, and turn off PMFW clocks on shutdown or kexec, and
.runtime_suspend/.runtime_resume are dead code because amdsae_probe()
never drops the runtime PM reference acquired by local_pci_probe().

[ ... ]

> +MODULE_LICENSE("GPL and additional rights");
> +MODULE_AUTHOR("S3 Multimedia team");
> +MODULE_DESCRIPTION("AMDSAE Driver");

[Severity: Medium]
Does MODULE_LICENSE() contradict the MIT-only SPDX headers?  Every source
file carries SPDX-License-Identifier: MIT while the driver imports
EXPORT_SYMBOL_GPL APIs (amd_smn_read(), class_create(), debugfs_*), and
"GPL and additional rights" is deprecated in license-rules.rst in favor
of "Dual MIT/GPL" with matching dual SPDX headers.

The module is also missing MODULE_FIRMWARE("sae.bin"), so modinfo and
initramfs tools cannot discover the firmware needed at probe time.

> diff --git a/drivers/crypto/sae/src/amdsae_fops.c b/drivers/crypto/sae/sr=
c/amdsae_fops.c
> new file mode 100644
> index 0000000000000..4833e2e19620c
> --- /dev/null
> +++ b/drivers/crypto/sae/src/amdsae_fops.c

[ ... ]

> +	do {
> +		slot =3D find_first_zero_bit(&priv->dae_slot_map, AMDSAE_DAE_SLOTS);
> +		if (slot >=3D AMDSAE_DAE_SLOTS) {
> +			kfree(ctx);
> +			pr_err("No available DAE slots %s:%d\n", __FILE__, __LINE__);
> +			return -EBUSY;
> +		}
> +	} while (test_and_set_bit(slot, &priv->dae_slot_map));

[Severity: Low]
Should amdsae_open() also check capable(CAP_SYS_ADMIN) like amdsae_mmap()
and amdsae_ioctl()?  If a non-CAP_SYS_ADMIN process has open permission on
/dev/amdsae, opening it twice exhausts both global DAE slots and blocks
privileged callers with -EBUSY.

[ ... ]

> +static int amdsae_release(struct inode *inode, struct file *file)
> +{
> +	struct amdsae_file *ctx =3D file->private_data;
> +
> +	/* Any VMA holds a file reference, so it is already gone by now. */
> +	clear_bit(ctx->slot, &ctx->priv->dae_slot_map);
> +	kfree(ctx);
> +	file->private_data =3D NULL;
> +
> +	return 0;
> +}

[Severity: Low]
Should the 128 MiB DAE slot be zeroed before releasing or remapping it?
Returning the slot to priv->dae_slot_map without clearing it leaves the
previous client's compressed input and decompressed output readable by
the next opener.

> diff --git a/drivers/crypto/sae/src/amdsae_fw.c b/drivers/crypto/sae/src/=
amdsae_fw.c
> new file mode 100644
> index 0000000000000..f0af4689066d5
> --- /dev/null
> +++ b/drivers/crypto/sae/src/amdsae_fw.c

[ ... ]

> +	buf =3D dma_alloc_coherent(&pdev->dev, alloc_sz, &dma, GFP_KERNEL);

[Severity: Medium]
Can this allocation fail with -ENOMEM during probe when low-4 GiB
coherent DMA memory is tight?  amdsae_probe() invokes amdsae_load_fw()
before calling dma_set_mask_and_coherent(), so this up-to-16 MiB
allocation runs with the default 32-bit DMA mask on probe even though
resume runs with the configured mask.

[ ... ]

> +	/* Poll for completion; do not touch the buffer/regs until READY=3D1. */
> +	ret =3D readl_poll_timeout(mbox + SAE_MBOX_CMD, sts,
> +				 (sts & SAE_READY_DONE_MASK),
> +				 WAIT_INTERVAL_US, TOTAL_TIMEOUT_US);
> +	if (ret) {
> +		pr_err("front-door: ASP timeout, last status 0x%08x\n", sts);
> +		ret =3D -ETIMEDOUT;
> +		goto out_dma;
> +	}

[Severity: Medium]
Is it safe to jump to out_dma and call dma_free_coherent() when the ASP
times out with READY still 0?  Freeing and unmapping the transfer buffer
while the ASP may still be DMA-reading it causes a DMA use-after-free,
and in FW_LOAD_AUTO mode amdsae_load_fw() immediately starts a back-door
SMN load while the ASP command is still pending.

> diff --git a/drivers/crypto/sae/src/amdsae_ioctl.c b/drivers/crypto/sae/s=
rc/amdsae_ioctl.c
> new file mode 100644
> index 0000000000000..4722c01be2240
> --- /dev/null
> +++ b/drivers/crypto/sae/src/amdsae_ioctl.c

[ ... ]

> +	for (i =3D 0; i < timeout; i++) {
> +		rc =3D amd_smn_read(0, mm__gmc_sae__lscreg_mailbox1_in_message_valid__=
address, &d0);
> +		rc |=3D amd_smn_read(0, mm__gmc_sae__lscreg_mailbox1_out_message_valid=
__address, &d1);
> +		if (rc)
> +			return -EIO;
> +
> +		if (d1 =3D=3D 1)
> +			return 0;
> +		if (i && i % 5000 =3D=3D 0)
> +			pr_info("SEND COMMAND- wait =3D %u, %u: %u\n", i, d0, d1);
> +		ndelay(10);
> +	}

[Severity: Medium]
Can this busy-poll loop starve other AMD SMN users and stall concurrent
slots?  Each iteration runs two amd_smn_read() calls (one into unused d0)
only 10 ns apart, acquiring the global smn_mutex and PCI config space
locks up to 50,000 times without sleeping or using the MSI IRQ allocated
during probe.

Meanwhile, send_dae_job() holds priv->file_lock across the entire loop,
serializing both DAE slots and blocking debugfs counter accesses.

[ ... ]

> +	rc =3D amd_smn_write(0, mm__gmc_sae__lscreg_mailbox1_in_message_low__ad=
dress, pCmd->as_uint32[0]);
> +	rc |=3D amd_smn_write(0, mm__gmc_sae__lscreg_mailbox1_in_message_high__=
address, pCmd->as_uint32[1]);
> +	rc |=3D amd_smn_write(0, mm__gmc_sae__lscreg_mailbox1_out_message_valid=
__address, 0);
> +	rc |=3D amd_smn_write(0, mm__gmc_sae__lscreg_mailbox1_in_message_valid_=
_address, 1);

[Severity: High]
Can a timed-out job keep DMAing into cmd_buf and dae_buf after
amdsae_send_command() returns -ETIMEDOUT?  wait_sae_done() uses an
uncalibrated 50,000-iteration loop instead of a wall-clock timeout, and on
timeout send_dae_job() only clears priv->sae_initialized without halting
or resetting the engine, so the next ioctl or slot reuse can overwrite
buffers while hardware DMA is still active.

Also, amdsae_send_command() does not verify that in_message_valid is 0
before writing the inbound mailbox, and does not check pCmd->outbound.Done
before reading pCmd->outbound.Status.

[ ... ]

> +	pCmd =3D (PSAE_COMMAND_DESCRIPTOR)priv->cmd_buf_vaddr;
> +	pCmd->inbound.Command =3D SaeCmd_InitJob;
> +	pCmd->inbound.Address =3D (priv->cmd_buf_paddr + AMDSAE_JOB_OFFSET) >> =
4;
> +	pCmd->inbound.Size =3D SaeRegion_4KB;
> +	pCmd->inbound.ExtMessage =3D 0;
> +	pCmd->inbound.ExtMailbox =3D 0;
> +	rc =3D amdsae_send_command(priv, pCmd, NULL);

[Severity: Medium]
Does init_device() need memset(pCmd, 0, sizeof(*pCmd)) before filling the
command?  amdsae_send_command() overwrites priv->cmd_buf_vaddr in place
with the outbound response, so when init_device() re-runs after an error
or suspend/resume, stale bits from the previous response remain in
inbound.Async, inbound.Interrupt, and inbound.Reserved.

[ ... ]

> +	rc =3D amdsae_send_command(priv, pCmd, &delta_ns);
> +	if (rc || pjob->DaeErrorCode || completion->error_code) {
> +		priv->sae_initialized =3D false;
> +		pr_err("rc %d Job error: 0x%x, completion error: 0x%x\n", rc, pjob->Da=
eErrorCode, completion->error_code);
> +	}
> +	request.Status =3D pCmd->outbound.Status;

[Severity: Medium]
Does this leak kernel DMA address bits into request.Status when
amdsae_send_command() fails before reading the outbound mailbox?  Because
outbound.Status aliases the low 32 bits of inbound.Address in the union,
copy_to_user() returns bits [35:4] of cmd_buf_paddr as request.Status on
timeout or SMN I/O error.

> +	if (!rc && (pCmd->outbound.Status !=3D SaeStatus_Completed ||
> +		    pjob->DaeErrorCode !=3D SaeJobError_Success)) {
> +		pr_err("SAE command returned status %x, DAE error code %u\n",
> +		       pCmd->outbound.Status, pjob->DaeErrorCode);
> +		rc =3D -EIO;
> +	}

[Severity: High]
Should this condition also check completion->error_code?  The preceding
if-statement logs an error and clears priv->sae_initialized when
completion->error_code is non-zero, but here rc stays 0, so a failed DAE
job returns success with Status =3D=3D 0 and corrupt or partial output to
userspace.

> diff --git a/drivers/crypto/sae/src/amdsae_mmap.c b/drivers/crypto/sae/sr=
c/amdsae_mmap.c
> new file mode 100644
> index 0000000000000..f7dc959c0f753
> --- /dev/null
> +++ b/drivers/crypto/sae/src/amdsae_mmap.c

[ ... ]

> +	for_each_sg(sgt.sgl, sg, sgt.orig_nents, i) {
> +		phys_addr_t phys =3D sg_phys(sg);
> +		size_t len =3D min_t(size_t, sg->length, remaining);
> +
> +		if (i && phys !=3D next)
> +			break;

[Severity: High]
Does Check_connectivity() break mmap() on IOMMU-enabled systems?
amdsae_probe() calls dmam_alloc_coherent() without
DMA_ATTR_FORCE_CONTIGUOUS, so dma-iommu backs the 256 MiB buffer with
physically discontiguous pages mapped to a contiguous IOVA range.

Check_connectivity() then rejects those discontiguous physical pages with
-EINVAL, making /dev/amdsae unusable whenever AMD-Vi translation is
active.  If the device DMAs through the IOMMU, IOVA contiguity is already
guaranteed by dma_alloc_coherent() and this check is wrong; if it
bypasses the IOMMU, programming the IOVA priv->dae_buf_paddr into
descriptors is broken.

[ ... ]

> +static void amdsae_vma_close_ctx(struct amdsae_file *ctx)
> +{
> +	spin_lock(&ctx->lock);
> +	ctx->uaddr =3D NULL;
> +	ctx->size =3D 0;
> +	spin_unlock(&ctx->lock);
> +}
> +
> +static void amdsae_vma_close(struct vm_area_struct *vma)
> +{
> +	amdsae_vma_close_ctx(vma->vm_private_data);
> +}
> +
> +/* The mapping base is baked into in-flight address translation: no movi=
ng. */
> +static int amdsae_vma_mremap(struct vm_area_struct *vma)
> +{
> +	return -EINVAL;
> +}

[Severity: Medium]
Can a failed mremap() clear ctx->uaddr while the original VMA is still
mapped?  When amdsae_vma_mremap() returns -EINVAL, mm/mremap.c tears down
the temporary new_vma and calls amdsae_vma_close(new_vma), which
unconditionally zeroes ctx->uaddr and ctx->size.

Subsequent AMDSAE_DAE_JOB ioctls on the still-mapped original VMA then
fail with -ENXIO, and a second mmap() on the same fd can succeed.
Checking that (void *)vma->vm_start =3D=3D ctx->uaddr in amdsae_vma_close()
prevents this.

[ ... ]

> +	/* Reserve the slot up front so concurrent mmaps on this file lose. */
> +	spin_lock(&ctx->lock);
> +	already =3D ctx->uaddr !=3D NULL;
> +	if (!already) {
> +		ctx->uaddr =3D (void *)vma->vm_start;
> +		ctx->size =3D map_size;
> +	}
> +	spin_unlock(&ctx->lock);
> +	if (already)
> +		return -EBUSY;

[Severity: Medium]
Can a concurrent AMDSAE_DAE_JOB ioctl race with mmap() and munmap() on
the same fd?  amdsae_mmap() publishes ctx->uaddr and ctx->size before
dma_mmap_coherent() succeeds, and send_dae_job() drops ctx->lock before
acquiring priv->file_lock while amdsae_vma_close() does not take
priv->file_lock:

CPU0                              CPU1
amdsae_mmap()
  ctx->uaddr =3D vm_start
  ctx->size =3D map_size
  spin_unlock(&ctx->lock)
                                  send_dae_job()
                                    read ctx->uaddr / ctx->size
                                    submit DMA  <-- before mmap completes
  dma_mmap_coherent() fails
  amdsae_vma_close_ctx()

Similarly, munmap() can close and remap the slot to a smaller size while
send_dae_job() submits DMA using the stale map_size snapshot.

> diff --git a/drivers/crypto/sae/src/amdsae_pmfw_if.c b/drivers/crypto/sae=
/src/amdsae_pmfw_if.c
> new file mode 100644
> index 0000000000000..d25ffef4f11a9
> --- /dev/null
> +++ b/drivers/crypto/sae/src/amdsae_pmfw_if.c

[ ... ]

> +	mutex_init(&this->lock);
> +	pmfw_init_methods(this);
> +
> +	return 0;
> +}
> +
> +void pmfw_exit(struct pmfw *this)
> +{
> +	if (!this)
> +		return;
> +
> +	memset(&this->version, 0, sizeof(this->version));
> +	memset(&this->mp1_mbox, 0, sizeof(this->mp1_mbox));
> +	this->dpm_enabled =3D false;
> +}

[Severity: Medium]
Can pmfw_exit() race with a concurrent sysfs write to max_dpm_level and
cause a NULL MMIO dereference or use-after-iounmap of BAR0?

max_dpm_level is writable for the module's lifetime, and pmfw_exit()
zeroes mp1_mbox without acquiring this->lock or draining in-flight
mp1_message_call() callers:

CPU0                              CPU1
                                  max_dpml_set()
                                    pmfw_message_call()
                                      lock(&pmfw_ops.lock)
                                      mp1_message_call()
                                        usleep_range(...)
amdsae_remove()
  pmfw_exit(&pmfw_ops)
    memset(&mp1_mbox, 0)
  return -> devres unmaps BAR0
                                        ioread32(mp1_mailbox_virt_addr)
                                          <-- NULL deref / use-after-iounmap

Re-probing the device also runs mutex_init(&this->lock) in pmfw_init()
while a concurrent max_dpml_set() may still hold pmfw_ops.lock.

[ ... ]

> +	if (response !=3D SAESMC_Result_OK) {
> +		pr_err("MP1 mailbox returned error response: 0x%08x\n",
> +		       response);
> +		return -EIO;
> +	}

[Severity: Medium]
Should mp1_message_call() retry on SAESMC_Result_CmdRejectedBusy (0xFC)?
amdsae_pmfw_if.h documents that the sender should retry busy responses,
but returning -EIO immediately also causes pmfw_set_soft_min_sae() to set
this->dpm_enabled =3D false, permanently disabling DPM until module reload.

[ ... ]

> +		input->clkSliceId =3D clock_slice_selector;
> +		for (dpm_level =3D 0; dpm_level < 16; dpm_level++) {
> +			input->mbzLow16 =3D 0;
> +			input->dpmLevel =3D dpm_level;
> +			input->reservedHi =3D 0;
> +			err =3D this->get_dpm_freq(this, argument, &argument);
> +			if (err) {
> +				pr_err("Failed to get DPM frequency for slice %u at DPM level %u: %u=
",
> +				       clock_slice_selector, dpm_level,
> +				       output->tableFreqMhz);
> +				this->dpm_enabled =3D false;
> +				return err;
> +			}
> +			this->dpm_table[clock_slice_selector][dpm_level].val =3D
> +				argument;
> +		}
> +		this->dpm_enabled =3D true;

[Severity: Medium]
Does aliasing argument as both input and output risk clobbering
input->clkSliceId across iterations if PMFW does not echo it in the
response?  Setting clkSliceId inside the inner loop avoids that.

Also, on error pr_err() logs output->tableFreqMhz (which is still 0)
instead of err and omits a trailing newline, and setting dpm_enabled =3D
true inside the outer loop publishes it before slices 1 and 2 are
populated.

[ ... ]

> +	/* loop ver the slices */
> +	for (slice =3D SAESMC_DAECLK; slice <=3D SAESMC_LCLK; slice++) {
> +		/* lookup the frequency table */
> +		resolved_freq_mhz[slice] =3D
> +			pmfw_ops.dpm_table[slice][dpm_level].f.tableFreqMhz;
> +		err =3D sae_set_slice_freq(slice, resolved_freq_mhz[slice],
> +					 &resolved_freq_mhz[slice]);

[Severity: Medium]
Can concurrent DPM updates interleave across slices and cause spurious
-ETIMEDOUT failures or inconsistent clock levels?  sae_set_dpm_level()
only locks per mailbox message inside pmfw_message_call(), not across the
whole set-and-poll sequence, and pmfw_ops.dpm_enabled is read and written
without locking (and published in pmfm_get_dpm_table() before
turnon_sae() and firmware loading complete).

[ ... ]

> +			if (current_freq =3D=3D resolved_freq_mhz[slice])
> +				break;

[Severity: Medium]
Can polling for exact equality against tableFreqMhz fail with -ETIMEDOUT
even when PMFW accepted the soft minimum?  SAESMC_MSG_SetSoftMinSae only
sets a lower bound and GetCurrentSaeFreq returns a rounded running
frequency, so a clock running above the minimum or differing by rounding
will stall 400 ms per slice and time out.

Also, sae_set_slice_freq() never writes to *resolved_freq_mhz, and
sae_set_dpm_level() (along with other PMFW helpers) returns hardcoded -1
(-EPERM) instead of a standard errno such as -EOPNOTSUPP or -ENODEV when
DPM is disabled.

> diff --git a/drivers/crypto/sae/src/amdsae_sysfs.c b/drivers/crypto/sae/s=
rc/amdsae_sysfs.c
> new file mode 100644
> index 0000000000000..56ffbd4e22a32
> --- /dev/null
> +++ b/drivers/crypto/sae/src/amdsae_sysfs.c

[ ... ]

> +static u32 tick2clock(u32 tick)
> +{
> +	return (tick * 100) / 96000;
> +}

[Severity: Low]
Can tick * 100 overflow 32-bit unsigned arithmetic when the SMN counter
exceeds 42,949,672 (for example, an all-1s read from a gated domain)?
Simplifying to tick / 960 avoids the overflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221202426.3881=
130-1-yingli12@amd.com?part=3D1
