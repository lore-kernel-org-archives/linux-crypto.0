Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457018;
	b=azcJFpU/rCoo1GX24Fo6kwlBdtWnWKMCWQ2NqBLWZMGfzKr1rA4yPhA/VrNQ1mao03WT
	 dC9FrBNAMcyFDC/Cp7zoQdq8TdUwGJq/Mm/sQn/3L0P26l4G/vWRvVCWEN/eDH3h/RG8v
	 JrMtP/5ILWvHVwANCzgD2OwHnEiHiP/BhUMppNPKK/Ru2zAPJc8FodHsvCHpF+yc12Nmu
	 MukZAbr805R4SgRBbRn9zdvWUenJzJV7x7IL5H3rBWLhDG8iUcro9JOb9hJr8r/F9wCtE
	 O37Ynfpd25lcIHEox/C1Z2rhHi6BUG4+Bj1THGfhsnFd3i4HD0q2Ok7gVmRH+S4iitA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457018;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r351tfy28a9pLlilYTC/h81MrK683qXWRgi+tetVZ2o=;
	b=mNrT4L1HzzEXsulfoDc/+7SPzbVUGzJQvPKAQ2D8I/vU7utOXzAhbnftUZe5+uSUoYtG
	 HVgG4vU0ndfpV0QOmqoHk/jG73JgGceOiQWJA700ZTzlGUzooBvc8/6xnQKAgWe0AC2dJ
	 eemvWpevIil/V/IW7yajCJLgbxe0pKeRwd/uxPNgr11CW9290gBBfNxmag+f+VJ1g7r5K
	 U0eDYEcVS/raOY+rO2knL0BXTO2qaOSO5DN5WZJjt2OOUUGmON2Xsi1DF/ywccQhrPcr2
	 cssu4+9qLtRpqeherPs5KpguTiSFGCOEMxmSLJaNJ+2Z3R1Jw1uqon7SKFQ/zW/qMPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bpy2x5p/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61A1606A31F
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 11:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpy2x5p/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AF6C1F000D9;
	Mon, 28 Dec 2026 11:23:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457017;
	bh=r351tfy28a9pLlilYTC/h81MrK683qXWRgi+tetVZ2o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bpy2x5p/sMt2Dyy0qp9hAkVUQnG6+K2AT5TyZ6P9kHyynLotWKDxHYMa6giRvItQy
	 AAnWdgSnpngFDswJ03fN2KcA+Tffzd1he46f0wR1z4ydG6Tm/Su9gISYs0ahZn4621
	 3N8xi9WPTQRIYd9wrJAVpoYn2OayWJkDrP02WCha1tZGL6X5Bs7LMl8py0rdIOqn0G
	 o5ML5E43V768I/1skr8NHid249NLCXOirybrKaBlMsSt9qGn98/nv/v5IjaKh+37eZ
	 QX2IBVj0xKR4BCVOJnB75G7WGDZhJhQBuPaft9672MCypeQHrcEniOFoH/QiyZwYw6
	 VerHddbhriE1A==
Message-ID: <sashiko-outbox-290297@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 03/10] mm: zswap: Store large folios in batches
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, baohua@kernel.org
In-Reply-To: <20261227112225.32140-4-kanchanapsridhar2026@gmail.com>
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
 <20261227112225.32140-4-kanchanapsridhar2026@gmail.com>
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
Date: Mon, 28 Dec 2026 11:23:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mm: zswap: zswap_compress() still calls folio_nid() per page
- [Low] mm: zswap: batch slab helpers loop instead of using bulk APIs
--

commit cc3afb35728507494302f51c5c7ba515c276e978
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Store large folios in batches

This commit replaces zswap_store_page() with zswap_store_pages() to store
large folios in batches of up to 4 pages at a time, hoisting the folio nid
lookup into zswap_store().

> diff --git a/mm/zswap.c b/mm/zswap.c
> index 8b1ec698b894a..bea3775e2489e 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c

[ ... ]

> +static inline void zswap_entries_cache_free_batch(struct zswap_entry **e=
ntries, u8 nr_entries)
> +{
> +	u8 i;
> +
> +	for (i =3D 0; i < nr_entries; ++i)
> +		kmem_cache_free(zswap_entry_cache, entries[i]);
>  }
> =20
> -static void zswap_entry_cache_free(struct zswap_entry *entry)
> +static bool zswap_entries_cache_alloc_batch(struct zswap_entry *entries[=
], u8 nr_pages)
>  {
> -	kmem_cache_free(zswap_entry_cache, entry);
> +	u8 i;
> +
> +	for (i =3D 0; i < nr_pages; ++i) {
> +		entries[i] =3D kmem_cache_alloc(zswap_entry_cache, GFP_KERNEL);
> +
> +		if (unlikely(!entries[i])) {
> +			zswap_reject_kmemcache_fail++;
> +			zswap_entries_cache_free_batch(entries, i);
> +			return false;
> +		}
> +	}
> +
> +	for (i =3D 0; i < nr_pages; ++i)
> +		zs_handle_init(&entries[i]->handle);
> +
> +	return true;
>  }

[Severity: Low]
Can these batch helpers reuse kmem_cache_alloc_bulk() and
kmem_cache_free_bulk() instead of looping over single-object calls?

zswap_store() runs in sleepable context with interrupts enabled, which
satisfies the slab bulk API preconditions.  Using kmem_cache_alloc_bulk()
and kmem_cache_free_bulk() drops the manual rollback and amortizes slab
hooks and per-cpu sheaf locking across multi-page batches.

[ ... ]

> +		entries[i]->nid =3D nid;
> +		INIT_LIST_HEAD(&entries[i]->lru);
> +	}
> =20
> -		WARN_ONCE(err !=3D -ENOMEM, "unexpected xarray error: %d\n", err);
> -		zswap_reject_alloc_fail++;
> -		goto store_failed;
> +	for (i =3D 0; i < nr_pages; ++i) {
> +		if (!zswap_compress(folio, start + i, entries[i], pool))
> +			goto store_pages_failed;
>  	}

[Severity: Low]
Should zswap_compress() reuse entry->nid instead of calling
folio_nid(folio) on every page?

The commit message states that the folio nid is obtained once per batch
store, and zswap_store_pages() already sets entries[i]->nid from the
hoisted nid before calling zswap_compress().  However, zswap_compress()
still calls folio_nid(folio) per page:

mm/zswap.c:zswap_compress() {
    ...
	alloc_ret =3D zs_store(pool->zs_pool, &entry->handle, dst, dlen, gfp,
			     folio_nid(folio));
    ...
}

Passing entry->nid to zs_store() avoids redundant per-page folio_nid()
lookups (an out-of-line memdesc_nid() call when the node id is not in
page flags) and matches the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227112225.3214=
0-1-kanchanapsridhar2026@gmail.com?part=3D3
