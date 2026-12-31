Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703619;
	b=4FDDf/UycOumFKxIjcBTmZz3jgLBXG0duM304YauP/BXnl9WolOllNv6j4ke36IhY91w
	 AMHioumIESYvFSrrST7ugk0Lh7HfAxwtmYhgiqttUug+KnrL1peXjMbmkuAVe3obGZrwj
	 5+u7cQTEbmmxsZ1w9+nxADK7EiijytuXCSptFn33WQ5t93+Ga7eV8M1i863rmqoOGeF+1
	 g9MoC4pCz3Vd2hmE1PtqesVKRByBFtJ/+2LwYPauq/nwqeZvjHD/48PByIg0wdFahZhOl
	 FeMOqSv/0yf0GcnXlblNOEyUSPM/DUDcsSku8eClxhdQgCudoqQv9SgvPtl5CJZAtaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703619;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=olxAgyirgYPWpVQ4PHt0z9MC80CYOfvhy7/7Rp3nvYw=;
	b=I3cEpf0xIcHuUTSFuR3AbhEiXXkvWXxTDyQ22QaaACXX6MLG7rOm3FBkw2sKx2tOnjAO
	 9PHDAPvYtetLtkTS3vO/x2jM8vaX87kJoeXXn4HW1vsagtDCxOoWf4y2rhXld4ZUdDvEO
	 QmilqnqidbtPe8Iv6IzTn6wiT+WGJWC5UwZTMk1PN5z5TkpuSOPIrhgPhH7XO1I5G3xl8
	 1l2gx1Mghp8slYS4Bo+RHxpokJ9EWUlPTsVyXsjQfe8JpjRzsuUwJGL95Iz/0ki+uwUZq
	 4OvpY+7QUtja2P+C4pQKkoEj1dLSD/gpQqDWLLRkC/EGELnUHAbpCpd5P+aPZxqoR/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iO2oEHhA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FE2606A683
	for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 07:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iO2oEHhA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A26A1F000DA;
	Thu, 31 Dec 2026 07:53:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798703619;
	bh=olxAgyirgYPWpVQ4PHt0z9MC80CYOfvhy7/7Rp3nvYw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iO2oEHhAs45SWc497GuQ2hUeW7NbyWM5DRGQzpmyvIG0QN1qw1wuPeRb6xXC3r915
	 zHOWckBHGMi0mInOprpV/ld9/hiidEbhug1Fss+lVFa0g1Mb0PiWT4YbkLTLkM7mK/
	 CcmR0J8qW4VdOIPxbwgHo3yB8M0+wi4mxjoIFTR55liEL8gjcxiwN6xee8Ztacy7oC
	 saYSpZqPR9RhAh80JtSrp69anyDQIwXJnvLgA79QIqkRLZbhnIIB7KR9VvV9EU3sZQ
	 bO2P/2JyjAd5Bw72mhGaUMHmul2c6KTu5hVINRKi36i11MdikIUueB9NEdq2JyVVMI
	 +noV7cBl7Awcw==
Message-ID: <sashiko-outbox-293692@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] crypto: atmel - quiesce hardware and free IRQ on
 remove and probe error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuansheng Yang" <0xbeac@gmail.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, "Nicolas Ferre" <nicolas.ferre@microchip.com>, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>, "Claudiu Beznea" <claudiu.beznea@tuxon.dev>
Cc: "Corentin Labbe" <clabbe.montjoie@gmail.com>, linux-crypto@vger.kernel.org
In-Reply-To: <20261231073653.2236148-1-0xbeac@gmail.com>
References: <20261231073653.2236148-1-0xbeac@gmail.com>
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
Date: Thu, 31 Dec 2026 07:53:38 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] crypto: atmel: premature quiesce_done in DMA callbacks and
  untracked TX DMA
- [Medium] crypto: atmel: hot-path spin_lock_irqsave proliferation on
  dd->lock
- [Medium] crypto: atmel-tdes: unsynchronized DMA terminate in
  atmel_tdes_crypt_dma()
- [Medium] crypto: atmel-aes: sleep-in-atomic terminate_sync in
  atmel_aes_dma_start()
--

commit fdfac7b779f658638abdc32f15071b5b61d7a1f2
Author: Yuansheng Yang <0xbeac@gmail.com>

crypto: atmel - quiesce hardware and free IRQ on remove and probe error

This patch switches atmel-aes, atmel-sha, and atmel-tdes to plain
request_irq()/free_irq() after DMA and buffer setup, and adds
atmel_{aes,sha,tdes}_quiesce() to drain active and queued requests via a
completion before masking interrupts, resetting the hardware, freeing the
IRQ, and killing tasklets.

> diff --git a/drivers/crypto/atmel-aes.c b/drivers/crypto/atmel-aes.c
> index a321dcfcf561d..d86de33193a1f 100644
> --- a/drivers/crypto/atmel-aes.c
> +++ b/drivers/crypto/atmel-aes.c

[ ... ]

> @@ -534,10 +574,22 @@ static inline int atmel_aes_complete(struct atmel_a=
es_dev *dd, int err)
>  			atmel_aes_ctr_update_req_iv(dd);
>  	}
> =20
> -	if (dd->is_async)
> -		crypto_request_complete(dd->areq, err);
> +	spin_lock_irqsave(&dd->lock, flags);
> +	dd->flags &=3D ~AES_FLAGS_BUSY;
> +	if (crypto_queue_len(&dd->queue))
> +		tasklet_schedule(&dd->queue_task);
> +	if (is_async)
> +		dd->active++;
> +	else
> +		done =3D atmel_aes_is_quiesced(dd);
> +	spin_unlock_irqrestore(&dd->lock, flags);
> =20
> -	tasklet_schedule(&dd->queue_task);
> +	if (is_async) {
> +		crypto_request_complete(areq, err);
> +		atmel_aes_put_active(dd);
> +	} else if (done) {
> +		complete(&dd->quiesce_done);
> +	}
> =20
>  	return err;
>  }

[Severity: Medium]
Does tracking dd->active under spin_lock_irqsave(&dd->lock) add avoidable
hot-path locking overhead across all three drivers?

In atmel-aes, an async DMA request with K transfers goes from one dd->lock
acquisition to 4 + 2K IRQ-disabling lock pairs across handle_queue(),
complete(), dma_start(), and dma_callback().  atmel-sha and atmel-tdes
incur the same per-request and per-DMA-chunk locking, with atmel-sha's
slow path adding two extra lock cycles per 256-byte SHA_BUFFER_LEN chunk.

In addition, active and stopping sit at the tail of struct
atmel_{aes,sha,tdes}_dev away from lock and flags, pulling an extra
cacheline under dd->lock on each update.  Using percpu_ref, or an atomic_t
counter checked only when unlikely(READ_ONCE(dd->stopping)), would avoid
acquiring dd->lock on the data path solely for teardown tracking.

[ ... ]

> @@ -874,7 +936,8 @@ static int atmel_aes_dma_start(struct atmel_aes_dev *=
dd,
> =20
>  output_transfer_stop:
>  	dmaengine_terminate_sync(dd->dst.chan);
> -unmap:
> +drop_active:
> +	atmel_aes_put_active(dd);
>  	atmel_aes_unmap(dd);
>  exit:
>  	return atmel_aes_complete(dd, err);
>  }

[Severity: Medium]
Can this error path sleep in atomic context and underflow dd->active?

atmel_aes_dma_start() runs in softirq/tasklet context (for example
atmel_aes_queue_task() -> atmel_aes_handle_queue() -> atmel_aes_start())
and from inside atmel_aes_dma_callback() on dd->dst.chan itself via
atmel_aes_ctr_transfer().  If the second atmel_aes_dma_transfer_start()
fails after DMA_DEV_TO_MEM was issued, dmaengine_terminate_sync() calls
dmaengine_synchronize(), which unconditionally invokes might_sleep() and
must not be called from atomic context or from a completion callback on
the same channel.

Because at_xdmac and at_hdmac do not implement .device_synchronize,
dmaengine_terminate_sync() also does not wait for an already-running or
queued atmel_aes_dma_callback().  If that callback runs alongside
drop_active:, dd->active is decremented twice and underflows to UINT_MAX,
permanently deadlocking atmel_aes_quiesce(), alongside double
atmel_aes_unmap() and double atmel_aes_complete().

[ ... ]

> @@ -887,6 +950,7 @@ static void atmel_aes_dma_callback(void *data)
>  	atmel_aes_unmap(dd);
>  	dd->is_async =3D true;
>  	(void)dd->resume(dd);
> +	atmel_aes_put_active(dd);
>  }

[Severity: Medium]
Can signaling quiesce_done from inside atmel_aes_dma_callback() race with
the DMA controller tasklet and dma_release_channel()?

Neither at_xdmac nor at_hdmac implements .device_synchronize, so
dma_release_channel() does not wait for the DMA tasklet to finish.  In
at_xdmac_tasklet(), the callback runs before descriptors are spliced back
onto atchan->free_descs_list, while at_xdmac_free_chan_resources() walks
and frees that list without locking or killing atchan->tasklet:

CPU0 (remove)                     CPU1 (at_xdmac_tasklet)
atmel_aes_quiesce()
  wait_for_completion(...)
                                  dmaengine_desc_get_callback_invoke()
                                    atmel_aes_dma_callback()
                                      atmel_aes_put_active()
                                        complete(&dd->quiesce_done)
atmel_aes_dma_cleanup()
  dma_release_channel(...)
    at_xdmac_free_chan_resources()
      /* walks free_descs_list */
                                  list_splice_tail_init(...,
                                    &atchan->free_descs_list)
                                    <-- list corruption / UAF

The same callback-signaling race affects atmel_sha_dma_callback(),
atmel_sha_dma_callback2(), and atmel_tdes_dma_callback(); on module
unload, remove() can also unmap driver text while the callback CPU is
still unwinding atmel_*_put_active().

Separately, TX DMA transfers in atmel_aes_dma_transfer_start()
(DMA_MEM_TO_DEV sets callback =3D NULL) and atmel_tdes_crypt_dma() (in_desc
has no callback) are not tracked by dd->active, so the TX channel can
still be active when dma_release_channel() runs, racing with
at_xdmac_free_chan_resources() or hitting BUG_ON(atc_chan_is_enabled()) in
atc_free_chan_resources().

[ ... ]

> diff --git a/drivers/crypto/atmel-tdes.c b/drivers/crypto/atmel-tdes.c
> index 562bff776a8a1..f8aec6e043aaf 100644
> --- a/drivers/crypto/atmel-tdes.c
> +++ b/drivers/crypto/atmel-tdes.c

[ ... ]

> @@ -403,10 +444,25 @@ static int atmel_tdes_crypt_dma(struct atmel_tdes_d=
ev *dd,
> =20
>  	dmaengine_desc_set_callback(out_desc, atmel_tdes_dma_callback, NULL, dd=
);
> =20
> -	dmaengine_submit(out_desc);
> +	spin_lock_irqsave(&dd->lock, flags);
> +	dd->active++;
> +	spin_unlock_irqrestore(&dd->lock, flags);
> +
> +	cookie =3D dmaengine_submit(out_desc);
> +	err =3D dma_submit_error(cookie);
> +	if (err) {
> +		atmel_tdes_put_active(dd);
> +		return err;
> +	}
>  	dma_async_issue_pending(dd->dma_lch_out.chan);
> =20
> -	dmaengine_submit(in_desc);
> +	cookie =3D dmaengine_submit(in_desc);
> +	err =3D dma_submit_error(cookie);
> +	if (err) {
> +		dmaengine_terminate_async(dd->dma_lch_out.chan);
> +		atmel_tdes_put_active(dd);
> +		return err;
> +	}
>  	dma_async_issue_pending(dd->dma_lch_in.chan);
> =20
>  	return 0;

[Severity: Medium]
Can calling dmaengine_terminate_async() and atmel_tdes_put_active() here
unmap active DMA buffers and underflow dd->active?

out_desc is issued before in_desc is submitted.  If dma_submit_error()
triggers on in_desc, dmaengine_terminate_async() does not guarantee that
the transfer or atmel_tdes_dma_callback() has finished before
atmel_tdes_crypt_start() unmaps dd->out_sg and completes the request.

If atmel_tdes_dma_callback() runs concurrently or was already queued, it
schedules done_task spuriously and decrements dd->active a second time,
underflowing it to UINT_MAX and permanently deadlocking
atmel_tdes_quiesce().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231073653.2236=
148-1-0xbeac@gmail.com?part=3D1
