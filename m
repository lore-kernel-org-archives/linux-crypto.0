Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410616;
	b=q8L4E6KI63hOPHHZxYhUlC1e4fBpsNi9etGpWhi3Bk64knV8ggqLyjcGrFp4/XdSaes6
	 B/5oSPRP4c1Epzy1mn4dUE5UVXYm5AWVeTARu9UievhRHzIi6WAgzCK3H0Mm4K+oPwCCk
	 2tULgWSAQP+R1riDstxNMhKSa2GQRrZHuUhVtjFLpz4iUvtj3KIlhgBHIrmT9BZv6zP7/
	 P0dfG2X95FkqeNOYBT4+yoobwSU4LVPduwHBXmRIVHot0jCKFAHu7XuMSdaRohLWgZ39x
	 maDgIZ1AITkd2GT1Noqkg85UXEizvX7GO4/pPeVYZL4MzYZHwNjRt5mY4rxkCEIGFhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410616;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=br86K9XoEFYL/Nn+1z94G7I401dE1pnvPoNu6qn/Ig4=;
	b=qKdlfYsQqMaxPhxFUOF11nvW90Hcw/ixwnlmPu4d3QlAtiJnT4cacr8uKkb4dbUUP0hK
	 M1rqTg9+xrjJJmYwInWhcPOFu/qdRoVOHTAJDr1kBpMjPckWsyfynHmA8kjg8rSzU6mvq
	 VlfOBGbrMGmoQbZzPKPCAJ5mo3WDNQ0eUxYYoDUTV7YVzUMzT1JhQn/dvWKHaioFnrHF5
	 3TT/EC7H1+teYkLteqs5kxV/IipKgvvChxwJabPCOyKSegE1lKR617Zr6vEejlDOxHoBP
	 rEQ3RkY/4JzkDueHm2cQ2B6MpKUIpaZT6ikUjXALhTetDLahAe2vPjZ5+740oqZsu1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amZwrvTP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E717A606A31F
	for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 08:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amZwrvTP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 438991F00936;
	Wed, 16 Dec 2026 08:43:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410615;
	bh=br86K9XoEFYL/Nn+1z94G7I401dE1pnvPoNu6qn/Ig4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=amZwrvTPpKkVTQ6MgvxokBUd2EVYQCROqFKxJepVI31VGVclv0iXOWQXdkHTqKHFt
	 K/TrDJR4q1HkCT6CnG8PyNNc9pXFQiM8YRYuejaBXAEdpU/fMyp5hpQoCrBkltJJOG
	 xIfVfcSLS1wykU387CMeX8USygCD3EfIfFrpfF06rWINT0Gg84iabMjFY0WPrlf0GN
	 ajAnSzwkcH1DVvg+cP/ttEE8TKi6Mi4zwFCmLL7SRX8MsjJ0y1vHCPPka2IzKxriv1
	 dqxRc9TrWip6YKHiSE7DJCDQgZExOMxBIhZUZGSLxPyJVMB1iRJuc/hCm6GwMPQvzW
	 /dUU6swiW5GDA==
Message-ID: <sashiko-outbox-272549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 04/10] mm: zswap: Batched objcg charging/referencing
 and pool referencing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261215084216.426-5-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
 <20261215084216.426-5-kanchanapsridhar2026@gmail.com>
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
Date: Wed, 16 Dec 2026 08:43:34 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mm: zswap: partial-batch xa_store() failure skips refcounting
  and accounting
- [Medium] mm: zswap: batched obj_cgroup_charge() defeats obj_stock on
  64KiB pages
- [Low] mm: zswap: split objcg and pool ref batching into separate
  patches
--

commit 98d5a2edab47c9a9c3aa9b95f5814a7284a24132
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Batched objcg charging/referencing and pool referencing

This commit adds obj_cgroup_charge_zswap_many() and moves zswap pool
referencing, objcg referencing/charging, and zswap page counter updates
in zswap_store_pages() out of the per-page loop to run once per batch.

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index f077e59a339fb..cfc888ba912fb 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -6348,14 +6348,18 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objc=
g)
>  }
> =20
>  /**
> - * obj_cgroup_charge_zswap - charge compression backend memory
> + * obj_cgroup_charge_zswap_many - bulk charge compression backend memory
> + *                                from compressing a batch of pages.
>   * @objcg: the object cgroup
> - * @size: size of compressed object
> + * @size: total compressed length of a batch of compressed objects
> + * @nr_pages: # of pages that were compressed to store in zswap
> + * @nr_incomp_pages: # of incompressible pages to store in zswap
>   *
>   * This forces the charge after obj_cgroup_may_zswap() allowed
>   * compression and storage in zswap for this cgroup to go ahead.
>   */
> -void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
> +void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t size,
> +				  u8 nr_pages, u8 nr_incomp_pages)
>  {
>  	struct mem_cgroup *memcg;

[Severity: Medium]
Does passing the full batched byte size to obj_cgroup_charge() defeat the
per-CPU obj_stock fast path on 64KiB base-page kernels?

When PAGE_SHIFT =3D=3D 16, struct obj_stock_pcp's nr_bytes[] is uint16_t (m=
ax
65535), so any 4-page batch averaging at least 16KiB per compressed page
has size >=3D 65536 and always misses in __consume_obj_stock().

Each miss then calls obj_cgroup_charge_pages() followed by
refill_obj_stock(), where stock_nr_bytes > U16_MAX overrides
allow_uncharge =3D=3D false and immediately triggers
obj_cgroup_uncharge_pages(objcg, 1), causing charge/uncharge thrashing on
consecutive batches.

Charging whole pages via obj_cgroup_charge_pages() and passing only
size & (PAGE_SIZE - 1) to obj_cgroup_charge() would preserve the obj_stock
fast path across all page sizes.

[ ... ]

> diff --git a/mm/zswap.c b/mm/zswap.c
> index 8343d0505b47c..66c6a1ae42bda 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c

[ ... ]

> @@ -1668,6 +1657,25 @@ static bool zswap_store_pages(struct zswap_store_c=
ontext *zc,
>  		zswap_lru_add(entry);
>  	}
> =20
> +	/*
> +	 * Each batch entry is successfully compressed and stored in the tree,
> +	 * and further failures will be cleaned up in zswap_store().
> +	 * Next, we do bulk accounting for the batch: grab refs to the pool and
> +	 * objcg, charge zswap memory, increment zswap_stored_pages and
> +	 * zswap_stored_incompressible_pages. The opposite actions will be
> +	 * performed by zswap_entry_free() when the entry is removed from the
> +	 * tree.
> +	 */
> +	zswap_pool_get_many(pool, zc->nr_pages);
> +	if (objcg) {
> +		obj_cgroup_get_many(objcg, zc->nr_pages);
> +		obj_cgroup_charge_zswap_many(objcg, total_batch_comp_length,
> +					     zc->nr_pages, nr_incomp);
> +	}
> +	atomic_long_add(zc->nr_pages, &zswap_stored_pages);
> +	if (unlikely(nr_incomp))
> +		atomic_long_add(nr_incomp, &zswap_stored_incompressible_pages);
> +
>  	return true;
> =20
>  store_pages_failed:

[Severity: High]
Can a mid-batch xa_store() failure underflow pool and objcg refcounts and
zswap accounting?

When xa_store() returns -ENOMEM at batch index i > 0, zswap_store_pages()
sets store_fail_idx =3D i and jumps to store_pages_failed, skipping this
post-loop block while leaving entries [0, i) published in the xarray and
LRU without pool refs, objcg refs, memcg charges, or counter increments.

zswap_store() then drops its own pool and objcg references and calls
zswap_invalidate() -> zswap_entry_free() on those i entries.  That can
drop pool->ref or objcg->refcnt to zero early (leading to premature
teardown and use-after-free) and permanently underflows the refcounts,
memcg zswap stats, and zswap_stored_pages counters.

Later commit "mm: zswap: Batched entry initialization and xarray stores" in
this series unwinds those entries locally, but this commit breaks
bisectability on its own.  Unwinding entries [0, store_fail_idx) in
store_pages_failed or accounting for them before returning false would keep
this patch self-contained.

[Severity: Low]
As reported by Yosry Ahmed on v5 [1], should objcg charging/referencing
(obj_cgroup_get_many() and obj_cgroup_charge_zswap_many()) and pool
reference batching (zswap_pool_get_many()) be split into separate patches
with separate incremental benchmark numbers?  Bundling them together with
the atomic counter batching prevents independent review and separate
performance attribution for each change.

[1] https://lore.kernel.org/r/axcHGVsHU-iawF6f@google.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084216.426-=
1-kanchanapsridhar2026@gmail.com?part=3D4
