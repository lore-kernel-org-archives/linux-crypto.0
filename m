Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330257;
	b=UVp6R/KfSQSN/KRDeFD93K+AAQ4zQBfVdssBzv0YazRMyhhPln+9xT7FTV8nq2gCAKCz
	 tnF7gwraN3DjN6Z16ioQwHcPZqg9B+s4y5gcCo+N36v5q4SwbuFovSi4l4bzQCqxemThk
	 pN8oW8sZ/k1eh439emqDrSB5You7AylIwYhfZ1W8zln5/iTl8dm4ebLG7sb3Q7EPXZnP+
	 +VBSVc3INwfujvQQiFeuacJFmK2ClLuz6aTNm6Dy+lHot7buxq2qTeTSvDAGv8/tylATA
	 UqW/gT0F2nmOX2FiC1RfWlwZUa0weJUvuMOyzaTsW5T6NeqpSLwyflfIumeHJBMO/8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330257;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L88P29130VZPpBAcR2MkAOXUpZc/kqZZrvcAxtmZvIA=;
	b=McXZ2DeyHH5bZvUBVsB9uEtktPi/mey/oVStqG5plLfUPn+SrzcFcaLgBjRGHZKDeheQ
	 dBmDpTE7iY+p7ScxwChSCUrIMe3TMZM2qotv5DB5mYGDAyG3zWWONvHum/66Q+WQvHBK9
	 g0GMuyCLDFehrAhULGwExby2E4ChAGn1Wupw/WnNFmbiFYJl7+/nRHNnnOTtDr5mk5xE5
	 tq9+HzWCVcynpc+zQbOmeqm8utVNela2ly9r6SSvnFNreQPiU2n3vQZKvi2KpUq/BgnSG
	 kTfjQwNXRMSDgNFstqHnGYCYlproqRfDKjVbPlaoV9QDdexFopBM01eIAh0zNTXBIew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZubtGall;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B87A606A31D
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 10:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZubtGall
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6765B1F00936;
	Tue, 15 Dec 2026 10:24:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797330257;
	bh=L88P29130VZPpBAcR2MkAOXUpZc/kqZZrvcAxtmZvIA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZubtGally4vNUPbdHa24PJAP7CO79UK1GZd+pYNpNYqL6KHO9LJKQfcQnIC74dBl4
	 1LxTiqnD8IjmlrUiGMZJsZ9ceiIYo0ZSE8mIiFhgg5bbA/17+X2JkwkjYft6ijOrRh
	 BuoGtKyYJ+c+ilq8iUtq9QTx7Rd3MapEnqFS+PvDYSFAO/cK+tuhL2Uf0BjP+2kqAW
	 KI8D+DJMra5dOz8+BUD/ner+dlxuG6AntFMTeVMG+kGswS6cAXn/DSE9V5FtLXFtmS
	 wqk7aHrb3OJ26/wfWN3+aq1orgL+lz53DH1YsobTpWjCq4apDojA6ZbDQQyLrhTZ0n
	 XJ98hrFdWafwg==
Message-ID: <sashiko-outbox-270373@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 1/2] crypto: ti - Add support for SHA224/256/384/512
 in DTHEv2 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "T Pratham" <t-pratham@ti.com>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>
Cc: "Sebin Francis" <sebin.francis@ti.com>, "Manorit Chawdhry" <m-chawdhry@ti.com>, "Vishal
 Mahaveer" <vishalm@ti.com>, "Praneeth Bajjuri" <praneeth@ti.com>, linux-crypto@vger.kernel.org
In-Reply-To: <20261215100554.3865990-2-t-pratham@ti.com>
References: <20261215100554.3865990-1-t-pratham@ti.com>
 <20261215100554.3865990-2-t-pratham@ti.com>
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
Date: Tue, 15 Dec 2026 10:24:16 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] crypto: ti: re-registering hash_algs inflates statesize and
  cra_reqsize
- [Medium] crypto: ti: 64-bit modulo in dthe_hash_import() breaks 32-bit
  builds
- [Medium] crypto: ti: host-endian IDIGEST access breaks big-endian SHA
  digests
- [Medium] crypto: ti: dthe_hash_run_dma() clobbers state and skips
  reset on timeout
- [Medium] crypto: ti: 10 ms sleep_us=3D0 busy-poll in
  dthe_aead_read_tag() RT kthread
--

commit 02c264f115d4d5f6b5dfacdf74fa6ea0c9e2b89c
Author: T Pratham <t-pratham@ti.com>

crypto: ti - Add support for SHA224/256/384/512 in DTHEv2 driver

This commit adds SHA224, SHA256, SHA384, and SHA512 hashing support to
the TI DTHEv2 crypto driver, splitting the AES and hash crypto engines
and contexts.

> diff --git a/drivers/crypto/ti/dthev2-aes.c b/drivers/crypto/ti/dthev2-ae=
s.c
> index 3d494de552656..60a9b5e14dc80 100644
> --- a/drivers/crypto/ti/dthev2-aes.c
> +++ b/drivers/crypto/ti/dthev2-aes.c

[ ... ]

> @@ -741,7 +739,7 @@ static int dthe_aead_read_tag(struct dthe_aes_req_ctx=
 *rctx, u32 *tag)
> =20
>  	ret =3D readl_relaxed_poll_timeout(aes_base_reg + DTHE_P_AES_CTRL, val,
>  					 (val & DTHE_AES_CTRL_SAVED_CTX_READY),
> -					 0, POLL_TIMEOUT_INTERVAL);
> +					 0, DTHE_POLL_TIMEOUT_INTERVAL);
>  	if (ret)
>  		return ret;

[Severity: Medium]
Can this busy-spin for up to 10 ms at real-time priority?

DTHE_POLL_TIMEOUT_INTERVAL expands the timeout from HZ (250 to 1000 us)
to 10 ms while sleep_us remains 0, and dthe_aead_read_tag() runs in the
SCHED_FIFO aes_engine kthread.  On an AEAD DMA timeout, dthe_aead_run()
still sets do_tag_ops and calls dthe_aead_read_tag(), which will spin
without sleeping for the full 10 ms and starve other tasks on that CPU.
Passing a small non-zero sleep_us (such as 10, as in dthe_hash_run_dma())
avoids busy-spinning without adding latency when SAVED_CTX_READY is
already set.

> diff --git a/drivers/crypto/ti/dthev2-hash.c b/drivers/crypto/ti/dthev2-h=
ash.c
> new file mode 100644
> index 0000000000000..55d01c9b96a6c
> --- /dev/null
> +++ b/drivers/crypto/ti/dthev2-hash.c

[ ... ]

> +	if (dthe_hash_has_flag(rctx, DTHE_HASH_FLAG_IDIGEST_AVAIL)) {
> +		for (int i =3D 0; i < ctx->idigest_size / sizeof(u32); ++i)
> +			writel_relaxed(rctx->idigest[i],
> +				       sha_base_reg +
> +				       DTHE_P_HASH512_IDIGEST_A +
> +				       (DTHE_REG_SIZE * i));

[Severity: Medium]
Will these IDIGEST register accesses byte-swap digests on big-endian
kernels?

dthe_hash_state_to_sw() and dthe_hash_state_from_sw() treat rctx->idigest
as a big-endian byte stream, but dthe_hash_run_dma() writes it directly
via writel_relaxed() and reads registers back via
put_unaligned(readl_relaxed(...), &dst[i]).  On a big-endian CPU,
writel_relaxed() and readl_relaxed() swap each 32-bit word, corrupting
final digests and exported/imported state.  Using get_unaligned_le32() on
write and put_unaligned_le32() on readback preserves byte order on both
endiannesses.

[ ... ]

> +	ret =3D wait_for_completion_timeout(&rctx->hash_compl,
> +					  msecs_to_jiffies(DTHE_DMA_TIMEOUT_MS));
> +	if (!ret) {
> +		dmaengine_terminate_sync(dev_data->dma_sha_tx);
> +		ret =3D -ETIMEDOUT;
> +	} else {
> +		ret =3D 0;
> +	}
> +
> +	/* Poll output ready status register */
> +	if (!ret)
> +		ret =3D readl_relaxed_poll_timeout(sha_base_reg + DTHE_P_HASH_IRQSTATU=
S, _status,
> +						 (_status & DTHE_HASH_IRQSTATUS_OP_READY),
> +						 10, DTHE_POLL_TIMEOUT_INTERVAL);
> +
> +	/*
> +	 * We need to read the output registers when doing final operation even=
 in case of failure
> +	 * (ret !=3D 0) to clear them properly for future operations. Read them=
 everytime regardless
> +	 * to simplify logic here. But the function returning a non-zero value =
should indicate that
> +	 * something went wrong and the result value should not be used.
> +	 */
> +	if (dthe_hash_flag_is_op(rctx, DTHE_HASH_OP_UPDATE)) {
> +		/* If coming from update, we need to read the idigest and store it for=
 future */
> +		dst =3D rctx->idigest;
> +		dst_len =3D ctx->idigest_size / sizeof(u32);
> +	} else {
> +		/* If coming from finup or final, we need to read the final digest */
> +		dst =3D (u32 *)req->result;
> +		dst_len =3D ds / sizeof(u32);
> +	}
> +
> +	for (int i =3D 0; i < dst_len; ++i)
> +		put_unaligned(readl_relaxed(sha_base_reg +
> +					    DTHE_P_HASH512_IDIGEST_A +
> +					    (DTHE_REG_SIZE * i)),
> +			      &dst[i]);
> +
> +	/* Always need to read digestcnt to trigger completion */
> +	rctx->digestcnt[0] =3D readl_relaxed(sha_base_reg + DTHE_P_HASH512_DIGE=
ST_COUNT);
> +	dthe_hash_flag_set(rctx, DTHE_HASH_FLAG_IDIGEST_AVAIL);

[Severity: Medium]
On a DMA or OP_READY timeout, should this avoid clobbering req->result
and rctx state?

When ret is non-zero, falling through writes unready or stale hardware
registers into req->result or rctx->idigest, overwrites
rctx->digestcnt[0], and sets DTHE_HASH_FLAG_IDIGEST_AVAIL; dummy reads
needed to clear the hardware on error should be discarded instead.

In addition, after dmaengine_terminate_sync() aborts a transfer
mid-stream, the SHA engine is neither soft-reset nor polled for
DTHE_HASH_IRQSTATUS_CTX_READY before subsequent requests, which can leave
it wedged waiting for the remaining bytes of DTHE_P_HASH512_LENGTH.

[ ... ]

> +static int dthe_hash_import(struct ahash_request *req, const void *in)
> +{
> +	struct dthe_hash_req_ctx *rctx =3D ahash_request_ctx_dma(req);
> +	struct crypto_ahash *tfm =3D crypto_ahash_reqtfm(req);
> +	struct dthe_hash_tfm_ctx *ctx =3D crypto_ahash_ctx(tfm);
> +	unsigned int bs =3D crypto_ahash_blocksize(tfm);
> +	union {
> +		const u8 *u8;
> +		const u64 *u64;
> +	} p =3D { .u8 =3D in };
> +
> +	p.u8 +=3D ctx->idigest_size;
> +	rctx->digestcnt[0] =3D get_unaligned(p.u64++);
> +
> +	if (ctx->idigest_size =3D=3D SHA512_DIGEST_SIZE)
> +		rctx->digestcnt[1] =3D get_unaligned(p.u64);
> +
> +	if (rctx->digestcnt[0] % bs)
> +		return -EINVAL;

[Severity: Medium]
Will rctx->digestcnt[0] % bs break 32-bit COMPILE_TEST builds?

digestcnt[0] is u64 and bs is a runtime unsigned int, so the modulo emits
a 64-bit division helper (__umoddi3 or __aeabi_uldivmod) that fails to
link on 32-bit architectures.  Since SHA-2 block sizes are powers of two,
!IS_ALIGNED(rctx->digestcnt[0], bs) avoids 64-bit division.

[ ... ]

> +int dthe_register_hash_algs(void)
> +{
> +	return crypto_engine_register_ahashes(hash_algs, ARRAY_SIZE(hash_algs));
> +}
> +
> +void dthe_unregister_hash_algs(void)
> +{
> +	crypto_engine_unregister_ahashes(hash_algs, ARRAY_SIZE(hash_algs));
> +}

[Severity: High]
Does re-registering the static hash_algs[] array inflate statesize and
cra_reqsize?

In ahash_prepare_alg(), CRYPTO_AHASH_ALG_BLOCK_ONLY adds
cra_blocksize + 1 to both base->cra_reqsize and alg->halg.statesize in
place on every registration, and crypto_unregister_ahash() never reverses
it.  After a sysfs unbind/rebind (or probe retry after a failed
dthe_register_aes_algs()), sha512-dthev2 statesize grows from 209 to 338,
leaving a 129-byte uninitialized gap in the stack buffer state[] inside
ahash_do_req_chain() when exporting to or importing from the software
fallback.  That corrupts digests and hashes uninitialized kernel stack
bytes (reachable by unprivileged users via AF_ALG hmac(sha512)), and a
third bind pushes statesize past HASH_MAX_STATESIZE so virtual-buffer
requests fail with -ENOSYS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215100554.3865=
990-1-t-pratham@ti.com?part=3D1
