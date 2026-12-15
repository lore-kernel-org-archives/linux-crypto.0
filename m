Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330142;
	b=VM2gLgrDKvXpwKcB24I3Gh3mwAmdAyvzFjOjra4eWcKjZk+X7PhWsC1jC5wmFoqc86F/
	 drWDiOZdZRsEcr8lQBXqGYznIXmv4n1P9fdAOXBBCuPJ4L54xk+yeFHbMyCA18DCbAt+u
	 2VYeJlarX1qyFzHc2/XnSEiscw2ZpJdvYWPUMUH9XOY306uVC5j+br37Xh86aDfLEvr1K
	 WF4CF6zPbRSVZ57qFr2XLYssNOhyVIE5NsXEL4bbwmJ3sDmRZtRVkT6hygB8SSO7sirUv
	 nBffwpDSZE4+eb2VxnPXfuSwcSKdmQXnH4n9V1FvvzO7rNVUFfVQ838Umfsp3Ehmjsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330142;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t8qOQMaMXXrNz8NvajHcXMuW5gpA5YqkoH1UheRm0UQ=;
	b=OfJHWQghIy8lwWLUbGFxatX+5MEPh0GAX/2JiTu8VWmG4vi1Jp7hSFVQJk58R5kfJBBl
	 OxfkTNQWd5jmU4iIKH8v93UaYborM+D3e0UiBje1qjC9d4iEvvlSy0PCWICiODIIsurpp
	 D7AIDkSdKFftuVk5RmwD4dHM7ESATLlZigOML3qoZi6ynQXxd1zZcBlxOHpi6LN/pqz5S
	 uoXULEpcbSe9gnSjCnfNgSPuus8RoKCMzyLhWOv793wsFXb1OcSAiOvQsotk4YyzV1J2Q
	 LMRhUKF0a7X7VvePRrLfPQmGNEnbymBwfqPTlICjIbGm4Vm7H3aIFxMKnffZQiS1XRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oK7XN7RH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A955606A31D
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 10:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oK7XN7RH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF9271F00936;
	Tue, 15 Dec 2026 10:22:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797330142;
	bh=t8qOQMaMXXrNz8NvajHcXMuW5gpA5YqkoH1UheRm0UQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oK7XN7RHw64vxXH5LbeNrmODRnxEKrXd2BvoEqgZnZanRns9RzKzDNED2pcb3zNPT
	 LalK4HUW0L3oQFERJT5lbIUSGRxG35oqCnc5/ben0dvP4w9FYu9SUGdqMUtGjuoLcY
	 wcybtghatKPh8SLZu2BfQvSEgquGvl0dhsBQDlsH9fjuk8HJ5q/yHBkpypwi3DFAYn
	 clvzm+gMcKgIvLz1cY5MplIrz8YpWfA6f9x6Gq+GmUxro2qEnAPuAF7XZWG099BnSN
	 KglsbFkX/7uS6r9aJDu7U4ka+9H4YaqDY/ZTSNE1giahj/LDiYqJ5TWFAJiIqudQCF
	 8OQeZt1B9dcGA==
Message-ID: <sashiko-outbox-270370@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 2/2] crypto: ti - Add support for HMAC in DTHEv2
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "T Pratham" <t-pratham@ti.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
Cc: "Sebin Francis" <sebin.francis@ti.com>, "Manorit Chawdhry" <m-chawdhry@ti.com>, "Vishal
 Mahaveer" <vishalm@ti.com>, "Praneeth Bajjuri" <praneeth@ti.com>, linux-crypto@vger.kernel.org
In-Reply-To: <20261215100554.3865990-3-t-pratham@ti.com>
References: <20261215100554.3865990-1-t-pratham@ti.com>
 <20261215100554.3865990-3-t-pratham@ti.com>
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
Date: Tue, 15 Dec 2026 10:22:21 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] crypto: ti: unnecessary synchronous engine round-trip in
  dthe_hmac_setkey()
- [Medium] crypto: ti: leak of HMAC inner key state into req->result on
  timeout
- [Low] crypto: ti: redundant select CRYPTO_HMAC in Kconfig
- [Low] crypto: ti: raw HMAC-SHA224/256 key tail left uncleared in ctx
  union
- [Low] crypto: ti: non-constant-time memcmp() on HMAC state in
  dthe_hash_import()
--

commit d8a6db977c62dd559223a0e7f8b11dfc485149d8
Author: T Pratham <t-pratham@ti.com>

crypto: ti - Add support for HMAC in DTHEv2 driver

This commit adds HMAC-SHA512, HMAC-SHA384, HMAC-SHA256, and HMAC-SHA224
support to the TI DTHEv2 hashing engine driver, including hardware key
preprocessing with a software fallback.

> diff --git a/drivers/crypto/ti/Kconfig b/drivers/crypto/ti/Kconfig
> index 90af2c7cb1c55..200728b919fca 100644
> --- a/drivers/crypto/ti/Kconfig
> +++ b/drivers/crypto/ti/Kconfig
> @@ -12,6 +12,7 @@ config CRYPTO_DEV_TI_DTHEV2
>  	select CRYPTO_CCM
>  	select CRYPTO_SHA256
>  	select CRYPTO_SHA512
> +	select CRYPTO_HMAC
>  	select SG_SPLIT
>  	help
>  	  This enables support for the TI DTHE V2 hw cryptography engine

[Severity: Low]
Is select CRYPTO_HMAC needed here?  CRYPTO_SHA256 and CRYPTO_SHA512 already
register the hmac(sha224), hmac(sha256), hmac(sha384), and hmac(sha512)
software fallbacks and select the library helpers used by dthev2-hash.c, so
selecting CRYPTO_HMAC pulls in the generic hmac template unnecessarily.

> diff --git a/drivers/crypto/ti/dthev2-common.h b/drivers/crypto/ti/dthev2=
-common.h
> index dbf403af44203..5dc17cd2ffc2f 100644
> --- a/drivers/crypto/ti/dthev2-common.h
> +++ b/drivers/crypto/ti/dthev2-common.h

[ ... ]

> @@ -147,11 +152,23 @@ struct dthe_aes_req_ctx {
>   * @dev: Device this transform is bound to.
>   * @hash_mode: Hashing Engine mode
>   * @idigest_size: intermediate digest size in bytes of the hash algorith=
m selected
> + * @keylen: Key length for HMAC algorithms
> + * @key: Buffer storing the raw HMAC key
> + * @istate: buffer to store the HMAC inner digest/ipad, in hardware regi=
ster format
> + * @ostate: buffer to store the HMAC outer digest/opad, in hardware regi=
ster
>   */
>  struct dthe_hash_tfm_ctx {
>  	struct device *dev;
>  	enum dthe_hash_alg_sel hash_mode;
>  	unsigned int idigest_size;
> +	unsigned int keylen;
> +	union {
> +		u32 key[DTHE_MAX_HMAC_KEYSIZE / sizeof(u32)];
> +		struct {
> +			u32 istate[SHA512_DIGEST_SIZE / sizeof(u32)];
> +			u32 ostate[SHA512_DIGEST_SIZE / sizeof(u32)];
> +		};
> +	};
>  };

[Severity: Low]
Can raw key bytes remain in the unused half of istate after HMAC-SHA224 or
HMAC-SHA256 key setup?

For SHA-224 and SHA-256, dthe_hmac_setkey() copies up to 64 bytes of raw
key into ctx->key[], while dthe_hmac_run_key_preprocess() and
dthe_hmac_preparekey_sw() only overwrite the first 32 bytes of ctx->istate[]
and ctx->ostate[].

Because ostate starts at byte offset 64 in the union, bytes 32..63 of a
33..64-byte key stay in ctx->istate[] for the lifetime of the transform.
Clearing that tail with memzero_explicit() avoids leaving raw key bytes
in memory.

> diff --git a/drivers/crypto/ti/dthev2-hash.c b/drivers/crypto/ti/dthev2-h=
ash.c
> index 55d01c9b96a6c..b75214fb47715 100644
> --- a/drivers/crypto/ti/dthev2-hash.c
> +++ b/drivers/crypto/ti/dthev2-hash.c

[ ... ]

> @@ -289,6 +307,14 @@ static int dthe_hash_run_dma(struct ahash_request *r=
eq, struct sg_table *src, si
> =20
>  		writel_relaxed(rctx->digestcnt[0],
>  			       sha_base_reg + DTHE_P_HASH512_DIGEST_COUNT);
> +	} else if (is_hmac) {
> +		for (int i =3D 0; i < ctx->idigest_size / sizeof(u32); ++i)
> +			writel_relaxed(ctx->istate[i],
> +				       sha_base_reg +
> +				       DTHE_P_HASH512_IDIGEST_A +
> +				       (DTHE_REG_SIZE * i));
> +		writel_relaxed(rctx->digestcnt[0],
> +			       sha_base_reg + DTHE_P_HASH512_DIGEST_COUNT);
>  	} else {
>  		hash_mode |=3D DTHE_HASH_MODE_USE_ALG_CONST;
>  	}

[Severity: Medium]
Can a DMA or poll timeout leak ctx->istate into req->result?

Later in dthe_hash_run_dma(), the readout loop runs even when ret is
non-zero so the output registers are cleared:

drivers/crypto/ti/dthev2-hash.c:dthe_hash_run_dma() {
    ...
	for (int i =3D 0; i < dst_len; ++i)
		put_unaligned(readl_relaxed(sha_base_reg +
					    DTHE_P_HASH512_IDIGEST_A +
					    (DTHE_REG_SIZE * i)),
			      &dst[i]);
    ...
}

For a timed-out HMAC finup, final, or digest, DTHE_P_HASH512_IDIGEST_A still
holds the preloaded secret ctx->istate or an unclosed inner hash state,
writing key-derived material into req->result.  Callers like ah_output_done=
()
copy req->result into the skb and free its buffer with kfree() even on erro=
r.

When ret is non-zero, draining DTHE_P_HASH512_IDIGEST_A into a discarded
local variable instead of writing to dst would avoid exposing secret state.

[ ... ]

> @@ -541,17 +624,25 @@ static int dthe_hash_import(struct ahash_request *r=
eq, const void *in)
> =20
>  	p.u8 +=3D ctx->idigest_size;
>  	rctx->digestcnt[0] =3D get_unaligned(p.u64++);
> +	rctx->digestcnt[1] =3D 0;
> =20
>  	if (ctx->idigest_size =3D=3D SHA512_DIGEST_SIZE)
>  		rctx->digestcnt[1] =3D get_unaligned(p.u64);
> =20
> -	if (rctx->digestcnt[0] % bs)
> +	if ((!rctx->digestcnt[1] && rctx->digestcnt[0] < freshcnt) ||
> +	    rctx->digestcnt[0] % bs)
>  		return -EINVAL;
> =20
>  	rctx->flags =3D 0;
> =20
> -	if (rctx->digestcnt[0] =3D=3D 0 && rctx->digestcnt[1] =3D=3D 0)
> +	if (rctx->digestcnt[0] =3D=3D freshcnt && rctx->digestcnt[1] =3D=3D 0) {
> +		if (ctx->keylen > 0) {
> +			dthe_hash_state_from_sw(ctx, in, rctx->idigest);
> +			if (memcmp(rctx->idigest, ctx->istate, ctx->idigest_size))
> +				return -EINVAL;
> +		}
>  		return 0;
> +	}

[Severity: Low]
Should this comparison against ctx->istate use crypto_memneq() instead of
memcmp()?  Because ctx->istate is secret key-derived state, non-constant-ti=
me
memcmp() creates a timing side channel if untrusted state is ever passed to
crypto_ahash_import().

[ ... ]

> +	/* Unlikely, but fallback to sw for key prep if hw fails */
> +	if (unlikely(dthe_hmac_preparekey_hw(tfm)))
> +		dthe_hmac_preparekey_sw(ctx);
> +
> +	return 0;
> +}

[Severity: Medium]
Does dthe_hmac_setkey() need the synchronous hardware engine round-trip at
all, given that dthe_hmac_preparekey_sw() is already implemented?

Every setkey() allocates an ahash_request, contends on the single shared
hash_engine queue, blocks behind queued DMA jobs, and polls
DTHE_P_HASH_IRQSTATUS inside the engine kthread.

Because all four HMAC algorithms set CRYPTO_ALG_NEED_FALLBACK,
crypto_ahash_setkey() runs software key preparation on the fallback tfm on
every call anyway.

Calling dthe_hmac_preparekey_sw() directly with (key, keylen) avoids the
allocation, head-of-line blocking, and polling, while dropping
dthe_hmac_preparekey_hw(), dthe_hmac_run_key_preprocess(),
DTHE_HASH_OP_KEY_PREPROCESS, manual oversized-key hashing, and the ctx unio=
n.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215100554.3865=
990-1-t-pratham@ti.com?part=3D2
