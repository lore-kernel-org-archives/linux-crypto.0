Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838619;
	b=LWQajeLIwFdRNjhp9nM/oPrBvrwuF6ExHr8hfSpUE8mDMcjCa+aeDdurdNglCLz1HzEF
	 lzo9Q3qDVK2wiWMSjlKrVW/xIiizbzA0c6pNfzDPRi9d9QdQvIlSqQgBUZ2/rRy592B4R
	 tRJzEr3+0GVdRrzFHGliEED2fV9/UNMPKP9wlmB/evrQuVegORekwVv22prg8livaPyPl
	 XfABsC4EUZaxTv/c2G8hnVCu6zQow5sSPuVeIR+A/8s6VR+qu3se/N2Aq7U/hahE6Gshm
	 PX/QxzkxDWZK/dykVyJ2xK4YSTlIe3uPvNI8lkd21tB8v2xmlc3CGLyFtGTHGQOE0og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838619;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CAqYFNOEM7TGNucC/t8jxBfUXxFBoqce8Cdj9RcUfbo=;
	b=kwZJ4gTh053H36BSAEh6n60/GQmxdBtgcwxCzC411d2dm2DDp8GnUVtfDeSYndsV0EAv
	 f9kZ1mI0iBERnMGZ90neiVo7EFv+5RDheBx45r5+iGW8nljME0VGPSFD03DM1c7EU9y8u
	 TvAv8SqxoEOuB9HOH+NKtwIrEDQw4hVsL3n+tDMC1QBUSunrodk/zw5IaM5UjUz8Hk4dY
	 DU1RHCkg2rYFZ+2AUj2XupBsnPrl5d6QC1b4r8Ll7owoUKH38P66hFsI5Llfl5neOMAYj
	 QO6hEhsB2Pzbe4oXL6tfefHJ5FXVjuMJTgofuVVVrRoewLbvRDMxmmcVVwxQHpszzmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnT2v6t+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D4A606A31A
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 07:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnT2v6t+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9607B1F000D9;
	Mon, 21 Dec 2026 07:36:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838619;
	bh=CAqYFNOEM7TGNucC/t8jxBfUXxFBoqce8Cdj9RcUfbo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gnT2v6t+5ijakM1G1BxwKPgRvTQRy+BiUtrzultTsEf9EkDCn1e4kMbZs/uKhZFeY
	 eBrXm9BPbjo3Mls+fk9/wZ3WGrI2ZOP/lPr5FDPh/OK3QzNc0vwxiLigFuhFPh+BNz
	 n2V53+VV59CYRAGU1Z4SIcdBWIT5SDR92Ch33rh0s3CULjpz/4H4SKiR3rkzS3gzGs
	 OYIR2ZW90hN96mwgcV4mynTkwjuGtwicB8vMbQHxU8ZH2+HWyxjBtzCuNLmQ33mlmx
	 JN77WfI6WF5zKAbf8rDhaGTqXLMBNUr1nR4u25y8IijrR0Yn6XTpqS/X6LKmiQEpL5
	 iH0VVOivZqFGQ==
Message-ID: <sashiko-outbox-281112@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] crypto: atmel-sha - clear SHA_FLAGS_BUSY after
 completing request
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lei Guo" <M202572300@hust.edu.cn>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S . Miller" <davem@davemloft.net>
Cc: "Nicolas Ferre" <nicolas.ferre@microchip.com>, "Alexandre Belloni" <alexandre.belloni@bootlin.com>, "Claudiu
 Beznea" <claudiu.beznea@tuxon.dev>, "Cyrille Pitchen" <cyrille.pitchen@atmel.com>, "Karl
 Mehltretter" <kmehltretter@gmail.com>, linux-crypto@vger.kernel.org
In-Reply-To: <20261221072405.2210965-1-M202572300@hust.edu.cn>
References: <20261221072405.2210965-1-M202572300@hust.edu.cn>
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
Date: Mon, 21 Dec 2026 07:36:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] crypto: atmel-sha: re-entrant atmel_sha_complete() clobbers
  active flags
- [Medium] crypto: atmel-sha: holding SHA_FLAGS_BUSY across completion
  stalls hardware
--

commit 67815e5991bdf33fc09716033941d0d3e95184da
Author: Lei Guo <M202572300@hust.edu.cn>

crypto: atmel-sha - clear SHA_FLAGS_BUSY after completing request

This commit moves the clearing of SHA_FLAGS_BUSY and other per-request
flags in atmel_sha_complete() to after clk_disable() and
ahash_request_complete(), protecting the update with dd->lock.

> diff --git a/drivers/crypto/atmel-sha.c b/drivers/crypto/atmel-sha.c
> index d0216e3c5c76c..8bd3b5026c43b 100644
> --- a/drivers/crypto/atmel-sha.c
> +++ b/drivers/crypto/atmel-sha.c
> @@ -283,16 +283,19 @@ static inline void atmel_sha_write(struct atmel_sha=
_dev *dd,
>  static inline int atmel_sha_complete(struct atmel_sha_dev *dd, int err)
>  {
>  	struct ahash_request *req =3D dd->req;
> -
> -	dd->flags &=3D ~(SHA_FLAGS_BUSY | SHA_FLAGS_FINAL | SHA_FLAGS_CPU |
> -		       SHA_FLAGS_DMA_READY | SHA_FLAGS_OUTPUT_READY |
> -		       SHA_FLAGS_DUMP_REG);
> +	unsigned long flags;
> =20
>  	clk_disable(dd->iclk);
> =20
>  	if ((dd->is_async || dd->force_complete) && req->base.complete)
>  		ahash_request_complete(req, err);
> =20
> +	spin_lock_irqsave(&dd->lock, flags);
> +	dd->flags &=3D ~(SHA_FLAGS_BUSY | SHA_FLAGS_FINAL | SHA_FLAGS_CPU |
> +		       SHA_FLAGS_DMA_READY | SHA_FLAGS_OUTPUT_READY |
> +		       SHA_FLAGS_DUMP_REG);
> +	spin_unlock_irqrestore(&dd->lock, flags);
> +
>  	/* handle new request */
>  	tasklet_schedule(&dd->queue_task);

[Severity: High]
Can re-entrant calls to atmel_sha_complete() clear SHA_FLAGS_BUSY and the
transfer flags of a newly started request?

When an authenc AEAD request has a non-4-byte-aligned assoclen,
atmel_aes_authenc_init() sets AES_FLAGS_OWN_SHA and calls
atmel_sha_authenc_init(), which rejects it with -EINVAL while
dd->force_complete is true:

CPU0                                    CPU1
atmel_sha_authenc_init()
  atmel_sha_complete(dd, -EINVAL)
    clk_disable(dd->iclk)
    ahash_request_complete()
      ...
      atmel_aes_authenc_complete()
        atmel_sha_authenc_abort()
          atmel_sha_complete(dd, 0)
            clk_disable(dd->iclk)
            dd->flags &=3D ~SHA_FLAGS_BUSY
            tasklet_schedule(queue_task)
                                        atmel_sha_handle_queue()
                                          dd->flags |=3D SHA_FLAGS_BUSY
                                          /* starts new SHA request */
      crypto_request_complete(areq)
    dd->flags &=3D ~SHA_FLAGS_BUSY        <-- wipes active request flags

Once the outer call clears SHA_FLAGS_BUSY, atmel_sha_irq() drops the
hardware completion interrupt for the active request, hanging it
indefinitely, or another request can start concurrently on the same
hardware.

The same flag wipe can also happen on a single CPU if the AEAD completion
callback synchronously re-submits a request.  The re-entrant
atmel_sha_authenc_abort() also performs a second unbalanced
clk_disable(dd->iclk).

[Severity: Medium]
Does keeping SHA_FLAGS_BUSY set across ahash_request_complete() stall the
SHA engine while upper-layer completion callbacks run?

On the authenc path, ahash_request_complete() synchronously calls
atmel_sha_authenc_complete() -> atmel_aes_authenc_final() ->
atmel_aes_complete() -> crypto_request_complete(), running AEAD and IPsec
completion work while dd->iclk is already disabled.

During that window, concurrent callers in atmel_sha_handle_queue() cannot
start queued work, and requests re-submitted from completion callbacks are
pushed off the synchronous path onto queue_task.

Snapshotting dd->is_async and dd->force_complete before clearing
SHA_FLAGS_BUSY under dd->lock would close the race without holding the
device busy across completion callbacks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221072405.2210=
965-1-M202572300@hust.edu.cn?part=3D1
