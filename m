Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798317;
	b=D6s9h+49hTGsyKakGugKq1f6mBh8bmxhomI0YfKr3l3uUikcZokqK5kTzlrHvTRcppDo
	 3ApZfqmn7BuU5hEtIi4mpp/9PAZk8MWjLOO7c4Znu55fnjvH/CG4fHiGEe+K/GY7sc9q7
	 6ZxXKe9uz+obiX/jH0BC308ZUygF8ifs0CVHUyjaI0oIg5s5REnqzk7+eO3JvECogXXAz
	 +j1XOr9BOmaqk6TmL8/mhmFwli6AjSA0cFhs8VFx8F1/NFJgRoVpoGPWS2D/1lLbf3PKB
	 Lx9xF0vElChc3plgtoN5w9cVmBbwr2Wf8++oiJfVn71rYdssIe15CxPR4+ZqNDqHuqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798317;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2D2WZcPEoSMWW+gb82nIVw/F4jPjWEn138vyrTJoM5M=;
	b=04ksiEBBIOALTgQNlDNqHF3kr2IaEQ8OY6yge8T3g5po/YPJBt18atwoW7rotAu2vzH+
	 RTxJWzM0qptgZQ6YtyXPjmQfJHYEOLRuVGN2sOQ+F0lBuAW0cGh01umklZRyjXEEdkiqB
	 GokLseVR0GMzo+ERNjrKUZGQYPcbt+nEOp5zz887ttqWArTXjM88hRfoWPd6ZaSli0oHx
	 0OAVU14GipJbHTdR0KFYEMkuwHGwmm9R4X5998ln0Mr7COXYMHyMZVimXDUkIvlJlMtby
	 VXzUoygkg7CNY8din5O4QbOy5dRtPO0SwT+K+gh7DFNG8T5T/oZMVpfpUKE+nkhP7Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+NYeTPM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094F0606A31D
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 06:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+NYeTPM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F81A1F00936;
	Wed,  9 Dec 2026 06:38:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798316;
	bh=2D2WZcPEoSMWW+gb82nIVw/F4jPjWEn138vyrTJoM5M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L+NYeTPMCfPlO9cHh7p66+lFZsHjJmKyp8FpSE0uWSMzXjabYx0ZkZy0/AegvLLpy
	 bYjjO6ROTM2/nonfSZtVPCOasJ0MOVCBsfBGKvqS1a6rgslaWyAE0q6mTRSOFQdNdM
	 ZItA518ffeGaGDVodS6F92NIkIl5Pmj5mmk+XHrm70gwrBLcSmETJYu9gPccgnJc4e
	 RG6FbD+hmJUnPxsnixl+BQsXpfAy7KgoD1hVsN0LTGNPUIMOicXZakOet7NJdy0axC
	 9rg/3d0DkWYcZgnoakxoMia+ALhYVY2vOaxABp//Zsu7GMxYw3p0LVUhUdcWWgVyKT
	 AsSmzReHZiQpg==
Message-ID: <sashiko-outbox-258144@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 7/8] mm: zswap: Refactor and optimize
 zswap_store_pages() batch operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261208063714.20814-8-kanchanapsridhar2026@gmail.com>
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
 <20261208063714.20814-8-kanchanapsridhar2026@gmail.com>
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
Date: Wed, 09 Dec 2026 06:38:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: zswap: split ref/charge batching and drop
  zswap_store_pages() refactor
--

commit 21438796d31b31c51835dbd1f93c323fc490a31f
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Refactor and optimize zswap_store_pages() batch operations

This commit splits zswap_store_pages() into zswap_init_entries() and
zswap_tree_stores(), and batches pool and objcg reference acquisition,
objcg zswap charging via obj_cgroup_charge_zswap_many(), and zswap atomic
counter updates across a page batch.

> diff --git a/mm/zswap.c b/mm/zswap.c
> index 175fa5b016b16..e6af4c483f3ec 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c

[ ... ]

> @@ -1603,55 +1603,58 @@ static void shrink_worker(struct work_struct *w)
>  * main API
>  **********************************/
> =20
> +/* Functions called by zswap_store(), that operate on batches of pages. =
*/
> +
>  /*
> - * Store multiple pages in @zc->folio, starting from the page at index @=
start up
> - * to the page at index @end-1.
> + * zswap_init_entries() co-locates most of the zswap entry fields' setup=
 under
> + * the assumption that all phases of store processing will succeed.
>   */
> -static bool zswap_store_pages(struct zswap_store_context *zc,
> -			      unsigned long start,
> -			      unsigned long end,
> -			      struct zswap_pool *pool,
> -			      struct obj_cgroup *objcg)
> +static inline void zswap_init_entries(struct zswap_store_context *zc,
> +				      struct zswap_pool *pool,
> +				      struct obj_cgroup *objcg)

[ ... ]

> +static bool zswap_tree_stores(struct zswap_store_context *zc,
> +			      struct zswap_pool *pool,
> +			      struct obj_cgroup *objcg)
> +{
> +	u8 i, store_fail_idx =3D 0, nr_incomp =3D 0;
> +	size_t total_batch_comp_length =3D 0;
> +	struct zswap_entry *old, *entry;
> =20
>  	for (i =3D 0; i < zc->nr_pages; ++i) {
> -		struct zswap_entry *old, *entry =3D zc->entries[i];
> +		entry =3D zc->entries[i];
> =20
>  		old =3D xa_store(swap_zswap_tree(entry->swpentry),
>  			       swp_offset(entry->swpentry),

[ ... ]

> +	zswap_pool_get_many(pool, zc->nr_pages);
> +	if (objcg) {
> +		obj_cgroup_get_many(objcg, zc->nr_pages);
> +		obj_cgroup_charge_zswap_many(objcg, total_batch_comp_length,
> +					     zc->nr_pages, nr_incomp);
> +	}
> +	atomic_long_add(zc->nr_pages, &zswap_stored_pages);
> +	if (unlikely(nr_incomp))
> +		atomic_long_add(nr_incomp, &zswap_stored_incompressible_pages);

[Severity: Low]
As reported by Yosry Ahmed on v5 [1], should the objcg charging/referencing
and pool reference batching be split into separate patches with incremental
benchmark numbers, and the rest of the zswap_store_pages() refactoring
dropped?

zswap_tree_stores() still calls xa_store() per entry rather than holding the
xarray lock once for the batch.  Bundling zswap_init_entries() and
zswap_tree_stores() with pool/objcg reference and charge batching also leav=
es
those optimizations without incremental benchmark numbers.

[1] https://lore.kernel.org/r/axcHGVsHU-iawF6f@google.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208063714.2081=
4-1-kanchanapsridhar2026@gmail.com?part=3D7
