Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830504;
	b=4/ZJb0+HCU5Bm6Fttw2T8iPRsQul4/PXjFp2EY31asvWaja+WenihMFnYBiR6ytN09nl
	 8CZAnRCNQ0GNbiGjqDOSb8BuzhkWcey7Vkuaz0uAvfrXIeeIjoHuS2jCLm/ZC/wBMakAx
	 uSvM/3UxLFHDKQqu7zGiFsTYKg9r/tZqiAmhYCjY+3SU/heJ46kud+ev95hWfFsdcsaQc
	 kY0kIdyVbwOU2OxD6iwTL2+jam2UqxZlzJa0bd8TiAQLLpcQRMJLdyiZ+7wDddwuNM3Fa
	 2hWjxnnQpVV8IOHxWrNeReyW5ZfO31k88Jm3n/bb8QObe6F1kJlEBahGbo2H/XnaFhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830504;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mERiuylbV6vCxtFus8UCcfQpoCiUPUgE9Dq72LNmW6s=;
	b=X0BrQudgRp4WhoUVNByRyR0XWTwvJALCXXI43F3Sp4P21ZLjCtakyIbbEKZ8/PhW1bOf
	 n6HthBvG2pcRf6NF3dLG0osrB2OUH8MvZONvNy2t1jV4NrqGIbLZDeeybByr7X2me/PRM
	 /Lh2+MZy54jAOHt4mwf43V9FMm2l4nHqhMQRBzBdYA6+TgYgruZXoet3c8x/SVxFPUKgK
	 1AUV6fR2ZQ7hA8CueI7SvzOu8BW3nSY19EEVb0cDmAgkpffiteui9kIx1yXF4bFMvmAkI
	 iK0HZMexzhrJwtvh2LMJABIJSeRibyQ7Y6JO1WoEUWe51pd7MmeEZKioD+z/i/slpMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WAUlKyIP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B40606A330;
	Wed,  9 Dec 2026 15:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WAUlKyIP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 699E31F0092B;
	Wed,  9 Dec 2026 15:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830504;
	bh=mERiuylbV6vCxtFus8UCcfQpoCiUPUgE9Dq72LNmW6s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WAUlKyIPv5XXzuQRBgNJqkwGxukz6ESdEBEcYvNRSjM70dTsCUhFnyqtUv9hVH0Ow
	 mbfhjvG9r3ajl5i0b6cJuaLPha8yt7Jqte5aJu5mpMrnInmkO77FHcEIB/jo73dvC8
	 sgWsxn+Ewqn8vqrAeOg+PdrLD1qaWmsLcBAII9JAL0D8LU7cPOoAL0SSQ+rjHfYtw8
	 M1SzZjdQ9C0uZE4E4hYEybxzwbwbesplZezi8O9+SeexyfY2JFEbwljkGak3sT+eUK
	 R1QS9PLv6N80PSNfdQ+yWCeW49cwOG05evDMyoqRqVZXTUoJgPHdRUX6bIrejoiUz/
	 lqJ0PFqfSTlgA==
Message-ID: <sashiko-outbox-259060@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v25 03/11] dmaengine: qcom: bam_dma: add support for BAM
 locking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>, "Vinod
 Koul" <vkoul@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Thara
 Gopinath" <thara.gopinath@gmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, "Udit Tiwari" <quic_utiwari@quicinc.com>, "Md
 Sadre Alam" <mdalam@qti.qualcomm.com>, "Dmitry Baryshkov" <lumag@kernel.org>, "Manivannan
 Sadhasivam" <mani@kernel.org>, "Stephan Gerhold" <stephan.gerhold@linaro.org>, "Bjorn
 Andersson" <andersson@kernel.org>, "Mukesh Kumar Savaliya" <mukesh.savaliya@oss.qualcomm.com>, "Kuldeep
 Singh" <kuldeep.singh@oss.qualcomm.com>, "Konrad Dybcio" <konradybcio@kernel.org>, "Peter
 Ujfalusi" <peter.ujfalusi@gmail.com>, "Michal Simek" <michal.simek@amd.com>, "Frank
 Li" <Frank.Li@kernel.org>, "Andy Gross" <agross@codeaurora.org>, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: dmaengine@vger.kernel.org, linux-crypto@vger.kernel.org, brgl@kernel.org, "Bartosz
 Golaszewski" <bartosz.golaszewski@linaro.org>
In-Reply-To: <20261209-qcom-qce-cmd-descr-v25-3-06fa78ed43f7@oss.qualcomm.com>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
 <20261209-qcom-qce-cmd-descr-v25-3-06fa78ed43f7@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 15:35:03 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] dmaengine: bam_dma: hardirq UAF/NULL deref of fifo_virt in
  process_channel_irqs()
- [High] dmaengine: bam_dma: bam_dma_terminate_all() skips reset on open
  LOCK or UNLOCK
- [Medium] dmaengine: bam_dma: stale locking_enabled after
  bam_free_chan() causes DMA UAF
- [Medium] dmaengine: bam_dma: bam_slave_config() races with DMA reads
  and violates DMA sync
- [Medium] dmaengine: bam_dma: bam_dma_remove() leaks per-channel
  lock_ce and DMA mapping
- [Medium] dmaengine: bam_dma: premature UNLOCK emitted mid-transfer on
  split async_desc
- [Medium] dmaengine: qcom: bam_dma: uncached WC FIFO reads in IRQ hot
  path
- [Medium] dmaengine: qcom: bam_dma: in-flight UNLOCK untracked after
  desc completion
- [Low] dmaengine: bam_dma: commit message contradicts bam_start_dma()
  UNLOCK timing
- [Low] dmaengine: bam_dma: bam_slave_config() relies on deprecated
  direction field
- [Low] dmaengine: bam_dma: peripheral_config overrides maintainer API
  direction
--

commit 38a1580280efde20856a8134472a1349812f152d
Author: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

dmaengine: qcom: bam_dma: add support for BAM locking

This commit adds support for BAM pipe locking on TX channels by accepting
a peripheral scratchpad register address via dma_slave_config and writing
dummy LOCK and UNLOCK command descriptors directly into the BAM descriptor
FIFO around queued transfers.

> Once the transaction is done (no more issued descriptors),
> issue one more dummy descriptor with the UNLOCK bit.
>
> We *must* wait until the transaction is signalled as done because we
> must not perform any writes into config registers while the engine is
> busy.

[Severity: Low]
Does this description match how bam_start_dma() schedules the UNLOCK
descriptor?

bam_start_dma() does not wait for completion interrupts or for
bchan->desc_list to drain; whenever the FIFO has space it appends
DESC_FLAG_UNLOCK | DESC_FLAG_INT in the same BAM_P_EVNT_REG submission as
the client descriptors.  Hardware waiting via DESC_FLAG_NWD is only
enabled in bam_prep_slave_sg() when the client passes DMA_PREP_FENCE,
which is neither enforced here nor documented on struct bam_config
(though the in-tree QCE caller passes DMA_PREP_FENCE on its TX transfers).

> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> index a501bc009b24b..5d38f39dd0cf3 100644
> --- a/drivers/dma/qcom/bam_dma.c
> +++ b/drivers/dma/qcom/bam_dma.c

[ ... ]

> @@ -644,6 +658,13 @@ static void bam_free_chan(struct dma_chan *chan)
>  		    bchan->fifo_phys);
>  	bchan->fifo_virt =3D NULL;
> =20
> +	if (bchan->lock_ce) {
> +		dma_unmap_single(bdev->dev, bchan->lock_ce_phys,
> +				 sizeof(*bchan->lock_ce), DMA_TO_DEVICE);
> +		kfree(bchan->lock_ce);
> +		bchan->lock_ce =3D NULL;
> +	}
> +

[Severity: Medium]
Does this leave bchan->locking_enabled set after freeing and unmapping
bchan->lock_ce?

If the channel is later re-allocated and used without a succeeding
bam_slave_config() call, bam_start_dma() still enters the locking path and
writes the stale unmapped bchan->lock_ce_phys into the FIFO, causing a DMA
use-after-free or IOMMU fault.  Clearing bchan->locking_enabled and
bchan->lock_ce_phys here would prevent that.

[Severity: Medium]
Does bam_dma_remove() leak bchan->lock_ce and its DMA mapping on driver
unbind?

dma_async_device_unregister() does not invoke bam_free_chan(), which is
why bam_dma_remove() manually loops over the channels to free fifo_virt,
but it omits dma_unmap_single() and kfree() for lock_ce.

> @@ -675,10 +696,51 @@ static void bam_free_chan(struct dma_chan *chan)
>  static int bam_slave_config(struct dma_chan *chan,
>  			    struct dma_slave_config *cfg)
>  {
> +	struct bam_config *peripheral_cfg =3D cfg->peripheral_config;
>  	struct bam_chan *bchan =3D to_bam_chan(chan);
> +	const struct bam_device_data *bdata =3D bchan->bdev->dev_data;

[Severity: Low]
As reported by Vinod Koul on v21 [1], should pipe-locking configuration
use descriptor metadata rather than dma_slave_config->peripheral_config?

This patch introduces struct bam_config through peripheral_config without
recorded maintainer sign-off reversing that v21 API direction.

> +	if (bdata->pipe_lock_supported && peripheral_cfg) {
> +		if (cfg->direction !=3D DMA_MEM_TO_DEV)
> +			return -EINVAL;

[Severity: Low]
Does this add a new dependency on the deprecated
dma_slave_config.direction field?

include/linux/dmaengine.h and Documentation/driver-api/dmaengine/provider.r=
st
mark cfg->direction as deprecated in favor of the direction argument to
device_prep_slave_sg().  Checking direction in bam_prep_slave_sg() when
pipe locking is enabled would avoid rejecting compliant clients that omit
cfg->direction.

> +		if (bchan->bam_locked)
> +			return -EBUSY;
> +
> +		if (!bchan->lock_ce) {
> +			bchan->lock_ce =3D kmalloc_obj(*bchan->lock_ce, GFP_ATOMIC);
> +			if (!bchan->lock_ce)
> +				return -ENOMEM;
> +
> +			bchan->lock_ce_phys =3D dma_map_single(bchan->bdev->dev, bchan->lock_=
ce,
> +							     sizeof(*bchan->lock_ce),
> +							     DMA_TO_DEVICE);
> +			if (dma_mapping_error(bchan->bdev->dev, bchan->lock_ce_phys)) {
> +				kfree(bchan->lock_ce);
> +				bchan->lock_ce =3D NULL;
> +				return -ENOMEM;
> +			}
> +		}
> +
> +		bam_prep_ce_le32(bchan->lock_ce, peripheral_cfg->lock_scratchpad_addr,
> +				 BAM_WRITE_COMMAND, 0);
> +		dma_sync_single_for_device(bchan->bdev->dev, bchan->lock_ce_phys,
> +					   sizeof(*bchan->lock_ce), DMA_TO_DEVICE);
> +		bchan->locking_enabled =3D true;

[Severity: Medium]
Can bam_slave_config() overwrite bchan->lock_ce while BAM hardware is
still reading it?

bam_start_dma() clears bchan->bam_locked immediately upon writing UNLOCK
to the software FIFO, before BAM_P_EVNT_REG is even written.  Checking
bchan->bam_locked therefore misses in-flight LOCK and UNLOCK descriptors
in the FIFO, allowing a reconfiguration call to race with hardware DMA
reads of bchan->lock_ce_phys.

Also, on first allocation, kmalloc_obj() leaves bchan->lock_ce
uninitialized when passed to dma_map_single(), and bam_prep_ce_le32() then
writes to the device-owned streaming DMA buffer without calling
dma_sync_single_for_cpu().  Populating lock_ce before dma_map_single() and
syncing for CPU before later updates would avoid KMSAN warnings and
streaming DMA ownership violations.

[ ... ]

> @@ -878,6 +940,8 @@ static u32 process_channel_irqs(struct bam_device *bd=
ev)
> =20
>  	for (i =3D 0; i < bdev->num_channels; i++) {
>  		struct bam_chan *bchan =3D &bdev->channels[i];
> +		struct bam_desc_hw *fifo =3D PTR_ALIGN(bchan->fifo_virt,
> +						sizeof(struct bam_desc_hw));
> =20
>  		if (!(srcs & BIT(i)))
>  			continue;
> @@ -899,10 +963,17 @@ static u32 process_channel_irqs(struct bam_device *=
bdev)
>  		if (offset < bchan->head)
>  			avail--;
> =20
> -		list_for_each_entry_safe(async_desc, tmp,
> -					 &bchan->desc_list, desc_node) {
> -			/* Not enough data to read */
> -			if (avail < async_desc->xfer_len)
> +		for (;;) {
> +			/* Skip over lock descriptors in the FIFO */
> +			while (avail > 0 && (le16_to_cpu(fifo[bchan->head].flags) &
> +					      DESC_FLAG_LOCK_MASK)) {
> +				bchan->head =3D (bchan->head + 1) % MAX_DESCRIPTORS;
> +				avail--;
> +			}

[Severity: High]
Can process_channel_irqs() dereference a freed or NULL bchan->fifo_virt in
hardirq context when a channel is released after a locked transfer?

Every locked transfer appends a trailing DESC_FLAG_UNLOCK | DESC_FLAG_INT
descriptor that is not tracked on bchan->desc_list, so bchan->desc_list
becomes empty as soon as the final client descriptor completes.
bam_free_chan() then resets the pipe and frees fifo_virt before masking
the pipe IRQ and without synchronize_irq():

CPU0 (bam_free_chan)              CPU1 (<hardirq> process_channel_irqs)
list_empty(&bchan->desc_list)
  /* true; UNLOCK IRQ pending */
lock(&bchan->vc.lock)
  bam_reset_channel(bchan)
    /* BAM_P_SW_OFSTS -> 0,
       bchan->head still > 0 */
unlock(&bchan->vc.lock)
                                  fifo =3D PTR_ALIGN(bchan->fifo_virt, ...)
dma_free_wc(..., fifo_virt, ...)
bchan->fifo_virt =3D NULL
                                  lock(&bchan->vc.lock)
                                  offset =3D BAM_P_SW_OFSTS / 8  /* 0 */
                                  avail > 0
                                  fifo[bchan->head].flags
                                    <-- use-after-free

Depending on timing, CPU1 either reads freed DMA memory or dereferences
NULL in hardirq context.  Masking and synchronizing the pipe IRQ before
freeing fifo_virt, reading fifo_virt under vc.lock, and resetting
bchan->head in bam_reset_channel() would prevent this race.

[Severity: Medium]
Does this loop introduce uncached DMA reads in the hardirq hot path for
all BAM channels?

bchan->fifo_virt is allocated with dma_alloc_wc() (uncached Normal-NC
memory on non-coherent ARM/ARM64 SoCs) and was previously write-only from
the CPU.  Reading fifo[bchan->head].flags unconditionally under vc.lock on
every completion regresses IRQ latency even on RX channels and non-locking
clients; guarding the check on bchan->lock_ce (or tracking lock slots in
cached memory) would avoid it when locking is not used.

[ ... ]

> @@ -1134,11 +1229,24 @@ static void bam_start_dma(struct bam_chan *bchan)
>  		list_add_tail(&async_desc->desc_node, &bchan->desc_list);
>  	}
> =20
> +	/*
> +	 * Close the bracket once there is no more client work queued. The
> +	 * UNLOCK is flagged for an interrupt so process_channel_irqs() is
> +	 * guaranteed to observe its completion and retire it from the FIFO
> +	 * promptly, instead of leaving bchan->head to lag until a later
> +	 * bracket's skip-loop catches up with it.
> +	 */
> +	if (bchan->bam_locked && !vd && !IS_BUSY(bchan)) {
> +		bam_fifo_write_lock(bchan, DESC_FLAG_UNLOCK | DESC_FLAG_INT);
> +		bchan->bam_locked =3D false;
> +	}

[Severity: Medium]
Can this emit DESC_FLAG_UNLOCK in the middle of a split bam_async_desc
transfer?

When an async_desc has more descriptors than available FIFO space, the
while loop removes it from vc.desc_issued and puts it on bchan->desc_list
with num_desc > xfer_len.  If an earlier descriptor on bchan->desc_list
completes first, process_channel_irqs() frees FIFO space without returning
the split descriptor to vc.desc_issued, so dma_tasklet() invokes
bam_start_dma() with vd =3D=3D NULL and !IS_BUSY(bchan) and queues UNLOCK
behind the partial chunk, releasing the pipe lock mid-transaction.

[Severity: Medium]
As reported by Stephan Gerhold on v24 [2], can the client completion
callback fire while the trailing UNLOCK descriptor is still in flight?

The final client descriptor still requests an interrupt (DESC_FLAG_EOT or
DESC_FLAG_INT), so process_channel_irqs() calls vchan_cookie_complete()
and empties bchan->desc_list before the trailing UNLOCK | DESC_FLAG_INT
descriptor completes its scratchpad register write.  Because UNLOCK is not
tracked on bchan->desc_list and bchan->bam_locked is already cleared, the
client can immediately drop runtime PM clocks (for example in QCE's
qce_async_request_done()) or call dmaengine_terminate_sync() while BAM
hardware is still executing the UNLOCK write.

> @@ -1161,8 +1269,11 @@ static void dma_tasklet(struct tasklet_struct *t)
> =20
>  		guard(spinlock_irqsave)(&bchan->vc.lock);
> =20
> -		if (!list_empty(&bchan->vc.desc_issued) && !IS_BUSY(bchan))
> -			bam_start_dma(bchan);
> +		/*
> +		 * bam_start_dma() bails out early if the channel is busy or has
> +		 * neither issued descriptors nor an open LOCK bracket to close.
> +		 */
> +		bam_start_dma(bchan);
>  	}
> =20
>  }

[Severity: High]
As reported by Stephan Gerhold on v24 [2], can bam_dma_terminate_all()
leave an open LOCK bracket or pending UNLOCK active?

bam_dma_terminate_all() only calls bam_chan_init_hw() to reset the pipe
when bchan->desc_list is non-empty:

drivers/dma/qcom/bam_dma.c:bam_dma_terminate_all() {
	...
	if (!list_empty(&bchan->desc_list)) {
		async_desc =3D list_first_entry(&bchan->desc_list,
					      struct bam_async_desc, desc_node);
		bam_chan_init_hw(bchan, async_desc->dir);
	}
	...
}

If a locked transfer filled the FIFO so UNLOCK was deferred and
process_channel_irqs() empties bchan->desc_list before terminate_all()
runs, bchan->bam_locked stays true.  Subsequent bam_slave_config() calls
then fail with -EBUSY, and the scheduled dma_tasklet() still calls
bam_start_dma() to write an UNLOCK descriptor after termination; during
bam_dma_remove() on !CONFIG_PM kernels, where fifo_virt is freed before
tasklet_kill(&bdev->task), that write becomes a use-after-free on
fifo_virt.

[1] https://lore.kernel.org/r/alepDnRJmRLbFGRQ@vaman
[2] https://lore.kernel.org/r/amNf-bljjasmTKn_@linaro.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-qcom-qce-c=
md-descr-v25-0-06fa78ed43f7@oss.qualcomm.com?part=3D3
