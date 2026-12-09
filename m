Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798315;
	b=POA3RaT5Xj5hfim97JCqcz/45lpgoVdEmcZK50mtNOdT0PdEBfjDc0ktCjzu8S0oUOe5
	 yzn5xCtc9SZ/AqZMWXR6tqCOfotKu7kViPx1pN6tEPAKlAneN3L+YUSD8aE6FPaLagyrC
	 Y2tTRRyUb3wrBrEejvPNoZ6SPjhwH8LFte3exhcrMowGJ1tyww5n6x36OoVfPtq6f+jBV
	 RLvX49SuPxw774scfSHL+QlHusIMU1MGjy+Vgu5n4h8LLFc9ULzFOXuxTXdOF63+0fNmM
	 NtuIExcsBtbu2IUjpNkLkeM3gVGd3JJpHTuiJn1jl2gaB8tAC4SOG9NawUXXOOzB4dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798315;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pfG/Bdk5AlJF1RP0J/wfSYrC1u1ZDyiz8jUaWp2DtCM=;
	b=yEO7ifm/RSLcb0tKq163k9AvQHJhxikzz0w/+wthVKbUMUOSNIAB6F+ULZ9p3xLSY51t
	 RfpTAJiv0mON79dN8xlm7NdLEMelAvqRA+Zfrxm9xQQ3Sy/b2Zq+O6eHU8QzPLq2JNLfV
	 7ESj5z4Z4CsLlgm2nKiyobPvRNcSPjaPAx4sKSrr+eyq0Al8s4QuiOs2ghIN/SaPvOwm9
	 2gRf4Mbwz+wPukMj/Z8J0NfnwiQfKR6G6+BdW+ghlhY+EaR10MU6x9A9Qaim49OqQB453
	 CdBp5OwTnprBvNzj9dPKLW0yhqlonv3zgsyfcFHPfZIvK5EY6e7tMiH2ywUL2GCt+pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYzzOyBy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46FD606A32D
	for <linux-crypto@vger.kernel.org>; Wed,  9 Dec 2026 06:38:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYzzOyBy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41A481F0092B;
	Wed,  9 Dec 2026 06:38:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798314;
	bh=pfG/Bdk5AlJF1RP0J/wfSYrC1u1ZDyiz8jUaWp2DtCM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fYzzOyByM/hahQwlr9P27ezVHxMRCcQ25x2kTjL+4reZboiYUrmIY15JVpoLTppqW
	 70AgiNjGB+8xKuRr/HH+kEvV4iYI/8+8kiKjR301Hug84Ao6MwuqWLIQm1CYXtnxAN
	 zk7vEchiADd+CDBMbdSH3kGaKNThIJ5qVyqX/X/firnj0/WrkFXGcUmxvkguPRENI8
	 YgLWtqI9sC0hATx2Jj/NSWI+JtPGEqHf0uNQsBW2MbRvRX9vleQHYVtc+TT+9bC1Bd
	 tSxZwd5/C+mWMh82KinOefrAgdSztNxaG6510OubTaTQNW9gheA49q3xLHeXkkIEHM
	 MyNcB33OP1ENg==
Message-ID: <sashiko-outbox-258142@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/8] mm: zswap: Store the folio's node id in the
 zswap_entry
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, davem@davemloft.net, linux-crypto@vger.kernel.org
Cc: rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
In-Reply-To: <20261208063714.20814-6-kanchanapsridhar2026@gmail.com>
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
 <20261208063714.20814-6-kanchanapsridhar2026@gmail.com>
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
Date: Wed, 09 Dec 2026 06:38:33 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm: zswap: bitfield data race on entry->length and
  entry->referenced
- [Medium] mm: zswap: shrink_memcg() skips non-N_NORMAL_MEMORY and
  offlined nodes
- [Low] mm: zswap: commit message says 23 bytes instead of 23 bits
--

commit 7b0325c8080789366a2ceff58d23df384df56759
Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>

mm: zswap: Store the folio's node id in the zswap_entry

This commit stores the folio's NUMA node id directly in struct zswap_entry,
switches zswap_entry_cache_alloc() to node-agnostic kmem_cache_alloc(), and
packs length and referenced into bitfields so the struct size stays unchang=
ed.

> A build time assertion checks for the zswap_entry's 'length' bitfield
> being <=3D 23 bytes to ensure the correctness of struct zswap_entry's
> bitfield packing.

[Severity: Low]
The static_assert() checks ZSWAP_COMPRESSED_LENGTH_BITS <=3D 23, which is 23
bits rather than 23 bytes.

> diff --git a/mm/zswap.c b/mm/zswap.c
> index 1def7fdcd8006..d8f65a1da60b6 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c

[ ... ]

> @@ -207,20 +208,24 @@ static struct shrinker *zswap_shrinker;
>   *              logic if referenced is unset. See comments in the shrink=
er
>   *              section for context.
>   * pool_idx - id of the zswap_pool that the entry's data is in.
> + * nid - NUMA node id of the original page of this zswap entry.
>   * handle - zsmalloc allocation handle that stores the compressed page d=
ata
>   * objcg - the obj_cgroup that the compressed memory is charged to
>   * lru - handle to the pool's lru used to evict pages.
>   */
>  struct zswap_entry {
>  	swp_entry_t swpentry;
> -	unsigned int length;
> -	bool referenced;
> +	unsigned int length:ZSWAP_COMPRESSED_LENGTH_BITS;
> +	bool referenced:1;
>  	u8 pool_idx;
> +	int nid;
>  	struct zs_handle handle;
>  	struct obj_cgroup *objcg;
>  	struct list_head lru;
>  };

[Severity: Medium]
Does packing length and referenced into the same bitfield introduce a data
race between zswap_load() and shrink_memcg_cb()?

CPU0                              CPU1
zswap_load()                      shrink_memcg_cb()
  /* holds folio_lock */            /* holds l->lock */
  zswap_decompress()                if (entry->referenced)
    __zswap_decompress()              entry->referenced =3D false;
      read entry->length  <-- data race

zswap_load() reads entry->length in __zswap_decompress() while the entry is
still on zswap_list_lru, without holding l->lock.  Concurrently,
shrink_memcg_cb() clears entry->referenced under l->lock via a plain
read-modify-write on the shared storage unit.

This violates the bitfield synchronization rule in
Documentation/memory-barriers.txt and triggers KCSAN data-race reports.
Keeping referenced in a separate byte (for example, storing nid in a 16-bit
type) avoids the race without growing struct zswap_entry.

[ ... ]

> @@ -1537,9 +1536,10 @@ static bool zswap_store_page(struct folio *folio, =
long index,
>  {
>  	swp_entry_t page_swpentry =3D folio_swap_entry(folio, index);
>  	struct zswap_entry *entry, *old;
> +	int nid =3D folio_nid(folio);
> =20
>  	/* allocate entry */
> -	entry =3D zswap_entry_cache_alloc(GFP_KERNEL, folio_nid(folio));
> +	entry =3D zswap_entry_cache_alloc(GFP_KERNEL);
>  	if (!entry) {
>  		zswap_reject_kmemcache_fail++;
>  		return false;
> @@ -1554,6 +1554,7 @@ static bool zswap_store_page(struct folio *folio, l=
ong index,
>  	 * to an unrelated live pool.
>  	 */
>  	entry->pool_idx =3D pool->idx;
> +	entry->nid =3D nid;

[Severity: Medium]
Does storing folio_nid(folio) in entry->nid cause shrink_memcg() to skip
entries from ZONE_MOVABLE-only or offlined nodes?

Previously, entry_to_nid() used the GFP_KERNEL slab page's node, which was
guaranteed to belong to N_NORMAL_MEMORY and stay online.  With this change,
entry->nid can be a ZONE_MOVABLE-only node outside N_NORMAL_MEMORY, or a
node that is later offlined because the slab entry no longer pins it.

mm/zswap.c:shrink_memcg() {
    ...
	for_each_node_state(nid, N_NORMAL_MEMORY) {
		unsigned long nr_to_walk =3D SWAP_CLUSTER_MAX;

		shrunk +=3D list_lru_walk_one(&zswap_list_lru, nid, memcg,
					    &shrink_memcg_cb, &ctl, &nr_to_walk);
		scanned +=3D SWAP_CLUSTER_MAX - nr_to_walk;
	}
    ...
}

Because shrink_memcg() only walks N_NORMAL_MEMORY nodes, it scans zero
entries on those nodes and returns -ENOENT.  When shrink_worker() hits
MAX_RECLAIM_RETRIES, zswap_pool_reached_full stays true and denies zswap
caching until those pages are faulted back in or freed.

Iterating for_each_node(nid) in shrink_memcg(), matching list_lru's per-node
allocation, avoids skipping those entries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208063714.2081=
4-1-kanchanapsridhar2026@gmail.com?part=3D5
