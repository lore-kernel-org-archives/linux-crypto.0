Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796189919;
	b=hnUZOl9GehizOKgi3wm+tu7pC9HtFjIn7giVWNlhAYm0Gjb7yEJx4W2beqUSpFwDqlDG
	 WCmgPHDynAjuoYi5jIFMdjDTfhV4jrzt1lkK6dXVxR+cjUzH8bD7bvDcC21lDKAYtKo+2
	 C0sPXjbVtsGa9EJ5pHILkNjhQJCjBdXcvRpDYMgjpic9EEd43Fat6qm+5hyOsCYml3gEU
	 nOAB6oICRcGDUj+OXQdLgwgk7+gr+nXEPTOSc5kigWSqNw8n8D7Ni0DEBN3KXWMWCCI5B
	 2LZaKMfIiI/Lj5clo7DufAfBbDUWg1RZuWSxN/3rWTiCrP4+fHUzhKmKAc93P9cIocg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189919;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ltv2MM5VSk4N+VpnSMTpLDXUtsVMjsytdF0zs1K+I9E=;
	b=W9QRPifDBIMjQK4FbuMGR+I3UevIYTfVKF0AVt1H/BbqrviidrXbYSIIuKey7eUVWFnc
	 nU7SQib6VivPqnQJ5i/XnobFFv9dbbrZo+87DpiWs+lr5m4DN3SUdgQLFWWVjE1iKamo4
	 KSiK00waunQVsxqDRcqAG50Ons3h/USVgr/g1QaKnlOyHF0dfozggHDz5/xcuervsXLGL
	 aKksRQrfVMs9MOwjqOCKfS5Uizay3O7+3bRJcToRnd2+u1yLI9AH/E2ybu3FIBiJA+qtE
	 2iir0eMpbxeAPpXmijuU7XQzsV1G3l8OS4+6tI5cr8Gj9v39QxHjuviifCrbwMUr4Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m09srcey;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07893606A322
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 05:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m09srcey
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15C921F00893;
	Wed,  2 Dec 2026 05:38:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796189918;
	bh=ltv2MM5VSk4N+VpnSMTpLDXUtsVMjsytdF0zs1K+I9E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m09srceyyctqvSNg2V2ChMKM7GGxjlFvQXiCG5aBqDwykNKjVCGRzx5ZzLdV05yPq
	 CybDvkaQ98WQBYYhi0vstb+0av5qWnMLyQ2vpwHEv7Gq4zgyBwwEzs7ImWQtc1fTNW
	 vs2TCEjjAahRgpYqqXyLV7nI3KXghncVZPF29ra2zPVOirVvQotdiSdKOvI6nXch9/
	 ACyegdqeZBuDZdvrzLDXsCqqfwJLY8v1G7KE5IDXU48l/IW9gcTdH5RTVX1x/LfORr
	 QjNJLkvAzpJnU1lci7IDvU8tjZtrvVteZFSzMvJpU+2gOZ7oLzDRVNUSFUyrA2w4Jj
	 ZR7FGZerTRscg==
Message-ID: <sashiko-outbox-244915@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 7/9] mm: zswap: Store large folios in batches.
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261201053711.8090-8-kanchanapsridhar2026@gmail.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-8-kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 05:38:37 +0000
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: zswap: signedness mismatch in min() in zswap_store() on
  32-bit
--

commit 33d59deafe5bd8836dd31d0cfe74c0ce9f35c05c
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Store large folios in batches.

This commit replaces single-page stores in zswap with batched stores of up
to ZSWAP_MAX_BATCH_SIZE pages, allocating per-CPU destination buffers and
slab entries in batches.

> diff --git a/mm/zswap.c b/mm/zswap.c
> index c0c00696599b1..acfb29f3404b8 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -85,6 +85,9 @@ static bool zswap_pool_reached_full;
> =20
>  #define ZSWAP_PARAM_UNSET ""
> =20
> +/* Limit the batch size to limit per-CPU memory usage for dst buffers. */
> +#define ZSWAP_MAX_BATCH_SIZE 4U
> +
>  static int zswap_setup(void);

[ ... ]

> @@ -1620,10 +1728,14 @@ bool zswap_store(struct folio *folio)
>  	swp_entry_t swp =3D folio->swap;
>  	struct obj_cgroup *objcg =3D NULL;
>  	struct mem_cgroup *memcg =3D NULL;
> -	struct zswap_pool *pool;
> +	int nid =3D folio_nid(folio);
>  	bool ret =3D false;
> -	bool wb_enabled;
> -	long index;
> +	struct zswap_pool *pool;
> +	long start, end;
> +	struct zswap_store_context zc =3D {
> +		.folio =3D folio,
> +		.nid =3D nid,
> +	};

[ ... ]

> @@ -1658,11 +1770,22 @@ bool zswap_store(struct folio *folio)
>  	}
> =20
>  	rcu_read_lock();
> -	wb_enabled =3D mem_cgroup_zswap_writeback_enabled(folio_memcg(folio));
> +	zc.wb_enabled =3D mem_cgroup_zswap_writeback_enabled(folio_memcg(folio)=
);
>  	rcu_read_unlock();
> =20
> -	for (index =3D 0; index < nr_pages; ++index) {
> -		if (!zswap_store_page(folio, index, objcg, pool, wb_enabled))
> +	/*
> +	 * For batching and non-batching compressors, store the folio in
> +	 * batches of ZSWAP_MAX_BATCH_SIZE, where the pages in the batch
> +	 * are compressed in batches of the compressor's batch_size. This gives
> +	 * better performance than invoking zswap_store_pages() per-page,
> +	 * due to cache locality of working set structures.
> +	 */
> +	for (start =3D 0; start < nr_pages; start +=3D ZSWAP_MAX_BATCH_SIZE) {
> +		end =3D min(start + ZSWAP_MAX_BATCH_SIZE, nr_pages);

[Severity: Low]
Can min(start + ZSWAP_MAX_BATCH_SIZE, nr_pages) fail to build on 32-bit
architectures?

Because ZSWAP_MAX_BATCH_SIZE is unsigned int (4U) while start and nr_pages
are signed long, start + ZSWAP_MAX_BATCH_SIZE promotes to unsigned long on
32-bit builds, mixing unsigned long and signed long in min() and triggering
its signedness BUILD_BUG_ON_MSG when the compiler does not fold nr_pages >=
=3D 0.
Dropping the U suffix on ZSWAP_MAX_BATCH_SIZE (or using unsigned types for
start, end, and nr_pages) avoids the mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201053711.8090=
-1-kanchanapsridhar2026@gmail.com?part=3D7
