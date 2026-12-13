Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204625;
	b=FnFnXrVDxdcAu2RLzdRuTWyYWTURgPoF6p+WJ3NoAs0BTNKsqTCgSTU0DjZlyLA1zqq9
	 GNzySNR2fNvL2nbmHQvwNFIG5NgG4vIbnBL2+TyEKg8NzS0L3oAQVFR5Iz1wkM8DJyEGh
	 I7zXDOQweAu38umwMD9B3QS8TrnXENts3w2HaI0hfGl3h6zUCQdyH+9VMlQYMvXo5j5py
	 I03a0ZsLKIcCNBY8NW5TjSGd6NqevtZUBOob3LL9Cti/4QTFMKKk+v9tgZYwpBQJVgYZ9
	 OnZmuOAcsl4UkvhkKqCYTtPBQKqEb/B5TWz81wDF90Ao+rpn2DBNt+O4CFHX3M3/L1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204625;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kMFIVwXavRWn1VCrihpk0UtpMpNGN2p9zrVVhD/WeU8=;
	b=aJxRPZ6UFHsReAQyYRlE3rqtzHYyuA6OMhEIz9Q8OhQEpWVXrWl3oHQYefPLL0pXc8Z8
	 icY12pvK5uAe8IMb1pzMWhv9euzNyJDpGcu+G+scSrnyTMWYcj8Yy9Z8kC1C6hsMcgX12
	 O/GmNgEWWmvpZo677kKz/qeyjRC5YjHeYmgi71S+dMe3lJqOW4VZG95OUu1hFu0dHDoAl
	 Jd09yEKbrp+ve/VTSNZBdL3MFa7/IOq3x6cO0DjWP6xomdeMprLnPJ7YoFiQ8q19ZNqVn
	 LfoPQSM0sNqIQgp1RS854bPU6HxGA0dhhhRzb1TJaQq/Q+FBDCGd3nKnpI0Etj+bMFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCA1RK+H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2AB8606A31D;
	Sun, 13 Dec 2026 23:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PCA1RK+H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEB0E1F00936;
	Sun, 13 Dec 2026 23:30:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797204625;
	bh=kMFIVwXavRWn1VCrihpk0UtpMpNGN2p9zrVVhD/WeU8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PCA1RK+HsLWuZRRKDnaWRNSK74gVmT+XSvnHX536UY2fwVA0H9I7TDfM8/053czYE
	 m7KWZ6NIjbqtyIwSO45uUVQ9PUQoOssJyG35NjN4TQy1lH2px9t5qdU98bUO+Tvr/P
	 AhlyAd2eGJUJ3TxFqHrG97+mr/W5dBHLIgrw5FKIqPXCNz+AHMIA0wgQm/xmXnZ2cD
	 9CRhjVg9DQ2YQFZ0+pBkn0Z2Bho2rJRV212YPGBp6P+AYxiYlnrOszKqgzIVBFDeHq
	 05oKtFEGuBbOS0NOsJIB3Nps3HPHdWmbE26EDBKBFBfOU/asCWx0Nk8G8MmNLSeCvn
	 A3las6Us6UJzg==
Message-ID: <sashiko-outbox-267450@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] crypto: mxs-dcp - Process AES requests without a
 kernel thread
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tomas Paukrt" <tomaspaukrt@email.cz>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
Cc: "Frank Li" <Frank.Li@nxp.com>, "Sascha Hauer" <s.hauer@pengutronix.de>, "Pengutronix
 Kernel Team" <kernel@pengutronix.de>, "Fabio Estevam" <festevam@gmail.com>, "Radu
 Solea" <radu.solea@nxp.com>, "Franck LENORMAND" <franck.lenormand@nxp.com>, "Leonard
 Crestez" <cdleonard@gmail.com>, linux-crypto@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261213231310.397182-5-tomaspaukrt@email.cz>
References: <20261213231310.397182-1-tomaspaukrt@email.cz>
 <20261213231310.397182-5-tomaspaukrt@email.cz>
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
Date: Sun, 13 Dec 2026 23:30:24 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] crypto: mxs-dcp: timeout vs IRQ race on irq_stat in
  mxs_dcp_done_work()
- [Medium] crypto: mxs-dcp: concurrent IRQ race on MXS_DCP_STAT in
  mxs_dcp_irq()
- [Medium] crypto: mxs-dcp: UAF in mxs_dcp_quiesce() due to active devm
  IRQs
- [Medium] crypto: mxs-dcp: missing done_work cancel on early
  mxs_dcp_probe() error
- [Medium] crypto: mxs-dcp: mxs_dcp_quiesce() races reset with MMIO and
  leaves IRQ UAF
- [Medium] crypto: mxs-dcp: mxs_dcp_quiesce() abandons in-flight and
  queued AES requests
- [Medium] crypto: mxs-dcp: dcp_chan_fill() stalls idle start until all
  slots prepared
- [Medium] crypto: mxs-dcp: sdcp->lock held with BH disabled across DMA
  copies and syncs
--

commit 46775e72b1f0b53202d0c7a934940d51230abf6f
Author: Tomas Paukrt <tomaspaukrt@email.cz>

crypto: mxs-dcp - Process AES requests without a kernel thread

This commit replaces the AES channel kernel thread with direct submission
from the caller context and a BH work item triggered by the interrupt
handler and a timeout timer.  It also adds two-slot pipelining for AES
transfers, a shared spinlock, and a block reset on teardown.

> diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
> index 25d3e5c1862de..e029864bf5e65 100644
> --- a/drivers/crypto/mxs-dcp.c
> +++ b/drivers/crypto/mxs-dcp.c

[ ... ]

> @@ -216,214 +302,295 @@ static int mxs_dcp_start_dma(struct dcp_async_ctx=
 *actx)

[ ... ]

> +static void dcp_chan_fill(struct dcp *sdcp, int chan, struct dcp_done *d=
one)
> +{
> +	struct dcp_channel *ch =3D &sdcp->chan[chan];
> +	struct crypto_async_request *backlog;
> +	struct dcp_slot *slot;
> +
> +	while (ch->count < DCP_NR_SLOTS) {
> +		if (!ch->req) {
> +			if (!done)
> +				break;
> +
> +			backlog =3D crypto_get_backlog(&ch->queue);
> +			ch->req =3D crypto_dequeue_request(&ch->queue);
> +			if (backlog)
> +				dcp_done_add(done, backlog, -EINPROGRESS);
> +			if (!ch->req)
> +				break;
> +		}
> =20
> -	desc->control1 =3D MXS_DCP_CONTROL1_CIPHER_SELECT_AES128;
> +		slot =3D &ch->slot[(ch->first + ch->count) % DCP_NR_SLOTS];
> +		slot->req =3D ch->req;
> +		ch->ops->prepare(sdcp, slot);
> +		ch->count++;
> =20
> -	if (rctx->ecb)
> -		desc->control1 |=3D MXS_DCP_CONTROL1_CIPHER_MODE_ECB;
> -	else
> -		desc->control1 |=3D MXS_DCP_CONTROL1_CIPHER_MODE_CBC;
> +		if (slot->last)
> +			ch->req =3D NULL;
> +	}
> =20
> -	if (key_referenced)
> -		desc->control1 |=3D sdcp->coh->aes_key[0] << MXS_DCP_CONTROL1_KEY_SELE=
CT_SHIFT;
> +	if (!ch->busy && ch->count)
> +		dcp_chan_start(sdcp, chan);
> +}

[Severity: Medium]
Does dcp_chan_fill() leave the hardware idle while preparing the second slot
when starting from an idle channel?

For a multi-chunk AES request larger than 4096 bytes, the loop prepares both
slots (copying up to 8 KB into coherent memory and syncing both output
buffers) before calling dcp_chan_start().  Starting the channel inside the
loop right after ch->count++ when !ch->busy would overlap hardware DMA for
the first slot with CPU preparation of the second.

[ ... ]

> +static void mxs_dcp_done_work(struct work_struct *work)
> +{
> +	struct dcp *sdcp =3D container_of(work, struct dcp, done_work);
> +	struct dcp_done done =3D { };
> +	struct dcp_channel *ch;
> +	unsigned int stat;
> +	int chan, ret;
> =20
> -	const int out_off =3D DCP_BUF_SZ;
> -	uint8_t *in_buf =3D sdcp->coh->aes_in_buf;
> -	uint8_t *out_buf =3D sdcp->aes_out_buf;
> +	spin_lock(&sdcp->lock);
> =20
> -	uint32_t dst_off =3D 0;
> -	uint8_t *src_buf =3D NULL;
> -	uint32_t last_out_len =3D 0;
> +	stat =3D atomic_xchg(&sdcp->irq_stat, 0);
> =20
> -	uint8_t *key =3D sdcp->coh->aes_key;
> +	for (chan =3D 0; chan < DCP_MAX_CHANS; chan++) {
> +		ch =3D &sdcp->chan[chan];
> +		if (!ch->busy)
> +			continue;
> =20
> -	int ret =3D 0;
> -	unsigned int i, len, clen, tlen =3D 0;
> -	int init =3D 0;
> -	bool limit_hit =3D false;
> +		if (stat & BIT(chan)) {
> +			ret =3D dcp_chan_done(sdcp, chan, &done);
> +			if (ret)
> +				dcp_chan_fail(sdcp, chan, ret, &done);
> +		} else if (time_after_eq(jiffies, ch->started + DCP_TIMEOUT)) {
> +			dev_err(sdcp->dev,
> +				"Channel %i timeout (DCP_STAT=3D0x%08x)\n",
> +				chan, readl(sdcp->base + MXS_DCP_STAT));
> +			dcp_chan_fail(sdcp, chan, -ETIMEDOUT, &done);
> +		}
> +	}
> =20
> -	actx->fill =3D 0;
> +	for (chan =3D 0; chan < DCP_MAX_CHANS; chan++) {
> +		ch =3D &sdcp->chan[chan];
> +		if (!ch->ops)
> +			continue;
> =20
> -	/* Copy the key from the temporary location. */
> -	memcpy(key, actx->key, actx->key_len);
> +		dcp_chan_fill(sdcp, chan, &done);

[Severity: Medium]
Can a channel timeout race with mxs_dcp_irq() on sdcp->irq_stat and
prematurely complete the next AES request?

mxs_dcp_done_work()                  mxs_dcp_irq()
  atomic_xchg(&sdcp->irq_stat, 0)
                                       stat =3D readl(MXS_DCP_STAT)
                                       writel(stat, MXS_DCP_STAT_CLR)
  time_after_eq(jiffies, ...)
  dcp_chan_fail()
  dcp_chan_fill() -> dcp_chan_start()
                                       atomic_or(stat, &sdcp->irq_stat)
                                       queue_work(..., &sdcp->done_work)
mxs_dcp_done_work()
  dcp_chan_done()                    <-- stale completion for new slot

dcp_chan_fail() drops the timed-out request without resetting the block or
clearing sdcp->irq_stat, and dcp_chan_fill() immediately starts the next
queued request.  When the late mxs_dcp_irq() sets the stale channel bit,
mxs_dcp_aes_finish() runs before DMA finishes and copies up to 4096 bytes of
stale unzeroed data from slot->out_buf into the new request's destination
buffer, which unprivileged users can reach via AF_ALG xts(aes).

Commit "crypto: mxs-dcp - Reset the block after an error" adds dcp_recover()
to reset the block and clear sdcp->irq_stat, which closes this on non-RT UP
kernels, but under threadirqs, CONFIG_PREEMPT_RT, or SMP a preempted thread=
ed
mxs_dcp_irq() can still inject the stale bit after dcp_recover() runs.

[ ... ]

> +static int dcp_enqueue(struct dcp *sdcp, int chan,
> +		       struct crypto_async_request *req)
> +{
> +	struct dcp_channel *ch =3D &sdcp->chan[chan];
> +	int ret =3D -EINPROGRESS;
> +
> +	spin_lock_bh(&sdcp->lock);
> +
> +	if (ch->req || ch->queue.qlen || ch->count =3D=3D DCP_NR_SLOTS) {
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
> +
>  	return ret;
>  }

[Severity: Medium]
Does holding sdcp->lock with BH disabled across dcp_chan_fill() and
mxs_dcp_aes_finish() introduce softirq latency and serialize SHA behind AES
buffer copies?

Previously, per-channel locks only protected queue operations while 4 KB
bounce-buffer copies and DMA cache maintenance ran in preemptible kthread
context.  Now dcp_enqueue() holds the single sdcp->lock under spin_lock_bh()
across up to 8 KB of scatterwalk copies into coherent memory and cache
invalidations, and mxs_dcp_done_work() holds it across mxs_dcp_aes_finish()
and dcp_chan_fill().  On single-core i.MX SoCs this delays softirqs and
higher-priority tasks on every multi-kilobyte AES chunk and blocks
dcp_sha_update_fx() and dcp_chan_thread_sha() on the same lock.

[ ... ]

> @@ -1014,18 +1177,50 @@ static irqreturn_t mxs_dcp_irq(int irq, void *con=
text)
>  		if (stat & (1 << i))
>  			complete(&sdcp->completion[i]);
> =20
> +	/* Let the BH work process the finished transfers. */
> +	atomic_or(stat, &sdcp->irq_stat);
> +	queue_work(system_bh_wq, &sdcp->done_work);
> +
>  	return IRQ_HANDLED;
>  }

[Severity: Medium]
Can concurrent invocations of mxs_dcp_irq() on dcp-vmi-irq and dcp-irq
inject duplicate completion bits into sdcp->irq_stat?

dcp-vmi-irq                          dcp-irq
  stat =3D readl(MXS_DCP_STAT)           stat =3D readl(MXS_DCP_STAT)
  writel(stat, MXS_DCP_STAT_CLR)
  atomic_or(stat, &sdcp->irq_stat)
  queue_work(..., &sdcp->done_work)
  [done_work finishes slot 0 and
   starts pipelined AES slot 1]
                                       writel(stat, MXS_DCP_STAT_CLR)
                                       atomic_or(stat, &sdcp->irq_stat)
                                       queue_work(..., &sdcp->done_work)
  [done_work runs dcp_chan_done()      <-- premature completion of slot 1
   while slot 1 DMA is active]

mxs_dcp_probe() registers mxs_dcp_irq() on both dcp-vmi-irq (channel 0) and
dcp-irq (channels 1-3) without IRQF_NO_THREAD, and the handler reads and
clears all four channel bits without locking or per-IRQ masking.  Under
threadirqs, CONFIG_PREEMPT_RT, or SMP, if both lines fire together, the
second handler can clear a newly raised interrupt and re-inject
BIT(DCP_CHAN_CRYPTO) into sdcp->irq_stat, causing mxs_dcp_aes_finish() to
copy stale data from slot->out_buf before DMA completes.  Masking
MXS_DCP_STAT per IRQ line or using IRQF_NO_THREAD would prevent the two
handlers from overlapping on the same channel bits.

> +/* Stop the hardware and the deferred processing of the transfers. */
> +static void mxs_dcp_quiesce(struct dcp *sdcp)
> +{
> +	stmp_reset_block(sdcp->base);

[Severity: Medium]
Can stmp_reset_block() race with live MMIO accesses from mxs_dcp_done_work()
or mxs_dcp_irq()?

mxs_dcp_quiesce() resets the block without holding sdcp->lock and before
stopping the timer, done_work, or IRQs.  While stmp_reset_block() asserts
STMP_MODULE_SFTRST and polls STMP_MODULE_CLKGATE, softirq preemption can
still run mxs_dcp_done_work() and access DCP registers or call
dcp_chan_start() mid-reset, which can lock up the bus.

> +	timer_shutdown_sync(&sdcp->chan[DCP_CHAN_CRYPTO].timer);
> +	cancel_work_sync(&sdcp->done_work);
> +}

[Severity: Medium]
Can an active devm_request_irq() handler re-queue sdcp->done_work after
cancel_work_sync() returns and cause a use-after-free?

mxs_dcp_remove()                     mxs_dcp_irq()
                                       stat =3D readl(MXS_DCP_STAT)
  mxs_dcp_quiesce()
    stmp_reset_block(sdcp->base)
    timer_shutdown_sync(...)
    cancel_work_sync(&sdcp->done_work)
                                       atomic_or(stat, &sdcp->irq_stat)
                                       queue_work(..., &sdcp->done_work)
  devres_release_all()
    free_irq(...) / kfree(sdcp)
                                     mxs_dcp_done_work()
                                       spin_lock(&sdcp->lock) <-- UAF

Both IRQs are registered with devm_request_irq(), so they stay enabled until
devres unwinds after mxs_dcp_remove() returns (after dcp_clk is disabled and
the DMA buffers are freed).  An in-flight mxs_dcp_irq() that already read
MXS_DCP_STAT before the reset can re-queue sdcp->done_work after
cancel_work_sync(), leaving mxs_dcp_done_work() to run on freed sdcp and
unmapped sdcp->base.  Disabling or freeing the IRQs before
disable_work_sync(&sdcp->done_work) would prevent this.

[ ... ]

> @@ -1055,6 +1250,8 @@ static int mxs_dcp_probe(struct platform_device *pd=
ev)
>  	if (IS_ERR(sdcp->base))
>  		return PTR_ERR(sdcp->base);
> =20
> +	spin_lock_init(&sdcp->lock);
> +	INIT_WORK(&sdcp->done_work, mxs_dcp_done_work);
> =20
>  	ret =3D devm_request_irq(dev, dcp_vmi_irq, mxs_dcp_irq, 0,
>  			       "dcp-vmi-irq", sdcp);

[Severity: Medium]
If mxs_dcp_probe() fails after devm_request_irq() and before
stmp_reset_block(), can a pending interrupt leave sdcp->done_work queued
after sdcp is freed?

The IRQ handlers are registered before the DCP block is reset or its status
register cleared, and error returns from the second devm_request_irq(), DMA
allocations, clock lookup, or stmp_reset_block() return directly without
cancelling sdcp->done_work.  If a pending interrupt fires before devres fre=
es
the IRQ, mxs_dcp_irq() queues sdcp->done_work, which can then run after
devres unmaps sdcp->base and frees sdcp.  Requesting the IRQs after resetti=
ng
the block, or cancelling done_work via a devm action, would avoid this
use-after-free.

[ ... ]

> @@ -1213,7 +1404,8 @@ static void mxs_dcp_remove(struct platform_device *=
pdev)
>  		crypto_unregister_skciphers(dcp_aes_algs, ARRAY_SIZE(dcp_aes_algs));
> =20
>  	kthread_stop(sdcp->thread[DCP_CHAN_HASH_SHA]);
> -	kthread_stop(sdcp->thread[DCP_CHAN_CRYPTO]);
> +
> +	mxs_dcp_quiesce(sdcp);
> =20
>  	platform_set_drvdata(pdev, NULL);

[Severity: Medium]
Does mxs_dcp_quiesce() abandon in-flight and queued AES requests without
completing them?

crypto_unregister_skciphers() unlinks the algorithms without waiting for
already-enqueued async requests, such as active users on device unbind or
cryptomgr_test kthreads during a probe rollback after AES registration.
Resetting the hardware and cancelling the timer and done_work without faili=
ng
requests still in ch->slot[], ch->req, and ch->queue leaves those callers
blocked forever in uninterruptible sleep.  Failing and completing any
remaining channel requests in mxs_dcp_quiesce() would let waiters unblock
cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213231310.3971=
82-1-tomaspaukrt@email.cz?part=3D4
