Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204175;
	b=Q55U+wdst+2xEGOeOzqjMRlVe5XZYGB9/VJrXrAsT76FRUkIcrZZRW+kxqzNNPW9xmtr
	 WNCFeESuuijmsyYeYmZxxiwcgE0Fv1RruVrA7vQRhDo75L6qRWJTftF2BmqEX0mUaHw5o
	 jLAgOABXxG1dMAskBWz7WJl/dXz1Q+OJba6i4/YMc2p1BktqNB06SG+Q5Y5y+9RVUj1uO
	 7+chbDTSaf4VDd7nLffBlwGzZZEU6szNcTvr0S/Wc/AYcqEB01joTJEt/i7W3HIdqjp9j
	 kO5Z2IJw6Ym2Wt125sKf3Ljhch07XLlmrpy/E1NhcZTY0FfL6WyOGYZjqX+gm6lf84w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204175;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dPevjtl/OjTBZQEd5i29E46KODek5VAYwL9Jb7yUnEY=;
	b=RogqyMJjGBrHyTd5nCc0nER49qkMQ8lLRkLYsY4f55JjT6nZiK9deC+yZ8cVz1YY9rdm
	 TYFXtwXFURKEkBJbloJJ0Tiyc+O6j0S5FNTMQH+7f2wBh0aAE52yUVMoji2dT4yaNrhG3
	 Q6ZA5pA3M95okp6hBcRCsX62lbh744Uw26RTk1W8k0wk8uwLidpS4qu992Cm6cJ1XFIs2
	 4GUaHEbhRNLJbezX1wob0I9hUVvDyW2rBPsSpqau+ziloVRg6R1qzJkiz3kX3R82/o3Qr
	 UMMQcH7hS8YC5Pb4GS6dKkX1UtJtmi0RGs7KiC/SWGrSahtS3WKSZcKAlkNUWRk37ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6hMw5Li;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B0EF606A31A;
	Fri, 25 Dec 2026 13:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O6hMw5Li
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 740EA1F000D9;
	Fri, 25 Dec 2026 13:09:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798204175;
	bh=dPevjtl/OjTBZQEd5i29E46KODek5VAYwL9Jb7yUnEY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O6hMw5Livl2e2tuvbfW5+nRcrZ1BqdUZdQ5otwEWn/zINMi0G7U/W6UvnilEzzJXD
	 srgOOySGz3v1E+2u2BC+BUQ8neMpPDRTcO/IyY+COTbfqyg9POw/ZQ6XoE0SQ9owOT
	 l0U6Qylrb1HbHkACrt4JhQGHyFl1L4pmlhdhft+aHrTi+VXBHOUz3opG8X13+3vI6/
	 IkUOXJGGQrhIJ1hk5W8gWaG5ej66IWYEbCJZ+DUEBksKuf6YL/rxu3NUFxtfFtVmQ1
	 5YtvSVYKuBH5QtbKCKCR3nur8wqAMillVxpImnI2uM+/fVCLjYLTpC8yvlZTYEacCY
	 PDpT4hLerOCSw==
Message-ID: <sashiko-outbox-288262@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/6] crypto: mxs-dcp - Process the requests without a
 kernel thread
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tomas Paukrt" <tomaspaukrt@email.cz>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
Cc: "Eric Biggers" <ebiggers@kernel.org>, "Frank Li" <Frank.Li@nxp.com>, "Sascha
 Hauer" <s.hauer@pengutronix.de>, "Pengutronix Kernel Team" <kernel@pengutronix.de>, "Fabio
 Estevam" <festevam@gmail.com>, "Radu Solea" <radu.solea@nxp.com>, "Franck
 LENORMAND" <franck.lenormand@nxp.com>, "Leonard Crestez" <cdleonard@gmail.com>, "Marek
 Vasut" <marex@denx.de>, linux-crypto@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261225124926.3025114-6-tomaspaukrt@email.cz>
References: <20261225124926.3025114-1-tomaspaukrt@email.cz>
 <20261225124926.3025114-6-tomaspaukrt@email.cz>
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
Date: Fri, 25 Dec 2026 13:09:34 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] crypto: mxs-dcp: use-after-free of sdcp on probe failure or
  remove
- [Medium] crypto: mxs-dcp: active DMA slot overwritten after failed
  dcp_recover()
- [Medium] crypto: mxs-dcp: dcp_recover() busy-waits in softirq and
  resets with IRQs off
- [Medium] crypto: mxs-dcp: sdcp->lock held with BH disabled across DMA
  copies and syncs
- [Low] crypto: mxs-dcp: dcp_chan_fail() fails unrelated pre-prepared
  lookahead request
--

commit e2219d16c21fc1d108c8d0581c1899d0904add71
Author: Tomas Paukrt <tomaspaukrt@email.cz>

crypto: mxs-dcp - Process the requests without a kernel thread

This commit replaces the per-channel kernel thread in mxs-dcp with direct
submission from caller context and a BH work item driven by the interrupt
handler, preparing up to two transfers per channel in advance.

> diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
> index 0e9eb81ac8a3d..c1f7842972a16 100644
> --- a/drivers/crypto/mxs-dcp.c
> +++ b/drivers/crypto/mxs-dcp.c

[ ... ]

> +/* Fail the requests of the channel, called with the lock held. */
> +static void dcp_chan_fail(struct dcp *sdcp, int chan, int err,
> +			  struct dcp_done *done)
> +{
> +	struct dcp_channel *ch =3D &sdcp->chan[chan];
> +	struct dcp_slot *slot;
> +	unsigned int i;
> +
> +	for (i =3D 0; i < ch->count; i++) {
> +		slot =3D &ch->slot[(ch->first + i) % DCP_NR_SLOTS];
> +		if (slot->last)
> +			dcp_done_add(done, slot->req, err);
>  	}
> +	if (ch->req)
> +		dcp_done_add(done, ch->req, err);

[Severity: Low]
Can dcp_chan_fail() fail an unrelated request that was pre-prepared in the
second lookahead slot?

When the active transfer in ch->slot[ch->first] finishes preparing its
request, dcp_chan_fill() pre-prepares the next request from ch->queue into
the second slot without submitting it to the hardware.  If the active
transfer then fails with -EIO or -ETIMEDOUT, dcp_chan_fail() completes that
unrelated lookahead request with the same error, while requests still
waiting in ch->queue are dequeued and run normally right afterward.

[ ... ]

> +	ret =3D dcp_wait_idle(sdcp);

[ ... ]

> +	spin_lock_irq(&sdcp->irq_lock);
> +	if (!ret)
> +		ret =3D dcp_init_hw(sdcp);
> +	sdcp->reset_failed =3D ret;
> +	sdcp->irq_stat =3D 0;
> +	spin_unlock_irq(&sdcp->irq_lock);

[Severity: Medium]
Should dcp_recover() busy-wait and reset the block from softirq context
with local interrupts disabled?

mxs_dcp_done_work() runs on system_bh_wq while holding sdcp->lock.
dcp_wait_idle() busy-polls MXS_DCP_STAT for up to 1 ms via
readl_poll_timeout_atomic(), and dcp_init_hw() -> stmp_reset_block() then
runs under spin_lock_irq(&sdcp->irq_lock) with udelay(1) calls and up to
four 1024-iteration MMIO polling loops while hard IRQs are off.  On the
single-core i.MX SoCs using this driver, a wedged transfer stalls
scheduling, timers, softirqs, and unrelated interrupts for over 1 ms.

Similarly, mxs_dcp_quiesce() holds spin_lock_bh(&sdcp->lock) across
dcp_wait_idle() and stmp_reset_block() even though sdcp->dead is already
set and the IRQs, timers, and done_work have already been stopped.
Offloading recovery to a sleepable work item and moving the reset outside
sdcp->lock in mxs_dcp_quiesce() would avoid these stalls.

[ ... ]

> +	for (chan =3D 0; chan < DCP_MAX_CHANS; chan++) {
> +		ch =3D &sdcp->chan[chan];
> +		if (!ch->ops)
> +			continue;
> +
> +		dcp_chan_fill(sdcp, chan, &done);
> +
> +		if (ch->busy && !timer_pending(&ch->timer))
> +			mod_timer(&ch->timer, ch->started +
> +				  msecs_to_jiffies(DCP_TIMEOUT_MS));
>  	}

[Severity: Medium]
Can dcp_chan_fill() overwrite an active DMA slot when dcp_recover() leaves
sdcp->reset_failed set?

When dcp_wait_idle() times out or dcp_init_hw() fails, dcp_recover() sets
sdcp->reset_failed after dcp_chan_fail() has cleared ch->count while
leaving ch->first unchanged.  Neither this loop nor dcp_enqueue() checks
sdcp->reset_failed, so the next queued or incoming request selects
ch->slot[ch->first] -- the same slot the unfinished DMA transfer may still
be executing.

mxs_dcp_aes_prepare() then overwrites slot->in_buf, slot->hw->payload, and
slot->hw->desc and syncs slot->out_phys, while dcp_chan_start() writes
MXS_DCP_CH_N_CMDPTR and MXS_DCP_CH_N_SEMA while the prior transfer is
still in flight or the block is stuck in reset.  Skipping slot preparation
and channel register writes while sdcp->reset_failed is set would avoid
corrupting the active DMA state.

[ ... ]

> +	spin_lock_bh(&sdcp->lock);
> +
> +	if (unlikely(sdcp->dead)) {
> +		ret =3D -ENODEV;
> +	} else if (ch->req || ch->queue.qlen || ch->count =3D=3D DCP_NR_SLOTS) {
> +		ret =3D crypto_enqueue_request(&ch->queue, req);
> +		if (!ch->req && ch->count < DCP_NR_SLOTS)
> +			queue_work(system_bh_wq, &sdcp->done_work);
> +	} else {
> +		/* Start the request directly from the context of the caller. */
> +		ch->req =3D req;
> +		dcp_chan_fill(sdcp, chan, NULL);
>  	}
> =20
> +	spin_unlock_bh(&sdcp->lock);

[Severity: Medium]
Does holding the unified sdcp->lock with BH disabled across bounce-buffer
copies and DMA cache syncs introduce a preemption and softirq latency
regression?

Previously, per-channel spinlocks only protected queue operations while
bounce-buffer copies and DMA cache maintenance ran in preemptible kthread
context.  Here, dcp_enqueue() holds spin_lock_bh(&sdcp->lock) across up to
two mxs_dcp_aes_prepare() calls (up to 8 KiB of scatterwalk copies into
coherent memory and cache invalidations), and mxs_dcp_done_work() holds
sdcp->lock in softirq context across both dcp_chan_done() and
dcp_chan_fill() (up to 12 KiB of copies and DMA syncs in one critical
section).

On low-power single-core i.MX SoCs, this adds tens to hundreds of
microseconds of non-preemptible, BH-disabled latency on normal
multi-kilobyte crypto workloads and serializes future channels on the same
lock.

[ ... ]

> -err_destroy_aes_thread:
> -	kthread_stop(sdcp->thread[DCP_CHAN_CRYPTO]);
> +err_clear_global:
> +	mxs_dcp_quiesce(sdcp);
> +	global_sdcp =3D NULL;
> =20
>  	return ret;
>  }
> @@ -782,7 +1110,7 @@ static void mxs_dcp_remove(struct platform_device *p=
dev)
>  	if (sdcp->caps & MXS_DCP_CAPABILITY1_AES128)
>  		crypto_unregister_skciphers(dcp_aes_algs, ARRAY_SIZE(dcp_aes_algs));
> =20
> -	kthread_stop(sdcp->thread[DCP_CHAN_CRYPTO]);
> +	mxs_dcp_quiesce(sdcp);
> =20
>  	platform_set_drvdata(pdev, NULL);

[Severity: Medium]
Can sdcp be freed by devres while a concurrent dcp_enqueue() caller is
still using it?

crypto_unregister_skciphers() does not wait for already-allocated
transforms (such as cryptomgr_test or an AF_ALG user) to be released before
returning.  mxs_dcp_aes_enqueue() loads global_sdcp without any lock, RCU
read-side protection, or reference count, while both err_clear_global and
mxs_dcp_remove() clear global_sdcp only after mxs_dcp_quiesce() and return
immediately so devres frees sdcp:

CPU0                              CPU1
mxs_dcp_probe()
  crypto_register_skciphers()
  ... fails after alg 0 ...
                                  mxs_dcp_aes_enqueue()
                                    sdcp =3D global_sdcp;
                                    dcp_enqueue(sdcp, ...)
                                      if (unlikely(!sdcp))
  mxs_dcp_quiesce(sdcp)
  global_sdcp =3D NULL;
  return ret;
  devres_release_all() -> kfree(sdcp)
                                      spin_lock_bh(&sdcp->lock)
                                        <-- use-after-free

Clearing global_sdcp before mxs_dcp_quiesce(), reading it under
rcu_read_lock() in dcp_enqueue(), and calling synchronize_rcu() before
returning from probe failure or remove would prevent the use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225124926.3025=
114-1-tomaspaukrt@email.cz?part=3D5
