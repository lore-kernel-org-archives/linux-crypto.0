Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798697485;
	b=0eS6DsJlwqvsSr/k2Pk1EVDVxN9q1+J6ye1bpMuP4FXyxMGugKM/dH3mH9JrkHyUVnfC
	 UratClX+8SjPhOmD05yZjSlP/HL3+EabM0dh63RIvXUijwtWimgVdjTpKpw3mLVweV4+y
	 tCCC1wRVN09+fAb87QqpYWLmVi3gzi6q8SbeBNX+I2p0LPoDkfUci4NPNG0OUaDtbuKK9
	 wyNOscOhNGDoKaS3sR6GpzQEVGXH49tsFldKfjQAppDFhpF5a47wKAMBs2DnE1n2SM+dr
	 gs3aZWb7oq/nShd7ALipR7JeSk0RzS0Q79HCGuv8WRZI5u7EhVqVO0z3pVp0P+uU28w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798697485;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JRy/jMMir3kXcxoRcf5bMpLGZc6LbWCPzMD+bEvNm0g=;
	b=W5IGH9n8465hO73raBy1k3J4nuSKPs1WwLPHv4iqvgnXHofj6jItLyuy8u4/J79H5ild
	 4SZlSUWqudljwef1iTSm2uxmL+jmXNxoZHZlEZeRuCeu7tSZrZkbJW+ifx0Z8V57vpLi+
	 tqyZqpEAAgszPLjKdi2AzbktyPbNnRqVV9vQ48Wk794n1eSc8HzB3zFT3/dOVvFV/3S02
	 0pNsSCDa0pVP+n4o3Gee9iAq77+vHwsZf4fUKUCFCZg6FCRiAcMOhe775XgZ/+rwntajF
	 iiN49qeglTkFAWULq1falGO90PFsZdCx7HbcSrgkhsRyyNENoU3bOe/Eo20Aq5vlIeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FasopO7n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2CE0606A697
	for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 06:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FasopO7n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF4D31F000DA;
	Thu, 31 Dec 2026 06:11:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798697485;
	bh=JRy/jMMir3kXcxoRcf5bMpLGZc6LbWCPzMD+bEvNm0g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FasopO7nfVP1b42v0Je+j5OfG0sfCVBjihkGmUoOz+vjjl6BHeh38q8kjl/OtpOrT
	 K4r9z2F58hotYjJV5PNqMg74gJRiCaCVqDA89NfgUk9hgoeT4uBn4ClRLWKqtS8jHm
	 gE4vEJkeOE9pPAG8utTDBSkST24oohQSrcagvuTbEYqvKUWYLD9LnwYRuEbLXywM73
	 sc9Tobsf2bIIP9yBXxqkPMc4DSqt8uGYaFK+TOf9q7qAwp41nbB6n4ASJA0oeqk8RT
	 OQQLt2phdsFyPk0jmn3YnZjzcNko39j/pdk+6jf+kVfVlD+MFxtKyIbHuBg8RuZ3mc
	 qEomHgp4+/Paw==
Message-ID: <sashiko-outbox-293623@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] crypto: atmel - quiesce hardware and free IRQ on
 remove and probe error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuansheng Yang" <0xbeac@gmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, "Nicolas Ferre" <nicolas.ferre@microchip.com>, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>, "Claudiu Beznea" <claudiu.beznea@tuxon.dev>
Cc: "Corentin Labbe" <clabbe.montjoie@gmail.com>, linux-crypto@vger.kernel.org
In-Reply-To: <20261231055319.2177693-1-0xbeac@gmail.com>
References: <20261231055319.2177693-1-0xbeac@gmail.com>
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
Date: Thu, 31 Dec 2026 06:11:24 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] crypto: atmel-sha - -ESHUTDOWN on stopping wedges atmel-aes
  authenc
- [Medium] crypto: atmel: early -ESHUTDOWN in dma_start() bypasses
  complete()
- [Medium] crypto: atmel: authenc_schedule() ignores -ESHUTDOWN and
  wedges AES
- [Medium] crypto: atmel: post-unlock tasklet_schedule() races with
  quiesce()
- [Medium] crypto: atmel: quiesce() misses in-flight handle_queue()
  callers
- [Medium] crypto: atmel: lockless stopping check races with
  terminate_sync()
- [Medium] crypto: atmel: quiesce() timeout abandons requests and DMA
  maps
- [Medium] crypto: atmel: quiesce() *_FLAGS_BUSY check can underflow
  iclk
- [Medium] crypto: atmel: quiesce() polling loop and late stopping
  starve remove
- [Medium] crypto: atmel: dmaengine_terminate_sync() is unsynced on
  at_xdmac/hdmac
- [Medium] crypto: atmel - missing stopping guards in SHA/TDES DMA and
  PDC paths
--

commit 3db42371141afaafb47fff80943c8d6cf8d5d547
Author: Yuansheng Yang <0xbeac@gmail.com>

crypto: atmel - quiesce hardware and free IRQ on remove and probe error

This commit switches atmel-aes, atmel-sha, and atmel-tdes from
devm_request_irq() to request_irq()/free_irq() after DMA and buffer setup,
serializes clearing *_FLAGS_BUSY under dd->lock after clk_disable(), and
adds atmel_{aes,sha,tdes}_quiesce() helpers to drain requests, stop
tasklets and DMA, reset hardware, and free the shared IRQ on remove and
probe failure.

> diff --git a/drivers/crypto/atmel-aes.c b/drivers/crypto/atmel-aes.c
> index a321dcfcf561d..b65945a5c9718 100644
> --- a/drivers/crypto/atmel-aes.c
> +++ b/drivers/crypto/atmel-aes.c

[ ... ]

> @@ -534,8 +537,12 @@ static inline int atmel_aes_complete(struct atmel_ae=
s_dev *dd, int err)
>  			atmel_aes_ctr_update_req_iv(dd);
>  	}
> =20
> -	if (dd->is_async)
> -		crypto_request_complete(dd->areq, err);
> +	spin_lock_irqsave(&dd->lock, flags);
> +	dd->flags &=3D ~AES_FLAGS_BUSY;
> +	spin_unlock_irqrestore(&dd->lock, flags);
> +
> +	if (is_async)
> +		crypto_request_complete(areq, err);
> =20
>  	tasklet_schedule(&dd->queue_task);

[Severity: Medium]
Can tasklet_schedule(&dd->queue_task) here race with atmel_aes_quiesce()
and run on a freed aes_dd?

Clearing AES_FLAGS_BUSY and dropping dd->lock before
crypto_request_complete() and tasklet_schedule() lets atmel_aes_quiesce()
observe an idle device and complete teardown while a process-context caller
(or atmel-sha's tasklet in atmel_aes_authenc_final()) is still in
atmel_aes_complete():

CPU0                              CPU1
atmel_aes_complete()
  spin_lock_irqsave(&dd->lock)
  dd->flags &=3D ~AES_FLAGS_BUSY
  spin_unlock_irqrestore(...)
                                  atmel_aes_quiesce()
                                    sees idle, sets stopping =3D true
                                    tasklet_kill(&dd->queue_task)
                                  atmel_aes_remove() -> devm frees dd
  crypto_request_complete(...)
  tasklet_schedule(&dd->queue_task)  <-- use-after-free

atmel_sha_complete() and the error path in atmel_tdes_handle_queue() have
the same post-unlock tasklet_schedule(&dd->queue_task) window.

[ ... ]

> @@ -841,6 +848,9 @@ static int atmel_aes_dma_start(struct atmel_aes_dev *=
dd,
>  	u32 maxburst;
>  	int err;
> =20
> +	if (READ_ONCE(dd->stopping))
> +		return -ESHUTDOWN;
> +
>  	switch (dd->ctx->block_size) {

[Severity: Medium]
Should this jump to exit to call atmel_aes_complete(dd, -ESHUTDOWN)
instead of returning directly?

All callers of atmel_aes_dma_start() (and atmel_sha_dma_start(), which has
the same early return) rely on it calling atmel_*_complete() on error.
Returning -ESHUTDOWN directly leaves *_FLAGS_BUSY set, dd->iclk enabled,
and async callers uncompleted; from atmel_aes_authenc_transfer(), it also
skips atmel_sha_authenc_abort(), leaving atmel-sha permanently busy.

[Severity: Medium]
Does this lockless READ_ONCE(dd->stopping) check have a TOCTOU race with
dmaengine_terminate_sync() in atmel_aes_quiesce()?

Multi-fragment CTR transfers re-enter atmel_aes_dma_start() from
atmel_aes_dma_callback() -> atmel_aes_ctr_transfer(), which can submit a
new descriptor to dst.chan while quiesce is already synchronizing it:

CPU0                              CPU1
atmel_aes_dma_callback()
  atmel_aes_ctr_transfer()
    atmel_aes_dma_start()
      READ_ONCE(dd->stopping) =3D=3D 0
                                  atmel_aes_quiesce()
                                    WRITE_ONCE(dd->stopping, true)
                                    dmaengine_terminate_async(dst.chan)
                                    dmaengine_synchronize(dst.chan)
      dmaengine_submit(dst.chan)
      dma_async_issue_pending(...)  <-- active DMA after terminate
                                    dmaengine_terminate_sync(src.chan)
                                  dma_release_channel(dst.chan)

dst.chan is never re-terminated before dma_release_channel() and
free_pages(dd->buf), leaving DMA active on freed memory.
atmel_sha_dma_start() has the same lockless TOCTOU window against
dmaengine_terminate_sync(sha_dd->dma_lch_in.chan).

[ ... ]

> @@ -899,6 +911,10 @@ static int atmel_aes_handle_queue(struct atmel_aes_d=
ev *dd,
>  	int err, ret =3D 0;
> =20
>  	spin_lock_irqsave(&dd->lock, flags);
> +	if (dd->stopping) {
> +		spin_unlock_irqrestore(&dd->lock, flags);
> +		return new_areq ? -ESHUTDOWN : 0;
> +	}
>  	if (new_areq)
>  		ret =3D crypto_enqueue_request(&dd->queue, new_areq);

[Severity: Medium]
How does atmel_aes_quiesce() synchronize with process-context callers that
already passed this dd->stopping check and dropped dd->lock?

Once handle_queue() drops dd->lock to call ctx->start(dd), neither
synchronize_irq(), tasklet_kill(), nor dmaengine_terminate_sync() waits
for that thread.  If quiesce times out and remove() tears down DMA
channels, bounce buffers, MMIO mappings, and dd, the preempted caller can
resume into ctx->start(dd) (and likewise in atmel-sha and atmel-tdes),
causing a use-after-free and DMA submissions on released channels.

[ ... ]

> @@ -2195,6 +2216,53 @@ static irqreturn_t atmel_aes_irq(int irq, void *de=
v_id)
>  	return IRQ_NONE;
>  }
> =20
> +static void atmel_aes_quiesce(struct atmel_aes_dev *aes_dd)
> +{
> +	unsigned long flags;
> +	unsigned int limit =3D 500;
> +	bool timed_out;
> +	int clk_err;
> +
> +	spin_lock_irqsave(&aes_dd->lock, flags);
> +	while ((crypto_queue_len(&aes_dd->queue) ||
> +		(aes_dd->flags & AES_FLAGS_BUSY)) && limit--) {
> +		spin_unlock_irqrestore(&aes_dd->lock, flags);
> +		msleep(20);
> +		spin_lock_irqsave(&aes_dd->lock, flags);
> +	}
> +	timed_out =3D crypto_queue_len(&aes_dd->queue) ||
> +		    (aes_dd->flags & AES_FLAGS_BUSY);
> +	WRITE_ONCE(aes_dd->stopping, true);
> +	spin_unlock_irqrestore(&aes_dd->lock, flags);

[Severity: Medium]
Can already-open tfms starve this 10-second polling loop into timing out?

crypto_unregister_*() only unlists algorithms for new allocations, while
existing tfms cache dd and keep submitting to atmel_*_handle_queue() as
long as dd->stopping is false.  Rejecting new external requests under
dd->lock before waiting (while letting queue_task drain queued items) and
waiting with wait_for_completion_timeout() instead of an open-coded
msleep(20) spinlock loop would avoid both the 10-second starvation and
the 20ms polling stall across all three drivers.

[ ... ]

> +	synchronize_irq(aes_dd->irq);
> +	tasklet_kill(&aes_dd->done_task);
> +	tasklet_kill(&aes_dd->queue_task);
> +	dmaengine_terminate_sync(aes_dd->dst.chan);
> +	dmaengine_terminate_sync(aes_dd->src.chan);
> +	tasklet_kill(&aes_dd->queue_task);

[Severity: Medium]
When quiesce times out (or a DMA callback or done_task returns early on
stopping), what completes the active and queued requests and unmaps DMA?

Nothing dequeues remaining requests from dd->queue or completes the active
request with -ESHUTDOWN, leaving waiting callers hung permanently.
Terminating DMA/PDC also skips atmel_aes_unmap() (and the equivalents in
atmel-sha and atmel-tdes), leaking DMA scatterlist mappings, leaving
in-place truncated sg->length values unrestored, and skipping
atmel_sha_authenc_abort() when AES_FLAGS_OWN_SHA is set.

[Severity: Medium]
Does dmaengine_terminate_sync() actually synchronize DMA completion
callbacks on Atmel/Microchip SoCs?

Every in-tree DTSI for these crypto blocks binds DMA to at_xdmac or
at_hdmac, and neither driver implements .device_synchronize (nor kills its
completion tasklet in terminate_all or free_chan_resources), making
dmaengine_synchronize() a no-op.  An already-queued or running DMA
completion tasklet can execute atmel_{aes,sha,tdes}_dma_callback() or
atmel_sha_dma_callback2() after dmaengine_terminate_sync() returns, racing
with tasklet_kill(), SWRST, clk_disable(), buffer cleanup, and devm free.

[ ... ]

> +	if (aes_dd->flags & AES_FLAGS_BUSY) {
> +		aes_dd->flags &=3D ~AES_FLAGS_BUSY;
> +		clk_disable(aes_dd->iclk);
> +	}
> +}

[Severity: Medium]
Can this unlocked AES_FLAGS_BUSY check underflow aes_dd->iclk (and
likewise in atmel_sha_quiesce() and atmel_tdes_quiesce())?

*_FLAGS_BUSY does not strictly bracket the clock enable lifetime:
handle_queue() sets it before atmel_*_hw_init() enables iclk, and
atmel_*_complete() / atmel_tdes_finish_req() disables iclk before clearing
*_FLAGS_BUSY.  In atmel_sha_authenc_start(), a failing atmel_sha_hw_init()
also leaves SHA_FLAGS_BUSY set even though iclk was never enabled, so
quiesce will underflow the clock enable (and prepare in atmel-tdes) count.

> diff --git a/drivers/crypto/atmel-sha.c b/drivers/crypto/atmel-sha.c
> index d7f5c1b7c91de..2cc2baf91f2e7 100644
> --- a/drivers/crypto/atmel-sha.c
> +++ b/drivers/crypto/atmel-sha.c

[ ... ]

> @@ -1055,6 +1064,10 @@ static int atmel_sha_handle_queue(struct atmel_sha=
_dev *dd,
>  	int err =3D 0, ret =3D 0;
> =20
>  	spin_lock_irqsave(&dd->lock, flags);
> +	if (dd->stopping) {
> +		spin_unlock_irqrestore(&dd->lock, flags);
> +		return req ? -ESHUTDOWN : 0;
> +	}
>  	if (req)
>  		ret =3D ahash_enqueue_request(&dd->queue, req);

[Severity: High]
Can returning -ESHUTDOWN here permanently wedge atmel-aes when
CONFIG_CRYPTO_DEV_ATMEL_AUTHENC is enabled?

atmel_aes_authenc_start() enables aes_dd->iclk with AES_FLAGS_BUSY set and
directly returns atmel_sha_authenc_schedule(), relying on its callback
atmel_aes_authenc_init() to call atmel_aes_complete() on failure.  When
sha_dd->stopping is set during atmel_sha_remove(), atmel_sha_handle_queue()
returns -ESHUTDOWN without invoking that callback, leaving AES_FLAGS_BUSY
permanently set, aes_dd->iclk enabled, and async AEAD callers uncompleted.

[Severity: Medium]
Should atmel_sha_authenc_schedule() invoke cb(aes_dev, err, false) when
atmel_sha_handle_queue() returns -ESHUTDOWN, matching its !dd (-ENODEV)
path?

Otherwise, -ESHUTDOWN bypasses atmel_aes_authenc_init() and
atmel_aes_complete(), leaving AES_FLAGS_BUSY stuck set and aes_dd->iclk
enabled so all subsequent AES requests stall.

[ ... ]

> @@ -1445,6 +1516,9 @@ static int atmel_sha_dma_start(struct atmel_sha_dev=
 *dd,
>  	unsigned int sg_len;
>  	int err;
> =20
> +	if (READ_ONCE(dd->stopping))
> +		return -ESHUTDOWN;
> +
>  	dd->resume =3D resume;

[Severity: Medium]
Why is the dd->stopping guard added only to atmel_sha_dma_start() (used
only by HMAC) and atmel_aes_dma_start()?

Standard SHA DMA and PDC transfers use atmel_sha_xmit_dma() and
atmel_sha_xmit_pdc(), and DES/TDES transfers use atmel_tdes_crypt_dma()
and atmel_tdes_crypt_pdc(), none of which check dd->stopping.  An
in-flight handle_queue() caller that already dropped dd->lock before
quiesce timed out can still submit DMA descriptors or enable PDC after
stopping is set and the hardware is reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231055319.2177=
693-1-0xbeac@gmail.com?part=3D1
