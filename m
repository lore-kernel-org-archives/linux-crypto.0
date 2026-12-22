Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921807;
	b=PPVKRQJTF5Ex2oWfuCiOZMzbcKVwB6cNuJxmOiR1nNpBmbQbDucTL/Y607mVwlhvELnG
	 pDXLYmT37r7NTe/e60mJYTZ/fE6gwPLpNeRq6WKLxA05u5AOSMZZTdOZOqp58wqYWK+1A
	 lkGfPJPcB2mmpVb2pLelKPq1RCbXhVGcWd+i34Y+KhWH3LYHMUt98Nkw/KXcpdxETapKw
	 E37UmsY6AZvxcpe4gKJ31Xln4txMlvqvRmECTvpWgXzcZTUxiqU3O8CqhUcZXTCGOOlLy
	 EiSiiKPjKCEbKPIlczUpvVGvDoKv8IU0jzHJik4VUZ3lP4dq856PVRfRBaUKhBH5VXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921807;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XFqvR0tllRLiSzedASYT69HUWj1oCYsZBIJtw51Iv0M=;
	b=Q8hHlNkh7+Sw2GLQvVZEEEvsFIPQLHN/dnAi52EZ9fxihU97O8t8kydY2Vh42v/kx6b4
	 054lcWl2y9mTPm7cHxTckY+p7tw3YXH/xMZH6eOGHn1+7f0a/n0rB3myHXI/NB1x7+6f/
	 e4VEb8aSO/PblbrP7ZmmFwDe11VqFu9Q1DgAKDQgHJRMlwIvpQQyeoucCgx8wSRuYIDA5
	 l9AfcCwbWNW8/C/2XxHev2kqGZNej+eamC0rEWLpP4wV3g11pRbVagJW0M+LssYlAz8ir
	 PO0DpDehv+O3lyKHJ/FcVevKQR9rGRZEbV79pC7g8bHEWkigte2GJ3qqWpWWuiBix5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLrfsQ26;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77CAD606A31A
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 06:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLrfsQ26
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C18B01F000D9;
	Tue, 22 Dec 2026 06:43:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797921807;
	bh=XFqvR0tllRLiSzedASYT69HUWj1oCYsZBIJtw51Iv0M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SLrfsQ26HlftSBsmG2BgRbjJcMqBFNeiaDYAMFgFQB8MZ9pxEyYPr6V1iPQSUbhWt
	 wfmm7oRwamRcMM1ZFKc1o1vZMgu1ktFpdJNez2s4Fy8t5ENKzyoynF0VzQ8KUlHDbp
	 0U/7x3YOkwKGyMokEExE943plm6RZzegJtHZi0U+NRLAHmWfqF85Tek+wyYV1NLi+3
	 jCHGVdJeA/ajS5TCHGtXXT8DsiA079IzGDtxQkduu+QT1N514GlR1xIcHLblDdHpZc
	 1zdlfnHr9H/grQQTY5O+gYmOTvyZqTOBJJSObxPStThkPGn+8dkx5KwMowxE54JxH8
	 55UW/x3QOwsGg==
Message-ID: <sashiko-outbox-283882@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 10/10] mm: zswap: Batched zswap_compress() for
 storing large folios in batches
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, baohua@kernel.org
In-Reply-To: <20261221064238.7333-11-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <20261221064238.7333-11-kanchanapsridhar2026@gmail.com>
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
Date: Tue, 22 Dec 2026 06:43:26 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] mm: zswap: missing SG_END and stale sg->length on partial
  compress batches
- [Medium] mm: zswap: zswap_acomp_req_init() sets unit_size on async
  decompress req
- [Medium] mm: zswap: holding comp_ctx mutex across 4-page batch in
  zswap_store_pages()
- [Medium] mm: zswap: unconditional 4x buffer alloc and deferred
  zs_store() for batch 1
- [Medium] mm: zswap: unresolved maintainer Nacked-by on batched
  zswap_compress()
--

commit b6e414165320a6731088dc0d923d0100c67adb10
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Batched zswap_compress() for storing large folios in batches

This commit replaces per-page compression in zswap_store_pages() with a
batched zswap_compress() that allocates ZSWAP_MAX_BATCH_SIZE per-CPU
destination buffers and scatterlists, compresses pages in chunks of the
compressor's batch size, and stores the compressed results in zsmalloc
via zswap_update_entries().

> diff --git a/mm/zswap.c b/mm/zswap.c
> index e84ef2739502a..f67a371c051e4 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c

[ ... ]

> @@ -149,10 +151,22 @@ struct zswap_acomp_req {
>  	struct mutex mutex;
>  };
> =20
> -/* The compression mutex also protects the output buffer. */
> +/*
> + * The compression mutex also protects the output buffer(s).
> + *
> + * @compr_batch_size: The max batch size of the compression algorithm,
> + *                    bounded by ZSWAP_MAX_BATCH_SIZE.
> + *
> + * @sgl: Array of ZSWAP_MAX_BATCH_SIZE scatterlists for batch compressio=
n.
> + *       As part of the zswap_pool's per-CPU "struct crypto_acomp_ctx", =
each
> + *       scatterlist in @sgl is statically mapped to the dst @buffers at=
 pool
> + *       creation time for fast per-CPU processing of batch compressed d=
ata.
> + */
>  struct zswap_comp_ctx {
>  	struct zswap_acomp_req areq;
> -	u8 *buffer;
> +	u8 compr_batch_size;
> +	struct scatterlist sgl[ZSWAP_MAX_BATCH_SIZE];
> +	u8 *buffers[ZSWAP_MAX_BATCH_SIZE];
>  };

[Severity: Medium]
As reported by Yosry Ahmed on v6 [1], is the Nacked-by from a zswap
maintainer on this batched zswap_compress() architecture still unresolved?

v8 keeps the same two-phase batched design, per-CPU scatterlists, and
unconditional ZSWAP_MAX_BATCH_SIZE buffer allocations even though no
in-tree compressor advertises batch_size > 1, while still acknowledging a
slight order-0 folio zswap_store() latency impact.

[ ... ]

> @@ -898,10 +921,47 @@ static int zswap_cpu_comp_prepare(unsigned int cpu,=
 struct hlist_node *node)
>  		goto fail;
>  	}
> =20
> +	/*
> +	 * Constrain the crypto algorithm's batch size by ZSWAP_MAX_BATCH_SIZE,
> +	 * store this in the per-CPU zswap_comp_ctx's @compr_batch_size.
> +	 */
> +	batch_size =3D min(ZSWAP_MAX_BATCH_SIZE,
> +			 crypto_acomp_batch_size(acomp_ctx->acomp));
> +
> +	/*
> +	 * Only support power-of-2 compression batch sizes. Fall back to the
> +	 * nearest smaller power-of-2 if the crypto algorithm's batch size does
> +	 * not meet this criterion.
> +	 */
> +	batch_size =3D batch_size ? rounddown_pow_of_two(batch_size) : 1;
> +	acomp_ctx->comp.compr_batch_size =3D batch_size;
> +
>  	ret =3D zswap_acomp_req_init(&acomp_ctx->comp.areq, acomp_ctx->acomp);
>  	if (ret)
>  		goto req_fail;
> =20
> +	/*
> +	 * Allocate ZSWAP_MAX_BATCH_SIZE dst buffers for all compressors.
> +	 */
> +	for (i =3D 0; i < ZSWAP_MAX_BATCH_SIZE; ++i) {
> +		acomp_ctx->comp.buffers[i] =3D kmalloc_node(PAGE_SIZE, GFP_KERNEL, nid=
);
> +		if (!acomp_ctx->comp.buffers[i]) {
> +			ret =3D -ENOMEM;
> +			goto fail;
> +		}
> +	}

[Severity: Medium]
Should zswap_cpu_comp_prepare() allocate compr_batch_size buffers instead
of ZSWAP_MAX_BATCH_SIZE?

For all current in-tree compressors, crypto_acomp_batch_size() returns 1,
so this quadruples permanent non-reclaimable per-CPU buffer memory per
pool (+12 KiB per online CPU with 4 KiB pages, +192 KiB with 64 KiB
pages) since CPUHP_MM_ZSWP_POOL_PREPARE registers no teardown callback.

Deferring zswap_update_entries() until all pages in the store batch are
compressed also wastes compression of later pages if zs_store() fails on
an earlier page under memory pressure, and evicts earlier buffers from
L1d before they are copied to zsmalloc.  Storing each compr_batch_size
chunk inside the compression loop would need only compr_batch_size
buffers per CPU while preserving batching when compr_batch_size > 1.

> +	/* Set up scatterlist END markers for batch compression. */
> +	for (i =3D 0; i < ZSWAP_MAX_BATCH_SIZE; i +=3D batch_size)
> +		sg_init_table(acomp_ctx->comp.sgl + i, batch_size);
> +
> +	/*
> +	 * Statically map the per-CPU destination buffers to the per-CPU
> +	 * SG lists; crucial for performance.
> +	 */
> +	for (i =3D 0; i < ZSWAP_MAX_BATCH_SIZE; ++i)
> +		sg_set_buf(&acomp_ctx->comp.sgl[i], acomp_ctx->comp.buffers[i], PAGE_S=
IZE);
> +
>  	/* Skip the per-CPU request when decompression can use the stack. */
>  	if (acomp_is_async(acomp_ctx->acomp)) {
>  		ret =3D zswap_acomp_req_init(&acomp_ctx->decomp, acomp_ctx->acomp);

[Severity: Medium]
Should acomp_ctx->decomp leave req->unit_size at 0 instead of PAGE_SIZE?

zswap_acomp_req_init() unconditionally calls acomp_request_set_unit_size()
with PAGE_SIZE, whereas sync on-stack decompression leaves unit_size at
0.

__zswap_decompress() passes a 1-to-2-entry zsmalloc input scatterlist for
a single compressed page to crypto_acomp_decompress().  An async
CRYPTO_ALG_REQ_SEG driver that treats non-zero unit_size as independent
per-SG segments can fail decompression on two-segment objects.

Setting unit_size only on acomp_ctx->comp.areq.req avoids this until
batch decompression is implemented.

[ ... ]

> +		dst_sg =3D &zc->comp_ctx->sgl[batch_start];
> +
> +		/*
> +		 * The per-CPU @zc->comp_ctx->sgl scatterlists are statically
> +		 * mapped to the per-CPU dst @buffers at pool creation time.
> +		 * There are ZSWAP_MAX_BATCH_SIZE per-CPU SG lists and dst
> +		 * buffers allocated for all compressors.
> +		 */
> +		acomp_request_set_dst_sg(zc->comp_ctx->areq.req, dst_sg, slen);

[Severity: High]
Can a partial compress batch expose trailing scatterlist entries with
stale negative-errno lengths to a batching compressor?

zswap_cpu_comp_prepare() places SG_END markers only at compr_batch_size
boundaries.  When nr_batch_pages < compr_batch_size (such as any order-0
folio with compr_batch_size >=3D 2), dst_sg[nr_batch_pages - 1] is not
marked SG_END.

If an earlier batch on the same CPU fails via compress_error, negative
errnos such as (unsigned int)-ENOSPC (0xffffffe4) remain in
comp_ctx->sgl[].length.  On the next partial batch,
crypto_acomp_init_dst_lengths() only resets the entries covered by
req->slen:

crypto/acompress.c:crypto_acomp_init_dst_lengths() {
	struct scatterlist *sg =3D req->dst;
	unsigned int rem =3D req->slen;

	while (sg && rem) {
		sg->length =3D req->unit_size;
		rem -=3D min(rem, req->unit_size);
		sg =3D sg_next(sg);
	}
...
}

The trailing entries remain chained onto req->dst with ~4 GiB lengths
backed only by PAGE_SIZE kmalloc buffers.  A batching DMA driver that
walks sg_nents(req->dst) will attempt out-of-bounds DMA mappings, causing
IOMMU faults or memory corruption, and sg_last(req->dst, nr_batch_pages)
will hit BUG_ON(!sg_is_last(ret)).

Marking SG_END on dst_sg[nr_batch_pages - 1] for partial batches and
unmarking it after completion, or resetting stale lengths on error exit,
would keep req->dst terminated at nr_batch_pages.

[ ... ]

> @@ -1730,11 +1931,19 @@ static bool zswap_store_pages(struct zswap_store_=
context *zc,
> =20
>  	zswap_init_entries(zc, pool, objcg);
> =20
> -	for (i =3D 0; i < zc->nr_pages; ++i) {
> -		if (!zswap_compress(zc->folio, zc->folio_start + i,
> -				    zc->entries[i], pool))
> -			goto store_pages_failed;
> -	}
> +	/*
> +	 * Locking the comp_ctx mutex once per store batch results in better
> +	 * performance as compared to locking per compress batch.
> +	 */
> +	zc->comp_ctx =3D &raw_cpu_ptr(pool->acomp_ctx)->comp;
> +	mutex_lock(&zc->comp_ctx->areq.mutex);
> +
> +	ret =3D zswap_compress(zc);
> +
> +	mutex_unlock(&zc->comp_ctx->areq.mutex);

[Severity: Medium]
Does holding comp_ctx->areq.mutex across the entire 4-page batch hurt
reclaim tail latency under CPU oversubscription?

For all current in-tree compressors (compr_batch_size =3D=3D 1), this single
mutex hold now spans up to four sequential crypto_acomp_compress() calls
and four zs_store() calls in zswap_update_entries(), quadrupling the lock
hold time compared to locking per page.

Because zswap stores serialize on comp.areq.mutex, as noted in commit
eb2cb0491cb0 ("mm: zswap: use separate compression and decompression
requests"), higher-priority direct reclaim or MADV_PAGEOUT can wait up
to four times longer behind a running or preempted store.

If the task sleeps on mutex_lock() or crypto_wait_req() and migrates, it
also stays pinned to the remote CPU's comp_ctx for the rest of the batch.

[1] https://lore.kernel.org/r/CAO9r8zMbdO7_U_dBYCtYzP7W=3D+46cQEtT_31MKco5V=
qD=3DYSTDw@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221064238.7333=
-1-kanchanapsridhar2026@gmail.com?part=3D10
