Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208564;
	b=TmRJmsaULMqAUrblvnzQcncX1emd7+RUf8eBIwzWeIP2RU3TZWWrUjyHSuqhbAoAU32j
	 tn3BS1ybzHeTQjz2ElE/g7yBHH+7l7cwGvQUW/7VXNtfqir1/yMw3l3XISWEqISporeai
	 4raMieN0Jcs/IINMqD59Wz4vzkmeHVOK/dxcT1Ap19W5BZVLXL6itaRO27kj8VZlFWgGD
	 z7cT1QcvNQsARv25EMFbKNKdXnteaaumilzkI0Msq+cHkX7Q/F5hNJj/VksVieq2hJCdK
	 Fn/hlnW9HQnPcaKpjJt0E1Q/ZAuoqbqm2/RMqqb7g9M2kSKw9buFhG19DacgiI2r+xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208564;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Ncif6PYPqBIh4dP8Ab/7oRWgbhw+/Ett/VfOXXeR+nQ=;
	b=xhK7GhnrG9PyjpqoouYGezvS90ZgTzn+I2v62f906hpC7TYsNAX50V38N/AJyMvQU7Hh
	 WGnzsl9TWBsQG4BDIBKaT02MMHhl6vT++h8V3whDfdWNXwxBr0IeNgEHsD4JbyWuCKpT+
	 bN0xPIBjksjTuUlWsqVgBg4cxTaCGyN+fMcgO0JzGcd4l8PWQpkbPnkYXMsYktnqugfrG
	 qrpn04LkmIA9SGVwUovdXDqDOSxx/elUpw0StM1xh3ppl6/S3MO0dxsCHocaQPBMS8Aks
	 HZoBhshSqyWNRjpTWBts4TuWnnCl0NMslwjnUI9HdhYKd7CWEWhQ+2E0PCET6pE1PUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LBQkk6pF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD8F606A339;
	Wed,  2 Dec 2026 10:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LBQkk6pF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 706B71F0089F;
	Wed,  2 Dec 2026 10:49:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796208564;
	bh=Ncif6PYPqBIh4dP8Ab/7oRWgbhw+/Ett/VfOXXeR+nQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LBQkk6pFEdqBbZfwc8swwT8cth5tKVMa85SPVwphChZfgW1gmxcX8zSHVIuCMd5dR
	 zwyc2WbZioCO/rRNgdfnUTpjl23y3gzv9qvoIPefPHY9eCqBM0h4bVJ/12cn2/sBOO
	 6gh9HlV/Vj18n88fsPQrzTstwfRtTjxzqNKyMNTNH3TVSMeczSypsHvkk/zXlMGSjy
	 5PYnC/vdSJUll1dzMPr+O7AINCDuypD31I+3L1EYtQi79NetPyWPZEkEg2PneiKvYd
	 FUW+GnIeLoezE4dwBvwDp+v8goXXp+h8hG4d19G5xshn+xLzsVU4+VA/502bo+J0qe
	 s/jUYXqwEQpJA==
Message-ID: <sashiko-outbox-245519@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 13/35] crypto: amlogic - Introduce hasher
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jose Nieto" <jnieto.alaber@gmail.com>, "Corentin Labbe" <clabbe@baylibre.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Kevin Hilman" <khilman@baylibre.com>, "Jerome
 Brunet" <jbrunet@baylibre.com>, "Martin Blumenstingl" <martin.blumenstingl@googlemail.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Alexey Romanov" <romanov.alexey2000@gmail.com>
In-Reply-To: <20261202100714.115460-14-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202100714.115460-14-jnieto.alaber@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 10:49:23 +0000
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] crypto: amlogic: 0-byte SHA DMA descriptor in
  meson_hasher_do_one_request()
- [High] crypto: amlogic - req->src accessed and DMA-mapped when
  ctx.nbytes is 0
--

commit 470bf846a5e172d8d1063a72443d578ed344e352
Author: Alexey Romanov <romanov.alexey2000@gmail.com>

crypto: amlogic - Introduce hasher

This commit adds asynchronous SHA1, SHA224, and SHA256 hash algorithm
support to the Amlogic GXL crypto driver.

> diff --git a/drivers/crypto/amlogic/amlogic-gxl-hasher.c b/drivers/crypto=
/amlogic/amlogic-gxl-hasher.c
> new file mode 100644
> index 0000000000000..c83739ec34566
> --- /dev/null
> +++ b/drivers/crypto/amlogic/amlogic-gxl-hasher.c
> @@ -0,0 +1,485 @@

[ ... ]

> +static int meson_hasher_req_map(struct ahash_request *req)
> +{
> +	struct crypto_ahash *tfm =3D crypto_ahash_reqtfm(req);
> +	struct meson_hasher_tfm_ctx *tctx =3D crypto_ahash_ctx_dma(tfm);
> +	struct meson_dev *mc =3D tctx->mc;
> +	int ret;
> +
> +	if (!req->nbytes)
> +		return 0;
> +
> +	ret =3D dma_map_sg(mc->dev, req->src, sg_nents(req->src), DMA_TO_DEVICE=
);
> +	if (!ret) {
> +		dev_err(mc->dev, "Cannot DMA MAP request data\n");
> +		return -ENOMEM;
> +	}
> +
> +	return 0;
> +}
> +
> +static void meson_hasher_req_unmap(struct ahash_request *req)
> +{
> +	struct crypto_ahash *tfm =3D crypto_ahash_reqtfm(req);
> +	struct meson_hasher_tfm_ctx *tctx =3D crypto_ahash_ctx_dma(tfm);
> +	struct meson_dev *mc =3D tctx->mc;
> +
> +	if (!req->nbytes)
> +		return;
> +
> +	dma_unmap_sg(mc->dev, req->src, sg_nents(req->src), DMA_TO_DEVICE);
> +}

[ ... ]

> +static unsigned int meson_setup_data_descs(struct hasher_ctx *ctx)
> +{
> +	struct ahash_request *req =3D ahash_request_cast(ctx->areq);
> +	struct meson_hasher_req_ctx *rctx =3D ahash_request_ctx(req);
> +	struct crypto_ahash *tfm =3D crypto_ahash_reqtfm(req);
> +	struct meson_hasher_tfm_ctx *tctx =3D crypto_ahash_ctx_dma(tfm);
> +	struct meson_dev *mc =3D tctx->mc;
> +	struct meson_flow *flow =3D &mc->chanlist[rctx->flow];
> +	struct hash_alg_common *alg =3D crypto_hash_alg_common(tfm);
> +	struct meson_alg_template *algt =3D container_of(alg,
> +		struct meson_alg_template, alg.ahash.base.halg);
> +	struct meson_desc *desc =3D &flow->tl[ctx->tloffset];
> +	u32 v;
> +
> +	ctx->tloffset++;
> +
> +	v =3D DESC_OWN | DESC_ENCRYPTION | DESC_OPMODE_SHA |
> +	    ctx->todo | algt->blockmode;
> +	if (rctx->begin_req) {
> +		rctx->begin_req =3D false;
> +		v |=3D DESC_BEGIN;
> +	}
> +
> +	if (!ctx->nbytes && rctx->final_req) {
> +		rctx->final_req =3D false;
> +		v |=3D DESC_END;
> +	}
> +
> +	if (!ctx->nbytes || ctx->tloffset =3D=3D MAXDESC || rctx->partial_mappe=
d)
> +		v |=3D DESC_LAST;
> +
> +	desc->t_src =3D cpu_to_le32(ctx->src_addr);
> +	desc->t_dst =3D cpu_to_le32(ctx->state_addr);
> +	desc->t_status =3D cpu_to_le32(v);
> +
> +	return v & DESC_LAST;
> +}

[ ... ]

> +static void meson_setup_state_descs(struct hasher_ctx *ctx)
> +{
> +	struct ahash_request *req =3D ahash_request_cast(ctx->areq);
> +	struct crypto_ahash *tfm =3D crypto_ahash_reqtfm(req);
> +	struct meson_hasher_req_ctx *rctx =3D ahash_request_ctx(req);
> +	struct meson_hasher_tfm_ctx *tctx =3D crypto_ahash_ctx_dma(tfm);
> +	struct meson_dev *mc =3D tctx->mc;
> +	struct meson_desc *desc;
> +	int i;
> +
> +	if (ctx->tloffset || rctx->begin_req)
> +		return;
> +
> +	for (i =3D 0; i < mc->pdata->setup_desc_cnt; i++) {
> +		int offset =3D i * 16;
> +
> +		desc =3D &mc->chanlist[rctx->flow].tl[ctx->tloffset];
> +		desc->t_src =3D cpu_to_le32(ctx->state_addr + offset);
> +		desc->t_dst =3D cpu_to_le32(offset);
> +		desc->t_status =3D cpu_to_le32(MESON_SHA_BUFFER_SIZE |
> +					     DESC_MODE_KEY | DESC_OWN);
> +
> +		ctx->tloffset++;
> +	}
> +}
> +
> +static int meson_hasher_do_one_request(struct crypto_engine *engine, voi=
d *areq)
> +{
> +	struct ahash_request *req =3D ahash_request_cast(areq);
> +	struct crypto_ahash *tfm =3D crypto_ahash_reqtfm(req);
> +	struct meson_hasher_tfm_ctx *tctx =3D crypto_ahash_ctx_dma(tfm);
> +	struct meson_hasher_req_ctx *rctx =3D ahash_request_ctx(req);
> +	struct meson_dev *mc =3D tctx->mc;
> +	struct hasher_ctx ctx =3D {
> +		.tloffset =3D 0,
> +		.src_offset =3D 0,
> +		.nbytes =3D rctx->final_req ? 0 : req->nbytes,
> +		.src_sg =3D req->src,
> +		.areq =3D areq,
> +	};
> +	unsigned int blocksize =3D crypto_ahash_blocksize(tfm);
> +	unsigned int digest_size =3D crypto_ahash_digestsize(tfm);
> +	bool final_req =3D rctx->final_req;
> +	int ret;
> +
> +	ctx.state_addr =3D dma_map_single(mc->dev, rctx->state,
> +					sizeof(rctx->state), DMA_BIDIRECTIONAL);
> +	ret =3D dma_mapping_error(mc->dev, ctx.state_addr);
> +	if (ret) {
> +		dev_err(mc->dev, "Cannot DMA MAP SHA state buffer");
> +		goto fail_map_single;
> +	}
> +
> +	ret =3D meson_hasher_req_map(req);
> +	if (ret)
> +		goto fail_map_req;
> +
> +	for (;;) {
> +		unsigned int len =3D ctx.src_sg ?
> +			min(sg_dma_len(ctx.src_sg) - ctx.src_offset, ctx.nbytes) : 0;

[Severity: High]
Can meson_hasher_do_one_request() dereference and DMA-map a stale req->src
during final()?

When rctx->final_req is true, ctx.nbytes is 0, yet ctx.src_sg is still
initialized to req->src and dereferenced via sg_dma_len(ctx.src_sg) before
the loop checks ctx.nbytes.  If a caller frees its scatterlist after
crypto_ahash_update() and then calls crypto_ahash_final() (which sets
req->nbytes =3D 0 without clearing req->src), this causes a use-after-free
read on ctx.src_sg.

In addition, meson_hasher_req_map() and meson_hasher_req_unmap() check
req->nbytes instead of ctx.nbytes, so the final() step of
crypto_ahash_finup() (via ahash_def_finup_finish1(), which leaves
req->nbytes non-zero) still walks and DMA-maps req->src even though
final() consumes no input bytes.  Even with later commits in this series
("crypto: amlogic: fix hasher request completion and DMA context" and
"crypto: amlogic: hasher: add one-shot digest path"), req->src is still
accessed and mapped whenever ctx.nbytes is 0.

> +
> +		ctx.src_addr =3D 0;
> +		ctx.todo =3D 0;
> +
> +		if (!rctx->final_req && !ctx.nbytes)
> +			break;
> +
> +		meson_setup_state_descs(&ctx);
> +
> +		if (rctx->partial_size && rctx->partial_size < blocksize) {
> +			ret =3D meson_fill_partial_buffer(&ctx, len);
> +			if (ret)
> +				goto fail;
> +		} else if (len && len < blocksize) {
> +			memcpy(rctx->partial, sg_virt(ctx.src_sg) + ctx.src_offset, len);
> +
> +			rctx->partial_size =3D len;
> +			ctx.nbytes -=3D len;
> +			ctx.src_offset +=3D len;
> +		} else if (len) {
> +			ctx.src_addr =3D sg_dma_address(ctx.src_sg) + ctx.src_offset;
> +			ctx.todo =3D min(rounddown(DESC_MAXLEN, blocksize),
> +				       rounddown(len, blocksize));
> +			ctx.nbytes -=3D ctx.todo;
> +			ctx.src_offset +=3D ctx.todo;
> +		}
> +
> +		if (ctx.src_sg && ctx.src_offset =3D=3D sg_dma_len(ctx.src_sg)) {
> +			ctx.src_offset =3D 0;
> +			ctx.src_sg =3D sg_next(ctx.src_sg);
> +		}
> +
> +		if (!ctx.todo && ctx.nbytes)
> +			continue;
> +
> +		if (!ctx.todo && !rctx->final_req && !ctx.tloffset)
> +			continue;
> +
> +		if (meson_setup_data_descs(&ctx)) {
> +			ret =3D meson_kick_hardware(&ctx);
> +			if (ret)
> +				goto fail;
> +		}
> +	}

[Severity: High]
Does a non-final update() that leaves trailing sub-block bytes in
rctx->partial emit and kick a bogus 0-byte SHA DMA descriptor with
t_src =3D 0?

This happens in two ways when a non-final update() buffers < blocksize
bytes into rctx->partial, reducing ctx.nbytes to 0 with ctx.todo =3D=3D 0:

1. If an earlier block was already processed by the hardware (so
   rctx->begin_req is false), meson_setup_state_descs() runs before the
   sub-block check and advances ctx.tloffset to setup_desc_cnt.
2. If the same update() queued one or more full blocks before the trailing
   sub-block tail (for example, a 74-byte update), meson_setup_data_descs()
   did not set DESC_LAST on the full block because ctx->nbytes was still
   non-zero, leaving ctx.tloffset > 0.

In both cases, when the trailing bytes are copied into rctx->partial,
ctx.todo is 0, ctx.nbytes becomes 0, rctx->final_req is false, and
ctx.tloffset is non-zero.  Neither continue guard matches (even after
commit "crypto: amlogic: hasher: add one-shot digest path"), so execution
falls through to meson_setup_data_descs() and meson_kick_hardware() with
ctx.src_addr =3D 0 and ctx.todo =3D 0, programming a 0-length non-final SHA
descriptor at physical address 0 and corrupting the hash state or timing
out DMA.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202100714.1154=
60-1-jnieto.alaber@gmail.com?part=3D13
