Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794808;
	b=nBD7+RoWinyRD51IXAsH2t7mso3fGMWCKSO7H1AIXfzSASm7/1yau4uHV/OoSV5XMObM
	 uEyc8557Gx4Y7YAs4FQx8tF+XFyWhgrvFL+hxQhDR7KuQ5RcUBP5nmSmQr2AUprXpzIxR
	 61y6PRyx/IodUMM92N3tf9GaRl0tx3cZ+HNI5gnlrNW7rQSObKYpNiuzQpaXvPEEc8ZLe
	 D3gekViKtCb0pHTVcLfyLFMOsv7tk+1EtyjnWxX/CXobSBaO977ByTifvFHv5ESNUrJNd
	 3uFmCLIQAuU4exOt65AKVh5qlbvlbymVnJK6NupTxHor7JzGOjPhwNNcEwWCR6uYXrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794808;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oAzoOdeOLmaai40gqqrfBF4cM6liaz+ExYqkl9rr/qI=;
	b=voAyARglwVaBSelC4DPFhv+vC4sRlWaG1XkkqJkBWXn951jtj9f0KKFja5RpqqtjrkqL
	 gfNScwpiNaWw/G9JKMOv1rQMemuqiB1IKL0mySVUqxzecBi25laGGeRuhosKqqKZxzeFP
	 Jike1Flwjt5UZ+Wpl1V+pS1mQg4oWeP/ztK/IbwFkbj2dQgbJUmxf/mdNqhT/5ynBtKD7
	 o+n2f8Ypj7D0QP/ClkxO3OjpQwkF7odw6PXLjMf4JwIB9K3iqyaYPZ/NhzjKjMina7URn
	 yz7e/c3K/zsg6UPyEG4RUSYZE6GngEPSx7VePp87YdbEygJYnm29P+6s/iMGrhqxPXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O2CKfk/W";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF54606A31A;
	Sun, 20 Dec 2026 19:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O2CKfk/W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 442AF1F000D9;
	Sun, 20 Dec 2026 19:26:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797794807;
	bh=oAzoOdeOLmaai40gqqrfBF4cM6liaz+ExYqkl9rr/qI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O2CKfk/Wxo7eTF4u4DXc30wHazdtwuqQX5parvDxHL5sX1ADSQh/IFCaaUfs30s+Q
	 l9D+E4lmze/P2mC/rNWNnRtEHDVYy3XF9YuWXCI7SARqnN4JzL18XChGU5D4QnFE+G
	 juY0Zuv7MR09+PQBeFoPFY3iLuXKL+b8NgvH8pSJhkEBqNBrSo5enZA7dF8valsl3W
	 gQCNsqrrmOdwS6kajayA1iB8D7b60cinoraaJAZ1RW9WSMLhkR/Mevjh2Mf9kaiyzP
	 mqRXQSBbvOc+fmaBblBNUSVtkLAPgX15WNasdc07tUDPKjKyCFtD76mM9Lm1/ju87W
	 b+T0uIo4Gd6CQ==
Message-ID: <sashiko-outbox-280642@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/7] crypto: mxs-dcp - Reset the block after an error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tomas Paukrt" <tomaspaukrt@email.cz>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
Cc: "Frank Li" <Frank.Li@nxp.com>, "Sascha Hauer" <s.hauer@pengutronix.de>, "Pengutronix
 Kernel Team" <kernel@pengutronix.de>, "Fabio Estevam" <festevam@gmail.com>, "Radu
 Solea" <radu.solea@nxp.com>, "Franck LENORMAND" <franck.lenormand@nxp.com>, "Leonard
 Crestez" <cdleonard@gmail.com>, "Marek Vasut" <marex@denx.de>, linux-crypto@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261220190011.313877-8-tomaspaukrt@email.cz>
References: <20261220190011.313877-1-tomaspaukrt@email.cz>
 <20261220190011.313877-8-tomaspaukrt@email.cz>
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
Date: Sun, 20 Dec 2026 19:26:46 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] crypto: mxs-dcp: failed reset in dcp_recover() leaves stale
  IRQ status
- [Medium] crypto: mxs-dcp: dcp_recover() busy-waits in softirq and
  resets with IRQs off
- [Medium] crypto: mxs-dcp: stale MXS_DCP_STAT IRQ left set on
  dcp_init_hw() failure
- [Low] crypto: mxs-dcp: mxs_dcp_done_work() drops distinct per-channel
  error codes
--

commit 86aab75be26ed9877745dfed257cc02c204db51d
Author: Tomas Paukrt <tomaspaukrt@email.cz>

crypto: mxs-dcp - Reset the block after an error

This commit resets the MXS DCP block and fails all in-flight requests when
any channel encounters an error or timeout, and factors hardware
initialization out into dcp_init_hw().

> diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
> index 337e62aa4d7cf..bae0c379c314b 100644
> --- a/drivers/crypto/mxs-dcp.c
> +++ b/drivers/crypto/mxs-dcp.c
> @@ -432,13 +432,71 @@ static void dcp_wait_idle(struct dcp *sdcp)
>  			 stat);
>  }
> =20
> +static int dcp_init_hw(struct dcp *sdcp)
> +{
> +	int i, ret;
> +
> +	/* Restart the DCP block. */
> +	ret =3D stmp_reset_block(sdcp->base);
> +	if (ret)
> +		return ret;

[ ... ]

> +	for (i =3D 0; i < DCP_MAX_CHANS; i++)
> +		writel(0xffffffff, sdcp->base + MXS_DCP_CH_N_STAT_CLR(i));
> +	writel(0xffffffff, sdcp->base + MXS_DCP_STAT_CLR);
> +
> +	return 0;
> +}
> +
> +/*
> + * Fail all requests being processed and reset the hardware, which stays=
 in
> + * the error state otherwise. Called with the lock held.
> + */
> +static void dcp_recover(struct dcp *sdcp, int err, struct dcp_done *done)
> +{
> +	int chan;
> +
> +	for (chan =3D 0; chan < DCP_MAX_CHANS; chan++) {
> +		if (sdcp->chan[chan].ops)
> +			dcp_chan_fail(sdcp, chan, err, done);
> +	}
> +
> +	dcp_wait_idle(sdcp);
> +
> +	/*
> +	 * The interrupt handler must not report a transfer finished before
> +	 * the reset to the BH work after it. If the reset fails, the channels
> +	 * stay disabled, the next transfers time out and it is tried again.
> +	 */
> +	spin_lock_irq(&sdcp->irq_lock);
> +	if (dcp_init_hw(sdcp))
> +		dev_err(sdcp->dev, "Failed reset\n");
> +	sdcp->irq_stat =3D 0;
> +	spin_unlock_irq(&sdcp->irq_lock);
> +}

[Severity: Medium]
Can a failed reset leave a stale completion bit in MXS_DCP_STAT and
silently complete the next request with stale data?

If one channel errors while another channel finishes cleanly during
dcp_wait_idle(), hardware sets the second channel's bit in MXS_DCP_STAT
with no error bits in MXS_DCP_CH_N_STAT.  When stmp_reset_block() times
out, dcp_init_hw() returns early before writing MXS_DCP_STAT_CLR, and
dcp_recover() clears only sdcp->irq_stat:

mxs_dcp_done_work()
  dcp_recover()
    dcp_wait_idle()             /* other channel finishes, sets DCP_STAT */
    spin_lock_irq(&sdcp->irq_lock)
    dcp_init_hw() -> -ETIMEDOUT /* skips MXS_DCP_STAT_CLR */
    sdcp->irq_stat =3D 0
    spin_unlock_irq(&sdcp->irq_lock)
    <hardirq>
      mxs_dcp_irq()
        sdcp->irq_stat |=3D stat  /* latches stale completion bit */
        queue_work(...)
  dcp_chan_fill()               /* marks next request busy */
mxs_dcp_done_work()
  dcp_chan_check() -> 0
  dcp_chan_done()               <-- completes new request with stale data

Instead of timing out and retrying the reset, the newly queued AES or SHA
request completes with status 0 and stale bounce-buffer data.  Clearing
MXS_DCP_STAT_CLR even when dcp_init_hw() fails would prevent mxs_dcp_irq()
from latching the pre-reset completion.

[ ... ]

> @@ -447,16 +505,25 @@ static void mxs_dcp_done_work(struct work_struct *w=
ork)
>  	sdcp->irq_stat =3D 0;
>  	spin_unlock_irq(&sdcp->irq_lock);
> =20
> +	/* No transfer is started before all channels have been checked. */
>  	for (chan =3D 0; chan < DCP_MAX_CHANS; chan++) {
> -		ch =3D &sdcp->chan[chan];
> -		if (!ch->busy)
> +		if (!sdcp->chan[chan].busy)
>  			continue;
> =20
>  		ret =3D dcp_chan_check(sdcp, chan, stat);
>  		if (!ret)
> -			dcp_chan_done(sdcp, chan, &done);
> -		else if (ret !=3D -EINPROGRESS)
> -			dcp_chan_fail(sdcp, chan, ret, &done);
> +			finished |=3D BIT(chan);
> +		else if (ret !=3D -EINPROGRESS && !err)
> +			err =3D ret;
> +	}

[Severity: Low]
Does this drop a second failing channel's error code when both channels
fail in the same pass?  If one channel fails with -EIO and the other times
out with -ETIMEDOUT, dcp_recover() completes every channel with the first
error instead of preserving each channel's own status.

> +	if (err) {
> +		dcp_recover(sdcp, err, &done);

[Severity: Medium]
Should dcp_recover() run directly inside mxs_dcp_done_work() with
sdcp->lock held in softirq context?

mxs_dcp_done_work() runs on system_bh_wq, so dcp_wait_idle() busy-waits
for up to 1 ms in readl_poll_timeout_atomic() while holding sdcp->lock,
blocking softirqs and concurrent dcp_enqueue() callers.  dcp_recover()
then calls dcp_init_hw() -> stmp_reset_block() (four udelay(1) waits, up
to four 1024-iteration MMIO polling loops, and pr_err()/dev_err() on
timeout) with local hard interrupts disabled under sdcp->irq_lock.

Offloading the drain and hardware reset to a sleepable work item and
synchronizing the DCP interrupts with disable_irq(), as in
mxs_dcp_quiesce(), would avoid both the softirq busy-wait and the hard-IRQ
lockout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220190011.3138=
77-1-tomaspaukrt@email.cz?part=3D7
