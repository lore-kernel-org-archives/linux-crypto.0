Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410620;
	b=ZE/YP0wsyiwVo+4KgDm0jQFWRmYrPcx8dt2p2K0FyD1prmv5zkEldCtYZFHKJ5MtXi5l
	 OPxkL2ICiAQoFykZWhmfYmxZLYBNqCRtdyuQrrN1W6K8D7WQsGSyNY2+b4T8fBpdVyb5k
	 NgpMh5fMhd0zLWb83YGJteB7KO0nyU0E3g39rokpWEEQ90sZQBtdowSXbGN9ZRnHVXstI
	 prnk85p7259/bv7ZVEATT3G9wXjTXR4uged4DpdyVdUBWln56CqRE8JQCTDl/1Pah5pg4
	 B+6ug+3PeeyYrccKURAOCCV3WrwEtbebWaNuCexhzVmiJEwcWC7/clfla6rP2Miw/hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410620;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VcjksHXBU8LTOMNtxc8nedSHXrp7wey6SHJi3kEoFIE=;
	b=zBoWMW1KokvchYKnSKo8XOKuOMVT72CRaGQQ7DwWkONdM8DlsKe570CQOW9tW8KlkRXU
	 8KZpFQcvckFcXS1nF1yYZ5SGgNhzS0wUTBre3db8DOU8q1WN4xaW5AqnfHcx+I8PvTEC7
	 r5XiEIV7E9ynsu1/R2ZyqJrqOlgX3jrvE4GZPwmxcnHla8E6Wn4fIQ3psbSfjpRUx/RAE
	 vZFualFziErljObl6jjU6GquTezu0P3YZNCRzmSkQCMM9/YsqKmwhJDhyGFGSc2yAtZbL
	 wklVGiUbbcHI8ZuUuhMQXZsFYQEwAZ1RhJkx/0TJ2NykUDeHs5U46DJLYq8nL4ECWBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1IdtaZG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B4B606A321
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 08:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1IdtaZG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6710D1F00936;
	Wed, 16 Dec 2026 08:43:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410619;
	bh=VcjksHXBU8LTOMNtxc8nedSHXrp7wey6SHJi3kEoFIE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H1IdtaZG/B/Eh9dBbmWjsmjhWdjzpPj2dmaFU1tcZQ+h1tCR/0VJ2f0Qw32Avdku8
	 0Gli5SDdbsHksPqbHBxRyCWy9/R8nJ34lN7HwIzdPEECimgksTPNmc9XYfYEdEvlXB
	 M4hWOUVpv9jLJmy9+Aasnd7ytguUrr6lPqhlVy0xUXxqMJgIbVjqm0tPScOrVTvkf5
	 Zg5tqfWIPkve1E3fEFjHcf3o1KioaABSmXV/FBf7CAygDvkZd4sxxHCwbSBYyB9+WO
	 VwkGKGrCvBgMhRv78y7WcYciqnt+UUk1wWZ5F0/wzdxv+IYi+Gp9a8j0ZrpIhWut7d
	 Hjhvgmwz5cb7A==
Message-ID: <sashiko-outbox-272555@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 10/10] mm: zswap: Batched zswap_compress() for
 storing large folios in batches
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261215084216.426-11-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
 <20261215084216.426-11-kanchanapsridhar2026@gmail.com>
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
Date: Wed, 16 Dec 2026 08:43:39 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] mm: zswap: unconditional 4x per-CPU buffer alloc in
  zswap_cpu_comp_prepare()
- [Medium] mm: zswap: holding comp_ctx mutex across 4-page batch in
  zswap_store_pages()
- [Medium] mm: zswap: unresolved maintainer Nacked-by on batched
  zswap_compress()
- [Low] mm: zswap: commit message contradicts struct zswap_comp_ctx and
  prior commits
--

commit 00e8ad75811c7554f6a00feab8113f3824291c73
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Batched zswap_compress() for storing large folios in batches

This commit replaces per-page compression in zswap_store_pages() with a
two-phase batched zswap_compress() that compresses pages into per-CPU
scatterlists and destination buffers before storing them into zsmalloc via
zswap_update_entries().

> As noted in previous commits in this series, ZSWAP_MAX_BATCH_SIZE
> per-CPU compression buffers are available for sequential and batching
> compression algorithms.

[ ... ]

> When the first phase finishes, the compressed buffers and compressed
> lengths for the batch are available in the acomp_ctx->comp.sg_table->sgl
> scatterlists.
>
> In the second phase of zswap_compress(), a new zswap_update_entries()
> iterates through the (up to) ZSWAP_MAX_BATCH_SIZE SG lists in
> acomp_ctx->comp.sg_table->sgl, allocates zsmalloc memory and copies all
> compressed buffers to the compressed pool.

[Severity: Low]
Do these commit message descriptions match the code and earlier patches in
the series?

struct zswap_comp_ctx has no sg_table field; it embeds
sgl[ZSWAP_MAX_BATCH_SIZE] and buffers[ZSWAP_MAX_BATCH_SIZE] directly, and
zswap_update_entries() indexes comp_ctx->sgl and comp_ctx->buffers.

Also, no earlier patch in this series allocated multiple per-CPU buffers;
this commit replaces u8 *buffer with u8 *buffers[ZSWAP_MAX_BATCH_SIZE], and
commit "crypto: acomp - Add API to get a compression algorithm's batch-size"
states that zswap uses the minimum of zswap limits and the compressor's max
batch_size to allocate batching resources.

> diff --git a/mm/zswap.c b/mm/zswap.c
> index b456ff12cecf4..c0073a3569c0f 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c

[ ... ]

> @@ -898,10 +918,37 @@ static int zswap_cpu_comp_prepare(unsigned int cpu,=
 struct hlist_node *node)
>  		goto fail;
>  	}
> =20
> +	/*
> +	 * Constrain the crypto algorithm's batch size by ZSWAP_MAX_BATCH_SIZE,
> +	 * store this in the per-CPU zswap_comp_ctx's @compr_batch_size.
> +	 */
> +	acomp_ctx->comp.compr_batch_size =3D min(ZSWAP_MAX_BATCH_SIZE,
> +					       crypto_acomp_batch_size(acomp_ctx->acomp));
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
Should zswap_cpu_comp_prepare() allocate destination buffers according to
compr_batch_size rather than unconditionally allocating ZSWAP_MAX_BATCH_SIZE
buffers for every compressor?

No in-tree crypto compressor currently sets alg->batch_size > 1, so
crypto_acomp_batch_size() returns 1 for all in-tree configurations.
Allocating four PAGE_SIZE buffers per online CPU per pool quadruples
permanent per-CPU buffer memory (+12 KiB/CPU on 4K pages, +192 KiB/CPU on
64K pages, kept for the lifetime of the pool) and expands
struct crypto_acomp_ctx per possible CPU.

For order-0 folios, the two-phase loop and per-call
sg_mark_end()/sg_unmark_end() also add overhead without batching benefit,
regressing 4K zswap_store() latency across all percentiles in the benchmark
above (29.203 to 29.345 us average).

[ ... ]

> @@ -918,88 +965,228 @@ static int zswap_cpu_comp_prepare(unsigned int cpu=
, struct hlist_node *node)

[ ... ]

> +static bool zswap_compress(struct zswap_store_context *zc)
> +{
> +	u8 nr_batch_pages, batch_start, comp_batch_iter;
> +	struct scatterlist *sg, *dst_sg;
> +	bool dlen_err, last_sg;
> +	unsigned int slen;
> +	int err, dlen;

[Severity: Medium]
As reported by Yosry Ahmed on v6 [1], there is an unresolved Nacked-by from
a zswap maintainer on this batched zswap_compress() architecture.

This version keeps the same two-phase batched compression path and
unconditional per-CPU buffer allocation even though no in-tree compressor
sets alg->batch_size > 1, while the ZSTD sys time and throughput deltas
remain within the reported CoV alongside a 4K folio latency regression.  Has
this objection been resolved before proceeding?

[ ... ]

> @@ -1728,11 +1915,19 @@ static bool zswap_store_pages(struct zswap_store_=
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
Does holding comp_ctx->areq.mutex across the entire store batch regress
contention and reclaim tail latency for large folios?

Previously, each page re-sampled raw_cpu_ptr(pool->acomp_ctx) and held the
mutex for a single compression and zs_store().  Now, for sequential
compressors (compr_batch_size =3D=3D 1), one mutex hold spans up to four
crypto_acomp_compress() calls plus four zs_store() calls in
zswap_update_entries().

As noted in commit eb2cb0491cb0 ("mm: zswap: use separate compression and
decompression requests"), stores serialize on this mutex, so high-priority
reclaiming tasks (direct reclaim or MADV_PAGEOUT) can stall up to 4x longer
behind a running or preempted store, and a task that sleeps and migrates
stays pinned to the remote CPU's comp_ctx for the rest of the batch.

[1] https://lore.kernel.org/r/CAO9r8zMbdO7_U_dBYCtYzP7W=3D+46cQEtT_31MKco5V=
qD=3DYSTDw@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084216.426-=
1-kanchanapsridhar2026@gmail.com?part=3D10
