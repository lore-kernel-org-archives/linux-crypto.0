Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848240;
	b=vFpUftsaLpp1/WDmmWzjvJl1aFz5gIk72KeTeAzqPY9Y+T7hUek3xdLelRAxnthrS8uf
	 Hzq2esIBrAwLoAFfje4fQFj58H9wf5BqAWpn9ge+OZtmk+yFP2IBypPLtIJMJ/Rvr/4d1
	 udskG0Df2L6xQ2KLtXnSBbBY8mo41p3vLqJ1aben4pkAlxjvP2FvQ8exZNKWpHhIRsSX/
	 9Hd0xgzXtjGoJsMvJsxFjDJdlvy5FnoftBJDVunHQ9qVMNhhJV9ZAwhSb8mS83QV4gndc
	 APTfZB97w02aOq1j+aE+5wNPTzIPHo4h4CIJnB3A7dg9ZnwFK9Fuy/H1ltxrhOE3f3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848240;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K/TS11SbN0Jm8rAFrJo6Ft49nps9WqI8mL8WY1QXO3Y=;
	b=pQmBqsfM1Zy1JotJjsBCWcQIGrHKiCbeycAKPmk3KRzChYXLLJ6tfIiZEFnaz24N34CE
	 8kwHrDGnNt9J5VYR18Ao4TwtiMIKLpNjDXmUi4g9MyFE1wKOP9FiixbM9mDPtx/6dzlpc
	 DRw+nbkaweHuQu0k6OK/+Zqrc/g6ehtAqSU5JDmUw6eZ6p6k5PXI4ojzzevo4VTG7FCOr
	 U/YWtrpv2sf+OnhOBlycs6axXPKELWDkovkets/k93gEAFlgSdhYACB0vq2YUCm6bJR56
	 yxyqDQzNCC6KPCnvdej6o4iTfvYyvFJ6yT6UJF5Qu9WDuBZCx0UkAmRGR9KQF6Zn1YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiheypXp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B387606A33A;
	Wed,  9 Dec 2026 20:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KiheypXp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81B5A1F00936;
	Wed,  9 Dec 2026 20:30:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796848240;
	bh=K/TS11SbN0Jm8rAFrJo6Ft49nps9WqI8mL8WY1QXO3Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KiheypXpii5r48HvpdJMls13TZNG5y8+FQ46KQqd3ZDFHaIcTEsQC/qAA7rXaO/Ah
	 tD65e+gTl6sQuodNBtIPsOP6zsIsw0cGYapfuVhTdfhXAgB4qMqyi4+XV40qlo0/0X
	 trlK4PZWTPe6IrweU/ykxcSepv9trmfCiwEaftXgrPuoQqZy1eDLsElcMDGgaTOcLi
	 bS3Ypc1PguiaGPl8gNIxYWTApAiTnZf6Vd8hRXWuuGCpLrwpyPptJ9Ih2lbktOIjuE
	 +e0wLCstHt+yP0KDMg4NW/ctW7lCSl6x4pznzpwTt5AnIk023GQgyEMhkWwgxDCoL2
	 wxsbzojxbclVQ==
Message-ID: <sashiko-outbox-259611@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/8] crypto: qce: Bound AEAD input DMA to the
 programmed segment
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenjia Zhang" <wenjia.zhang@oss.qualcomm.com>, "Bartosz Golaszewski" <brgl@kernel.org>, "Herbert
 Xu" <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, "Vinod Koul" <vkoul@kernel.org>, "Frank
 Li" <Frank.Li@kernel.org>, "Stanimir Varbanov" <svarbanov@mm-sol.com>, "Thara
 Gopinath" <thara.gopinath@linaro.org>, "Kuldeep Singh" <kuldeep.singh@oss.qualcomm.com>, linux-crypto@vger.kernel.org, dmaengine@vger.kernel.org
In-Reply-To: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-6-0031e63a95bc@oss.qualcomm.com>
References: <20261210-codex-qce-dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com>
 <20261210-codex-qce-dma-bounds-upstream-20261201-v2-6-0031e63a95bc@oss.qualcomm.com>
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
Date: Wed, 09 Dec 2026 20:30:39 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] crypto: qce: CPU writes after dma_map_sg() corrupt CCM tag in
  ccmresult_buf
- [Medium] crypto: qce: unconditional sg_split() on every in-place AEAD
  request
- [Low] crypto: qce: uninitialized sg_table.orig_nents read in
  sg_free_table()
--

commit 0df043655109eda5b19a10dcf4046f1fb9563fcd
Author: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

crypto: qce: Bound AEAD input DMA to the programmed segment

This commit builds byte-bounded source scatterlist tables for separate
AEAD mappings and derives a bounded input view with qce_dma_sg_prefix()
when sharing the destination mapping.  It also validates the mapped input
length, treats zero from dma_map_sg() as an error, and frees all owned
tables and views on completion and error paths.

Link: https://lore.kernel.org/all/sashiko-outbox-242400@kernel.org/

> diff --git a/drivers/crypto/qce/aead.c b/drivers/crypto/qce/aead.c
> index 101d39f26e1fc..a42e29750182a 100644
> --- a/drivers/crypto/qce/aead.c
> +++ b/drivers/crypto/qce/aead.c

[ ... ]

> @@ -408,8 +443,14 @@ qce_aead_async_req_handle(struct crypto_async_reques=
t *async_req)
>  	struct qce_device *qce =3D tmpl->qce;
>  	enum dma_data_direction dir_src, dir_dst;
>  	bool diff_dst;
> +	unsigned int input_len;
> +	gfp_t gfp;
>  	int dst_nents, src_nents, ret;
> =20
> +	rctx->src_tbl.sgl =3D NULL;
> +	rctx->dst_tbl.sgl =3D NULL;
> +	rctx->src_view =3D NULL;

[Severity: Low]
Can this leave src_tbl.orig_nents and dst_tbl.orig_nents uninitialized
when sg_free_table() runs?

aead_request_alloc() allocates the request context with kmalloc() without
zeroing it, and on in-place requests or early preparation failures one or
both tables are never passed to sg_alloc_table().  Both qce_aead_done()
and error_free now call sg_free_table() unconditionally, which reads
table->orig_nents and passes it to __sg_free_table() before table->sgl is
checked, triggering KMSAN uninit-value reports.

Zeroing both sg_table structs (or guarding sg_free_table() on table.sgl)
avoids the uninitialized read.

[ ... ]

> @@ -450,21 +491,34 @@ qce_aead_async_req_handle(struct crypto_async_reque=
st *async_req)
> =20
>  	if (diff_dst) {
>  		src_nents =3D dma_map_sg(qce->dma_dev, rctx->src_sg, rctx->src_nents, =
dir_src);
> -		if (src_nents < 0) {
> -			ret =3D src_nents;
> +		if (!src_nents) {
> +			ret =3D -EIO;
>  			goto error_unmap_dst;
>  		}
>  	} else {
> +		input_len =3D rctx->cryptlen + rctx->assoclen;
> +
>  		if (IS_CCM(rctx->flags) && IS_DECRYPT(rctx->flags))
> -			src_nents =3D dst_nents;
> -		else
> -			src_nents =3D dst_nents - 1;
> +			input_len +=3D ctx->authsize;
> +		gfp =3D (req->base.flags & CRYPTO_TFM_REQ_MAY_SLEEP) ?
> +			GFP_KERNEL : GFP_ATOMIC;
> +		src_nents =3D qce_dma_sg_prefix(rctx->dst_sg, dst_nents,
> +					      input_len, &rctx->src_view, gfp);
> +		if (src_nents < 0) {
> +			ret =3D src_nents;
> +			goto error_unmap_dst;
> +		}
> +		rctx->src_sg =3D rctx->src_view;
>  	}

[Severity: Medium]
Does calling qce_dma_sg_prefix() unconditionally on every in-place AEAD
request add unnecessary allocations and risk high-order kmalloc failures?

qce_dma_sg_prefix() delegates to sg_split(), which performs two heap
allocations and five scatterlist traversals on every in-place request,
even for in-place CCM decrypt where no trailing result_sg is appended so
rctx->dst_sg already matches input_len, or when a mapped prefix of
rctx->dst_sg already sums to input_len.

sg_split() also allocates a flat contiguous struct scatterlist array
sized from the unmerged physical entry count.  For a fragmented in-place
authenc request with more than 1024 entries (for example via
echainiv_encrypt() on an AF_ALG buffer), this exceeds
PAGE_ALLOC_COSTLY_ORDER on 64-bit arm64 even if an IOMMU merged the
segments, risking stalls or -ENOMEM under GFP_ATOMIC.

Checking whether a mapped prefix of rctx->dst_sg already sums to
input_len before splitting, and building a DMA-only view from dst_nents
when splitting is needed, avoids both issues.

[ ... ]

> diff --git a/drivers/crypto/qce/aead.h b/drivers/crypto/qce/aead.h
> index efb8477cc0887..2f7fc6b5cdd91 100644
> --- a/drivers/crypto/qce/aead.h
> +++ b/drivers/crypto/qce/aead.h
> @@ -35,6 +35,7 @@ struct qce_aead_reqctx {
>  	struct sg_table src_tbl;
>  	struct scatterlist *dst_sg;
>  	struct scatterlist *src_sg;
> +	struct scatterlist *src_view;
>  	unsigned int cryptlen;
>  	unsigned int assoclen;
>  	unsigned char *adata;

[Severity: High]
Can writing rctx->src_view and rctx->src_sg after dma_map_sg() corrupt
the CCM authentication tag in rctx->ccmresult_buf on non-coherent
platforms?

struct qce_aead_reqctx embeds ccmresult_buf[] right after ccm_nonce[]
without CRYPTO_DMA_ALIGN isolation, so src_sg, src_view, and the start of
ccmresult_buf[] share the same 64-byte and 128-byte cache line on arm64
and ARM:

drivers/crypto/qce/aead.h:struct qce_aead_reqctx {
	...
	struct scatterlist *src_sg;
	struct scatterlist *src_view;
	unsigned int cryptlen;
	unsigned int assoclen;
	unsigned char *adata;
	u8 ccm_nonce[QCE_MAX_NONCE];
	u8 ccmresult_buf[QCE_BAM_BURST_SIZE];
	...
}

On an in-place CCM encrypt request, qce_aead_async_req_handle() maps
rctx->dst_sg (which includes rctx->ccmresult_buf) with dma_map_sg(), and
then writes rctx->src_view and rctx->src_sg while DMA owns the buffer.
When qce_aead_done() later calls dma_unmap_sg(), cache invalidation of
the unaligned start of ccmresult_buf[] cleans and invalidates the shared
cache line, writing the dirty CPU line back over the DMA-written tag
before it is copied to req->dst.

Isolating ccmresult_buf[] on its own CRYPTO_DMA_ALIGN-aligned cache
line(s) prevents the tag corruption.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-codex-qce-=
dma-bounds-upstream-20261201-v2-0-0031e63a95bc@oss.qualcomm.com?part=3D6
