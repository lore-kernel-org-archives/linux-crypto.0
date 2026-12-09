Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798318;
	b=PZ3KLfHxUTbSf/SgGgNLRIM987BSAopDg7imnmBPAo4kw9jgxf9jY823IPfRc0RfEv83
	 RFzMKhN4HvtD0oSgJAXcB4HTuRhVd5AWdJlclbct0ZQmG2taAGeveQ/tdesxd9dlgWaGc
	 nqjL2+0a+if8eT6YfWHCuz5A4L/NFtrW6DjnftfG4GBeOQNQGqegl4zIfI30zukC5WT1I
	 KoCdAi3gnEZ3C7vp8i1WqXGLJDuBKzHeI8zZ4a/qJnLIl1NFsRjJc+x26jwBb9huBDBqL
	 KtNisMuu38pGfkcz40Ug+6YFIw+dJ2jAfjqlivZ8rt899rgD2VcBGnAfh+4Emux3vNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798318;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Fgx6/H83uJMES0Tt7FhnYcqvTfprP8DxSdzAeEArfMA=;
	b=2Di7iN3A4Qx+0yFG+O3tWGXEB/+UM7udtxyADpSwqF28aa7rUoWITRKGEcx+u9Hffr1g
	 0S1yB0pptp+xfYeHsIbp9GaRtrGKW0LnXytyveJtbTSeA2RRGW7B8E735WmaCdZWJuLAG
	 dFVLHUuUgcVlv29tEJbDO/q2dlZh6tuTRIR6XXOk390B1pDXUv1Y+IeC3Z5TZYo8Imb5B
	 inBpC3AzWvHDOC7SmX+wyZPt5AfqQcB0fk83SR0aQiwiVJ6jCtloK5Iwu31zAiYy9mNh6
	 YFd4qQ87X1mz5SXLPnl1hpjonYrWoNPIrJej+LHEGEEGMgTXGI764qIIFM8wCIDFr3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7smudx0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 426F2606A31D
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 06:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7smudx0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5554D1F0092B;
	Wed,  9 Dec 2026 06:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798317;
	bh=Fgx6/H83uJMES0Tt7FhnYcqvTfprP8DxSdzAeEArfMA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O7smudx07mGpAkXT1JIPNonlp+Vq60cLvdSpS9uwi1aiauwqZfV22pC5Svsz9dpkF
	 HzjjojdFHOJsN+DsyAMmzHJlUv4+8rwO+gRJ61j1C5QvHzzhF+qctBZRV/cTuBL2QI
	 kcO2P0HAAUL/lNZNHyAkr970i56ZWJGv0zoKSXq91iFG6bWBgKtwhUYWYZuNbMzYWq
	 FgLZ7HNoZ/CcorV0xGTsZA3BRCa658XdyWLabpDGOEmpUllSNqOYC7mTkbhyZSzJ3H
	 dS8K1V7yiH6gFjPKi9d1cPbmC83zq5BsAdEnYCHZdQHD482NyNA08cyDna5LYE9Iid
	 H/T93EsyrGrEA==
Message-ID: <sashiko-outbox-258145@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 8/8] mm: zswap: Batched zswap_compress() for storing
 large folios in batches
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261208063714.20814-9-kanchanapsridhar2026@gmail.com>
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
 <20261208063714.20814-9-kanchanapsridhar2026@gmail.com>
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
Date: Wed, 09 Dec 2026 06:38:37 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mm: zswap: missing linux/prefetch.h include for prefetchw()
- [Medium] mm: zswap: remote-NUMA sg_table allocation in
  zswap_cpu_comp_prepare()
- [Low] mm: zswap: zswap_compress() omits requested folio
  writeback-enabled helper
--

commit 8af78480129b53be4ef74bc60da1544e43166b94
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Batched zswap_compress() for storing large folios in batches

This commit converts zswap_compress() to compress pages in batches using
per-CPU scatterlists statically mapped to the destination buffers, and
adds zswap_update_entries() to store the compressed batch into zsmalloc.

> diff --git a/mm/zswap.c b/mm/zswap.c
> index e6af4c483f3ec..d5824e10b0b58 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c

[ ... ]

> @@ -946,6 +975,26 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, =
struct hlist_node *node)
>  		}
>  	}
> =20
> +	acomp_ctx->comp.sg_table =3D kmalloc(sizeof(*acomp_ctx->comp.sg_table),
> +					   GFP_KERNEL);
> +	if (!acomp_ctx->comp.sg_table) {
> +		ret =3D -ENOMEM;
> +		goto req_fail;
> +	}
> +
> +	if (sg_alloc_table(acomp_ctx->comp.sg_table, ZSWAP_MAX_BATCH_SIZE,
> +			   GFP_KERNEL)) {
> +		ret =3D -ENOMEM;
> +		goto req_fail;
> +	}

[Severity: Medium]
Should sg_table and its scatterlist array be allocated on nid rather than
on the pool-creator's NUMA node?

CPUHP_MM_ZSWP_POOL_PREPARE runs on the pool-creator CPU for every present
CPU, and unlike kmalloc_node() right above, kmalloc() and sg_alloc_table()
do not take nid.  CPUs on other NUMA nodes will therefore read and dirty
remote memory in zswap_compress() and zswap_update_entries() on each batch.

Back-to-back sg_alloc_table() calls can also place adjacent CPUs' 4-entry
sgl arrays in the same cacheline (in kmalloc-96 on 64-bit architectures
without CONFIG_NEED_SG_DMA_LENGTH, or kmalloc-128 on s390x), causing false
sharing under concurrent compression.

Embedding struct scatterlist sgl[ZSWAP_MAX_BATCH_SIZE] directly in per-CPU
struct zswap_comp_ctx and initializing it with sg_init_table() would avoid
the remote-NUMA allocations, false sharing, and extra pointer indirection.

[ ... ]

> +	/* Caller should ensure that each dst sg->length is > 0. */
> +	for_each_sg(zc->comp_ctx->sg_table->sgl, sg, zc->nr_pages, batch_iter) {
> +		entry =3D zc->entries[batch_iter];
> +		dlen =3D sg->length;
> +
> +		prefetchw(entry);

[Severity: High]
Does mm/zswap.c need to include linux/prefetch.h for prefetchw() in
zswap_update_entries()?

Architectures that do not define prefetchw() in asm/processor.h, such as
s390 (where defconfig enables CONFIG_ZSWAP=3Dy) and m68k, rely on the
fallback in linux/prefetch.h, which is not pulled in by mm/zswap.c.
Without it, the build fails with an implicit declaration of prefetchw().

[ ... ]

> +			if (dlen < 0) {
> +				if (!zc->wb_enabled) {
> +					rcu_read_lock();
> +					zc->wb_enabled =3D mem_cgroup_zswap_writeback_enabled(folio_memcg(z=
c->folio));
> +					rcu_read_unlock();

[Severity: Low]
As reported by Yosry Ahmed on v5 [1], should this open-coded RCU read lock
around mem_cgroup_zswap_writeback_enabled(folio_memcg(zc->folio)) use a
folio-taking helper covering both zswap_compress() and swap_writeout() in
mm/page_io.c?

[1] https://lore.kernel.org/r/axb9yK62wSqItol1@google.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208063714.2081=
4-1-kanchanapsridhar2026@gmail.com?part=3D8
