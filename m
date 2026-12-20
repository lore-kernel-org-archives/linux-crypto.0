Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794197;
	b=Da21C4jHIH6zcTP2kOzpOVVX+IOKTHWGm092yKpmGuQpbjtH5S+O94xUIwoOuWdernwq
	 Y9Gp4JmOVMgWm4p/V8Gq5vwp5LC2OwpvYrwaMU+NrGGCi6t72oVncsINJHGbPDmu6X/U8
	 kl5NIcKRQIYMqVAiTv9x5wOk89KQ9z70UOVUFMDVRkPFs+uNp4SwexfILznzVCYFm/Bkb
	 I7J7tPg+41SI6p1jtm01k67WIJISfBar3lcQA3/xVo7p7MQiqiASGypWT9kfj9JHVibQd
	 EeThSU7XHXd/boRNWDIYdT+jTyQR68oxqYqnMmcBrnnQDpsDxym7/VPXOkKnUsQ8OhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794197;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G1lLlZ6vg/6RahWJ5cVJh3ECzDcRknoAiakBFhHI4Dg=;
	b=jaGzrFy6DmyXIwBUhvGouNS//iAbRAn1PSwV8Y8+FStYT7TKx7ymVH7kdg9pv6VSJPoH
	 GiP3govKnkBiMAVPAgKFUvFWKhOqCMZrEx7chZZ424jPFIqzUAUVtOZMIl/BiO4CtqJkP
	 CmR7pv0AbPJcQrDQ9S9sqWYF0Q3x1jPeBV4ZPdcbRKeqLGwG/bWOMCVyn1dhldyrUfmGF
	 dsNRPR+LT2u3OuqnOWCBDmdGm7HYzjfoclowvubxxFCKhJFHrfs8nzvMwdlms5O2/hSge
	 gUh4ffC3RaiBGnVzHVJtGKubvG8Yi2pvzKJEgITrxgWD7HlVV/nlLaWm70res6IrtGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LCtWGIM7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26BF9606A32F;
	Sun, 20 Dec 2026 19:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LCtWGIM7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3009A1F000DA;
	Sun, 20 Dec 2026 19:16:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797794196;
	bh=G1lLlZ6vg/6RahWJ5cVJh3ECzDcRknoAiakBFhHI4Dg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LCtWGIM7BGd8HMXQlZJtYBoHzkL8YCrXWCA8V9DQziQgDxpLVMYx/s2C/SsE+4ur0
	 vkaR9M8QEY2jJrNfMQginTX+fhosiBW/enRjJ681z+stSzjLZRjIWtsmCyQ5vptfxZ
	 jMweWkWoBEMtAb8aJZB+5i/owIAetAvm6n5g4NWqw4XvY79LHSgA+4kx0hB/LNUUoi
	 dzajoR8FIZJx6GCA9VghSuWBh4U0XJsk8YoZxId6vKKi0LIb5uYu7UE5M6PmA/1M+R
	 cIkR2XmyWplIL5OJiFItbMhYoMrJBdksM0byWaKLIIMoxZV+DKo3oJ7iRm1ed7Ja4k
	 ieLVTe8O6qzVg==
Message-ID: <sashiko-outbox-280639@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/7] crypto: mxs-dcp - Process AES requests without a
 kernel thread
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tomas Paukrt" <tomaspaukrt@email.cz>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
Cc: "Frank Li" <Frank.Li@nxp.com>, "Sascha Hauer" <s.hauer@pengutronix.de>, "Pengutronix
 Kernel Team" <kernel@pengutronix.de>, "Fabio Estevam" <festevam@gmail.com>, "Radu
 Solea" <radu.solea@nxp.com>, "Franck LENORMAND" <franck.lenormand@nxp.com>, "Leonard
 Crestez" <cdleonard@gmail.com>, "Marek Vasut" <marex@denx.de>, linux-crypto@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org
In-Reply-To: <20261220190011.313877-6-tomaspaukrt@email.cz>
References: <20261220190011.313877-1-tomaspaukrt@email.cz>
 <20261220190011.313877-6-tomaspaukrt@email.cz>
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
Date: Sun, 20 Dec 2026 19:16:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] crypto: mxs-dcp: sdcp->lock held with BH disabled across DMA
  copies and syncs
- [Low] crypto: mxs-dcp: dcp_chan_fail() fails unrelated pre-prepared
  slot request
--

commit 94f64526b50f14f68470f427f07e5292dc91f758
Author: Tomas Paukrt <tomaspaukrt@email.cz>

crypto: mxs-dcp - Process AES requests without a kernel thread

This commit replaces the AES channel kernel thread with direct submission
from caller context and a BH work item triggered by the interrupt handler,
using two pre-prepared transfer slots per channel under a single device
spinlock.

> diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
> index 67b4ba6c49721..a3bdafd6f3bbf 100644
> --- a/drivers/crypto/mxs-dcp.c
> +++ b/drivers/crypto/mxs-dcp.c

[ ... ]

> @@ -216,214 +310,337 @@ static int mxs_dcp_start_dma(struct dcp_async_ctx=
 *actx)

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
> +	}
> +	if (ch->req)
> +		dcp_done_add(done, ch->req, err);
> =20
> -	return ret;
> +	ch->req =3D NULL;
> +	ch->count =3D 0;
> +	ch->busy =3D false;
>  }

[Severity: Low]
Can dcp_chan_fail() fail an unrelated request that was never submitted to
the hardware?

When the active slot holds the last chunk of one request, dcp_chan_fill()
pre-prepares a second independent request in the other slot.  If the first
transfer hits -EIO or -ETIMEDOUT, dcp_chan_fail() fails both requests even
though the second was never started, while requests in ch->queue still run.

On a single-transfer error, failing only the request in ch->slot[ch->first]
would preserve the pre-prepared request.

[ ... ]

> +static int dcp_enqueue(struct dcp *sdcp, int chan,
> +		       struct crypto_async_request *req)
> +{
> +	struct dcp_channel *ch =3D &sdcp->chan[chan];
> +	int ret =3D -EINPROGRESS;
> +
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
> +
>  	return ret;
>  }

[Severity: Medium]
Is it acceptable to hold sdcp->lock with BH disabled across the bounce
buffer copies and DMA cache maintenance?

Previously, per-channel locks only protected queue operations while copies
and dma_sync_single_for_*() ran in the preemptible AES kthread.  Now
dcp_enqueue() holds the unified sdcp->lock across up to 8 KiB of coherent
bounce-buffer copies and cache invalidations in mxs_dcp_aes_prepare().

mxs_dcp_done_work() similarly holds sdcp->lock in softirq context across up
to 12 KiB of scatterwalk copies and DMA syncs (finish plus two prepares),
while SHA queue operations in dcp_sha_update_fx() and dcp_chan_thread_sha()
contend on the same lock.

On slow embedded i.MX SoCs, this causes BH-disabled and non-preemptible
latency spikes that delay timers and softirqs, and serializes SHA requests
behind AES bounce-buffer copies.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220190011.3138=
77-1-tomaspaukrt@email.cz?part=3D5
