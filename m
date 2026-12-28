Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457021;
	b=SaQFAhB65HV+blM8qg5yzwDFq7G7bBMdsFsJwmBmZUDc4bXNSVOUWpwMuKTIw+otnidQ
	 +oBY28CP0j5Kril/zMGXvuqIaaZPDNk7zAR9XBDVKAvEvC5Aq3dHKLVQwHpm/SHy469nf
	 pyJHWerfbRzkfUn/ERSdnkSG3g14W462VyDaUeUSVu9e6N1tkXZ8cywUQoqYZOysHn7Ar
	 JmmdNfyomqoI5bvy2cWZOSn4TmVe/CcNi0rDx7IS2yadsFbf2U0kBimByaeuOZX84zdyN
	 pkYeMm42k2QpwJzqsgMvcmtsyGphrzRUFAsSOLEfOwJnV+lRm3Azq8Fa7XsIvszHKug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457021;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3UI7zSPbA2vGBSvIzv31Ah2n1iToQvjVoK2CTrsJyN0=;
	b=RTkQ+mb6rx9xRQ1nSZK7hDyj/E4SEFTTWkzaG3Yv3B67/BTkVeA16am9UHrzaGVV9yUC
	 vtdxB3thLnt8NIQGja1wll0m3eHwRETZbIB1JfGDZndIFf7bKmlXPd926ntvt2Kt7W0Fg
	 unQiDCHRt2ROiMphtuygtHfxSiW9CpliuPN2zePwobD6i3CkU3lgq9sFsP/bkHbCa+eGO
	 2MU+mlcqoDPUiNN4aQAyEcsXisrGBVI4lBPmMyvB7nl4DwiPc7qwTVFPFu44cxgEGXq4g
	 bNvI/gupXIZBpok9SEFMfLUHKeplQINsISMf1jj6P9ygiaDoEx6/qmZ9xD2gWWQzvGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lptJ/ipW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5BE606A31F
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 11:23:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lptJ/ipW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 576A51F000DA;
	Mon, 28 Dec 2026 11:23:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457021;
	bh=3UI7zSPbA2vGBSvIzv31Ah2n1iToQvjVoK2CTrsJyN0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lptJ/ipWMDtX5KXaOpU2jNNpXN9dCApItJat1dAp8yesl89ldYjhob7bKl6TkzxvG
	 IYJ3bClyB9rXFrKlM4fZWpf14Hsaf0mGisO8Ap0EjHCcE9ty+g0/Zf6IoDWo5CFCIJ
	 BbyO02U3CYkK72+comq672MUFsRUAq/kLZQ8XQF6CybGTiqUzRvHJWDVlKVZLQMh2L
	 r58xjQkQn8rkqJEbOpcr1N6ttj9lfPnatcOr5CeytnPPYbovskSkVqxSGzLObLl5Vn
	 WdtebjgIHWTSFEmaPA162I8Sr/FedfbYZJALD5lJBKsMCEEBBW3ar2OvbJUa2ikwVN
	 KvsrHhxA0XHtQ==
Message-ID: <sashiko-outbox-290304@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 10/10] mm: zswap: Batched zswap_compress() for
 storing large folios in batches
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, baohua@kernel.org
In-Reply-To: <20261227112225.32140-11-kanchanapsridhar2026@gmail.com>
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
 <20261227112225.32140-11-kanchanapsridhar2026@gmail.com>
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
Date: Mon, 28 Dec 2026 11:23:39 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm: zswap: zswap_store_pages() holds comp_ctx mutex across
  4-page batch
- [Medium] mm: zswap: unconditional 4x buffer alloc and deferred
  zs_store() for batch 1
- [Medium] mm: zswap: unresolved maintainer Nacked-by on batched
  zswap_compress()
--

commit 073cffb089d3206959fb814e2929e91bb6aa8466
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Batched zswap_compress() for storing large folios in batches

This commit replaces per-page zswap_compress() calls in zswap_store_pages()
with a two-phase batched compression path using statically mapped per-CPU
scatterlists and destination buffers, followed by zswap_update_entries() to
store the compressed pages in zsmalloc.

> diff --git a/mm/zswap.c b/mm/zswap.c
> index 430fb201c46bd..4afcab48bd280 100644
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

The patch still adds the same two-phase batched compression design with
ZSWAP_MAX_BATCH_SIZE per-CPU scatterlists and buffers for all compressors,
even though no in-tree crypto compressor sets CRYPTO_ALG_REQ_SEG or
batch_size > 1, and still acknowledges a slight latency regression on
order-0 folio stores.  Nothing in the commit trailers or discussion
indicates that the Nacked-by has been withdrawn.

[ ... ]

> @@ -894,10 +914,47 @@ static int zswap_cpu_comp_prepare(unsigned int cpu,=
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
>  	ret =3D zswap_acomp_req_init(&acomp_ctx->comp.areq, acomp_ctx->acomp, t=
rue);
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
Should zswap_cpu_comp_prepare() allocate compr_batch_size destination
buffers instead of unconditionally allocating ZSWAP_MAX_BATCH_SIZE?

No in-tree compressor supports batching, so compr_batch_size is always 1,
yet every online CPU per live pool now permanently holds 4 PAGE_SIZE
buffers (+12 KiB/CPU on 4 KiB pages, +192 KiB/CPU on 64 KiB pages) because
CPUHP_MM_ZSWP_POOL_PREPARE registers no offline teardown callback.

Deferring zswap_update_entries() until all nr_pages are compressed is the
only reason sequential compressors need 4 simultaneous buffers, and it also
wastes compression work on trailing pages when zs_store() fails with
GFP_NOWAIT | __GFP_NORETRY on an earlier page.  Storing each
compr_batch_size chunk inside the batch loop would keep per-CPU buffers at
1 page for sequential compressors while preserving batching when
compr_batch_size > 1.

[ ... ]

> @@ -1732,12 +1967,25 @@ static bool zswap_store_pages(struct folio *folio,
> =20
>  	zswap_init_entries(folio, start, entries, nr_pages, nid, pool, objcg);
> =20
> -	for (i =3D 0; i < nr_pages; ++i) {
> -		if (!zswap_compress(folio, start + i, entries[i], pool))
> -			goto store_pages_failed;
> -	}
> +	/*
> +	 * Locking the comp_ctx mutex once per store batch results in better
> +	 * performance as compared to locking per compress batch.
> +	 */
> +	comp_ctx =3D &raw_cpu_ptr(pool->acomp_ctx)->comp;
> +	mutex_lock(&comp_ctx->areq.mutex);
> +
> +	ret =3D zswap_compress(folio, start, nr_pages, wb_enabled, comp_ctx);
> +
> +	if (likely(ret))
> +		ret =3D zswap_update_entries(folio, start, entries, nr_pages,
> +					   comp_ctx, pool->zs_pool);
> +
> +	mutex_unlock(&comp_ctx->areq.mutex);

[Severity: Medium]
Can holding comp_ctx->areq.mutex across the full 4-page batch increase
reclaim tail latency under contention?

With compr_batch_size =3D=3D 1 for all in-tree compressors, one continuous
mutex hold now spans up to 4 sequential crypto_acomp_compress() calls
(each re-enabling preemption in crypto_acomp_unlock_stream_bh()) followed
by 4 zs_store() calls.

As noted in commit eb2cb0491cb0 ("mm: zswap: use separate compression and
decompression requests"), stores serialize on comp.areq.mutex, so a
high-priority task in direct reclaim or MADV_PAGEOUT can stall longer
behind a running or preempted store on that CPU.  Sampling raw_cpu_ptr()
once per batch also keeps a task that sleeps and migrates pinned to a
remote CPU and NUMA node's comp_ctx for the remaining pages in the batch.

[1] https://lore.kernel.org/r/CAO9r8zMbdO7_U_dBYCtYzP7W=3D+46cQEtT_31MKco5V=
qD=3DYSTDw@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227112225.3214=
0-1-kanchanapsridhar2026@gmail.com?part=3D10
