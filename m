Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204549;
	b=UXzC4Oty60WBBcwKWYeW+B198uAxBno6x3Td7dsvYKW63hv1+7ZoGtwqN2TsFpIbFK3Z
	 n+GO7jcyxhqhAaA9itN1aQua41ZGfb6CJWakykmLBS1SfBh0trFic3HTm92fePqn6sM7C
	 AiJpF73ZotPkJMwLHUXvnQTzoIdU2Ez+u+4yN90e28GSEEryn4Tw74MZ0GuXHjsmRcST0
	 B/4hGm9AMlNqzjjKBHTC4xG9Ol6e+ZW8GIxtunGG065Bxvcf4vlTPco/NHnYlUwVytKhs
	 pypTQl+KdyayYv5vVCK3R+R6l0DRt/x3smaVVQ+rj7ZhHaKKjv7YHFmAF7zfmpzWKFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204549;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z9jxI/5XfNbJ85BeFoGOJlsuz/VdBFJ47ylTPMnajfc=;
	b=OzEzDX6y7z+cZlisPbFH4h0vjNSDTQSnFr7QEt4F2dzmf6qpCls5hYAnN2ZagrCjFy8O
	 fqhqguKN1hTM/szicLt2ZAbLr0WhgKJuTG6l0ZPheRyHDl4xJ6b8mapfuUxvjGnUNJMUN
	 8ktCCGN4jDso1BnFrpuQCB5CAb6vPOBIXUuvyOTO5iPAoMnQegU1wxo2FpBOxLw7igMls
	 SCPT014d3Mi7uf8PvyOw105caJxQ86ERXW3L9JrZ6WLTwGiy96DCeq4toJkLW1jXs2TmR
	 NYQOEVeyRoO+vHZ9mQR+p3VGjmppFjuv0QdWxzC1tLO13qk+k0dZM0tCHWtpFp1zOyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STTtPRwx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA673606A31D;
	Sun, 13 Dec 2026 23:29:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STTtPRwx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B7DE1F01562;
	Sun, 13 Dec 2026 23:29:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797204548;
	bh=z9jxI/5XfNbJ85BeFoGOJlsuz/VdBFJ47ylTPMnajfc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=STTtPRwxM+AXEmNLop+sxtXqHF91hYbi0WRA/psckLKpcYj5omDd7fVZeSiCSPg/Z
	 U1QQOVrClFtnT9qKbQnqxszJzhNpahOqeYBWbowKg3T+qpB5CqhjsOBjSZrOCb/YSH
	 sDKjr9r1zcbXMcVzC9Z0oTNS4mXvTBSM75rCy/eLOxyFg/lhpyKDnCbevEYCndL/jz
	 ayxQqDgygM0gdb5GAVwqzdC0aJDME70hMg64wUXT5jd4EgDZmcjxcary0K4z56gCjz
	 92YBZflzWtlI//j+o1LyScVuFMavt/Im99vt//jc1j/YirgBz666uohTaKsbCADBaN
	 ofPvOOXPLOGig==
Message-ID: <sashiko-outbox-267446@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] crypto: mxs-dcp - Reset the block after an error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tomas Paukrt" <tomaspaukrt@email.cz>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
Cc: "Frank Li" <Frank.Li@nxp.com>, "Sascha Hauer" <s.hauer@pengutronix.de>, "Pengutronix
 Kernel Team" <kernel@pengutronix.de>, "Fabio Estevam" <festevam@gmail.com>, "Radu
 Solea" <radu.solea@nxp.com>, "Franck LENORMAND" <franck.lenormand@nxp.com>, "Leonard
 Crestez" <cdleonard@gmail.com>, linux-crypto@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261213231310.397182-7-tomaspaukrt@email.cz>
References: <20261213231310.397182-1-tomaspaukrt@email.cz>
 <20261213231310.397182-7-tomaspaukrt@email.cz>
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
Date: Sun, 13 Dec 2026 23:29:07 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] crypto: mxs-dcp: dcp_recover() races with mxs_dcp_irq() on
  irq_stat/reset
- [Medium] crypto: mxs-dcp: dcp_chan_done() starts DMA before
  dcp_recover() reset
- [Medium] crypto: mxs-dcp: dcp_recover() ignores poll timeout and reset
  failure
- [Medium] crypto: mxs-dcp: mxs_dcp_quiesce() resets before stopping
  done_work
- [Medium] crypto: mxs-dcp: mxs_dcp_probe() lacks done_work cancel on
  error path
- [Medium] crypto: mxs-dcp: dcp_recover() busy-waits >1 ms in BH softirq
  under lock
- [Low] crypto: mxs-dcp: mxs_dcp_done_work() overwrites per-channel
  error code
--

commit 041b7607e59f07b106e83326b3fb4f6b735106cc
Author: Tomas Paukrt <tomaspaukrt@email.cz>

crypto: mxs-dcp - Reset the block after an error

This commit extracts hardware initialization into dcp_init_hw() and adds
dcp_recover() to wait for active transfers to finish, reset the DCP block,
and fail in-flight requests when a channel errors or times out.

> diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
> index 53b3c400558cf..1d0af82d75241 100644
> --- a/drivers/crypto/mxs-dcp.c
> +++ b/drivers/crypto/mxs-dcp.c

[ ... ]

> @@ -380,13 +382,72 @@ static void dcp_chan_fail(struct dcp *sdcp, int cha=
n, int err,

[ ... ]

> +	/*
> +	 * A reset during a transfer can lock up the bus, so let the transfer
> +	 * of the other channel finish first.
> +	 */
> +	readl_poll_timeout_atomic(sdcp->base + MXS_DCP_STAT, stat,
> +				  !(stat & MXS_DCP_STAT_CUR_CHANNEL_MASK),
> +				  1, 1000);
> +
> +	if (dcp_init_hw(sdcp))
> +		dev_err(sdcp->dev, "Failed reset\n");

[Severity: Medium]
Should dcp_recover() check the return value of readl_poll_timeout_atomic()
and handle dcp_init_hw() failure?

If a stalled transfer keeps MXS_DCP_STAT_CUR_CHANNEL_MASK non-zero past
1 ms, ignoring the timeout still runs stmp_reset_block() mid-transfer,
risking the bus lockup this patch aims to avoid.  Likewise, if
stmp_reset_block() fails, dcp_init_hw() returns early with the block
uninitialized or still in reset, yet mxs_dcp_done_work() immediately falls
through to dcp_chan_fill() -> dcp_chan_start() and submits queued requests
into a broken controller.

[Severity: Medium]
Can dcp_recover() stall the CPU for over 1 ms in softirq context while
holding sdcp->lock?

mxs_dcp_done_work() runs on system_bh_wq under spin_lock(&sdcp->lock), and
dcp_enqueue() takes the same lock with spin_lock_bh().  Busy-waiting up to
1 ms in readl_poll_timeout_atomic() followed by the udelay(1) and MMIO
polling loops in stmp_reset_block() blocks softirqs, scheduling, and
concurrent crypto submitters.  Offloading the drain and reset to a
sleepable work item outside sdcp->lock would avoid the stall.

[Severity: Medium]
Does calling dcp_init_hw() from mxs_dcp_done_work() expose a teardown race
with mxs_dcp_quiesce()?

mxs_dcp_quiesce() calls stmp_reset_block() unlocked before waiting for
active transfers and before calling timer_shutdown_sync() and
cancel_work_sync(&sdcp->done_work).  First, resetting without waiting for
MXS_DCP_STAT_CUR_CHANNEL_MASK violates the reset-during-transfer constraint
during unbind.  Second, an in-flight mxs_dcp_done_work() can run
dcp_recover() -> dcp_init_hw() after mxs_dcp_quiesce()'s reset, re-enabling
IRQs and DMA channels and launching new transfers right before devres frees
the DMA buffers and IRQs:

CPU0                              CPU1
mxs_dcp_remove()
  mxs_dcp_quiesce()
    stmp_reset_block()
                                  mxs_dcp_done_work()
                                    dcp_recover() -> dcp_init_hw()
                                    dcp_chan_fill() -> dcp_chan_start()
    cancel_work_sync(&done_work)
  devres frees aes_out_buf, coh   <-- active DMA into freed memory
                                  mxs_dcp_irq()
                                    queue_work(..., &sdcp->done_work)
  devres frees IRQs, sdcp
                                  mxs_dcp_done_work()  <-- use-after-free

Waiting for active transfers, stopping timers and done_work first, and
resetting the block afterward would close both windows.

> +	/* Forget the interrupts of the aborted transfers. */
> +	atomic_set(&sdcp->irq_stat, 0);
> +}

[Severity: High]
Can dcp_recover() race with mxs_dcp_irq() when resetting the hardware and
clearing sdcp->irq_stat?

mxs_dcp_done_work() only holds spin_lock(&sdcp->lock) with hardirqs
enabled, and mxs_dcp_irq() does not take sdcp->lock.  Polling CUR_CHANNEL
in dcp_recover() lets the other channel finish and raise mxs_dcp_irq().  If
mxs_dcp_irq() is delayed between reading MXS_DCP_STAT and updating
sdcp->irq_stat (on SMP or under threadirqs/PREEMPT_RT), it can deliver a
stale completion bit for the next transfer:

CPU0 (done_work)                  CPU1 (mxs_dcp_irq)
                                  stat =3D readl(MXS_DCP_STAT)
dcp_recover()
  dcp_init_hw()
  atomic_set(&sdcp->irq_stat, 0)
dcp_chan_fill() -> dcp_chan_start()
                                  atomic_or(stat, &sdcp->irq_stat)
                                  queue_work(..., &sdcp->done_work)
mxs_dcp_done_work()
  dcp_chan_done()                 <-- completes active DMA early

Because slot->out_buf and slot->hw->payload are shared bounce buffers that
are not zeroed between requests, premature mxs_dcp_aes_finish() or
mxs_dcp_sha_finish() copies the previous user's AES output or SHA digest
into the new request with status 0.  Even on UP, mxs_dcp_irq() can also
preempt stmp_reset_block() and access MXS_DCP_STAT while the block is held
in reset and clock-gated.  Disabling and synchronizing IRQs across recovery
(or sharing an IRQ-safe lock) would prevent both races.

[ ... ]

> @@ -400,15 +461,18 @@ static void mxs_dcp_done_work(struct work_struct *w=
ork)
>  		if (stat & BIT(chan)) {
>  			ret =3D dcp_chan_done(sdcp, chan, &done);
>  			if (ret)
> -				dcp_chan_fail(sdcp, chan, ret, &done);
> +				err =3D ret;
>  		} else if (time_after_eq(jiffies, ch->started + DCP_TIMEOUT)) {
>  			dev_err(sdcp->dev,
>  				"Channel %i timeout (DCP_STAT=3D0x%08x)\n",
>  				chan, readl(sdcp->base + MXS_DCP_STAT));
> -			dcp_chan_fail(sdcp, chan, -ETIMEDOUT, &done);
> +			err =3D -ETIMEDOUT;
>  		}
>  	}

[Severity: Low]
Can a later channel failure overwrite the error code of an earlier one?

If one channel fails with -EIO and the other times out with -ETIMEDOUT in
the same mxs_dcp_done_work() pass, the single scalar err is overwritten and
dcp_recover() completes both channels with the second channel's error code.

> +	if (err)
> +		dcp_recover(sdcp, err, &done);

[Severity: Medium]
Can dcp_chan_done() launch a new DMA transfer right before dcp_recover()
resets the block?

Inside the loop above, dcp_chan_done() calls dcp_chan_start() whenever
ch->count is non-zero, regardless of whether an earlier channel already set
err or a later channel will fail in the same pass.  dcp_recover() then
polls MXS_DCP_STAT_CUR_CHANNEL_MASK without disabling channel scheduling in
MXS_DCP_CHANNELCTRL first, so a newly armed channel waiting for arbitration
can transiently read CUR_CHANNEL =3D=3D 0 and start DMA just as
stmp_reset_block() runs, risking the bus lockup this patch tries to avoid.
Checking all channels for errors before starting new slots and disabling
channel scheduling before polling CUR_CHANNEL would close this window.

[ ... ]

> @@ -1196,31 +1260,12 @@ static int mxs_dcp_probe(struct platform_device *=
pdev)
>  	if (IS_ERR(sdcp->dcp_clk))
>  		return PTR_ERR(sdcp->dcp_clk);
> =20
> -	/* Restart the DCP block. */
> -	ret =3D stmp_reset_block(sdcp->base);
> +	ret =3D dcp_init_hw(sdcp);
>  	if (ret) {
>  		dev_err(dev, "Failed reset\n");
>  		return ret;
>  	}

[Severity: Medium]
Does returning directly here leave sdcp->done_work uncancelled if an
interrupt fired during probe?

mxs_dcp_probe() registers both IRQs via devm_request_irq() before enabling
sdcp->dcp_clk and before dcp_init_hw() resets the block.  If a pending
interrupt triggers mxs_dcp_irq() and queues sdcp->done_work, a failure in
dcp_init_hw() (or an earlier probe step after IRQ registration) returns
without calling cancel_work_sync(&sdcp->done_work); devres frees the IRQs
and sdcp while done_work may still be queued or running, causing a
use-after-free.  Requesting the IRQs after dcp_init_hw() or cancelling
done_work on the error path would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213231310.3971=
82-1-tomaspaukrt@email.cz?part=3D6
