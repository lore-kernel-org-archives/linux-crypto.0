Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668345;
	b=p+WMvGeoQpo8hCHkYgYq0uGFcGZWOJpxx4MFBCkD+4Vdrl9EWshxOyB+09P6ZYvJc+Wh
	 9iqp+oGMnvUf0GPflgmijpdiME235JojkQ9XMXeN76lf+29n0i51GMcMielDjRKJRxI0M
	 Sws8Ib/Bpm1T17XyQvG1KeWSJ9552671Afq80bT/NmBsnmu45ujqA8f3i4y2bgZWHONOM
	 GJIhvBZfbiXkbEaV2v4xN6GVgMVqUB1vKQqJeAa9bu4VnCksJT0aLbP9S+55wxHuwiA51
	 LrIWjBqfMuhBhfBgc0JA3/eOHNl3nzZgDZwDKmoGrvqB8t+aj/tmqqrUfMD8pcl+A8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668345;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=azn27XOkKXZRE684bmtJdpJRa6NJICSOZ8hPMgt3RgA=;
	b=cKONGKmkTuQQRgOUKQLIxJMfCc6B/TpQ6ytT0AxAyvacH+W4CARM+dtaSq/oDW6aZAxZ
	 a9NIym8nfFEyaRtxATdcxYdv8qVhDyWKpWY6gjoDzBOqurMURdn755qdDSbRsT0UeGrdh
	 Qy2EHwTx46D7tKdESqBcvp4KJs6ToSVqMkMVpNIeKYil66PNH8YS+kb7i4KAkIxmwaID+
	 xwAT133xuQioLYyvz54iWg9ZR/46iFj4jMZQpaRLbp60ErntYj3TYpJgvx617rWpD51QA
	 +4kZyvRffirs15E2i93GEmE+OofWbAkwoxClzmZ8jiPifXbkl9NV5B98df51vCbe4/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSaXVsMj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 068A3606A32D;
	Mon,  7 Dec 2026 18:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSaXVsMj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24CA51F0093B;
	Mon,  7 Dec 2026 18:32:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668344;
	bh=azn27XOkKXZRE684bmtJdpJRa6NJICSOZ8hPMgt3RgA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eSaXVsMjHbNSY+mcJ85hmNXDOrQmGG4bWYYXdn1oqswFdiiKLm5bZaqqyjEJfHAa1
	 4arPjVBSWTaL2yACsYdm/5aALjWWWgghs6d6gTLdUtLPrL0RhzpsEiSQtksss9NTvU
	 SwZ3PQhArAhRnF2xCd1jaSZioA7VlbnDjVGaq0zwHttPF9Uo8EUkXwkdrdQmpRRZq9
	 3j24qm/4Yk0vrMiw6eZHFRTNMXjPrL+1gMtaoRM/q5Eb/SlFfz4k+3iyVScBGMpmxV
	 0DQVzcHGW8lrj0/3qP1zKxijW616VueX3XWKjD3TLZ8ofqOo37pWIHOPf2nBI/vgCR
	 5Ir5jVGG4jghw==
Date: Mon, 7 Dec 2026 18:32:22 +0000
From: Yosry Ahmed <yosry@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, 
	hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, rientjes@google.com, 
	willy@infradead.org, senozhatsky@chromium.org
Subject: Re: [PATCH v5 5/9] mm: zswap: Store the folio's node id in the
 zswap_entry.
Message-ID: <axb7o1aDp4TF2JvF@google.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-6-kanchanapsridhar2026@gmail.com>
 <sashiko-outbox-244913@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-244913@kernel.org>

On Wed, Dec 02, 2026 at 05:38:35AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: zswap: shrink_memcg() skips non-N_NORMAL_MEMORY nodes in
>   zswap_list_lru
> --
> 
> commit 3dca6b735f1c7e1dee1dc2d9901ad7cbacbdefc6
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
> 
> mm: zswap: Store the folio's node id in the zswap_entry.
> 
> This commit stores the folio's NUMA node ID in struct zswap_entry for
> list_lru indexing and makes zswap_entry slab allocations node-agnostic.
> 
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index 9ee20b576eff8..cdca497ef8dbb 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
> [ ... ]
> > @@ -680,14 +685,8 @@ static int zswap_enabled_param_set(const char *val,
> >  * lru functions
> >  **********************************/
> >  
> > -static inline int entry_to_nid(struct zswap_entry *entry)
> > -{
> > -	return page_to_nid(virt_to_page(entry));
> > -}
> > -
> >  static void zswap_lru_add(struct zswap_entry *entry)
> >  {
> > -	int nid = entry_to_nid(entry);
> >  	struct mem_cgroup *memcg;
> >  
> >  	/*
> > @@ -704,19 +703,18 @@ static void zswap_lru_add(struct zswap_entry *entry)
> >  	rcu_read_lock();
> >  	memcg = obj_cgroup_memcg(entry->objcg);
> >  	/* will always succeed */
> > -	list_lru_add(&zswap_list_lru, &entry->lru, nid, memcg);
> > +	list_lru_add(&zswap_list_lru, &entry->lru, entry->nid, memcg);
> >  	rcu_read_unlock();
> >  }
> [ ... ]
> > @@ -1537,9 +1536,10 @@ static bool zswap_store_page(struct folio *folio, long index,
> >  {
> >  	swp_entry_t page_swpentry = folio_swap_entry(folio, index);
> >  	struct zswap_entry *entry, *old;
> > +	int nid = folio_nid(folio);
> >  
> >  	/* allocate entry */
> > -	entry = zswap_entry_cache_alloc(GFP_KERNEL, folio_nid(folio));
> > +	entry = zswap_entry_cache_alloc(GFP_KERNEL);
> >  	if (!entry) {
> >  		zswap_reject_kmemcache_fail++;
> >  		return false;
> > @@ -1554,6 +1554,7 @@ static bool zswap_store_page(struct folio *folio, long index,
> >  	 * to an unrelated live pool.
> >  	 */
> >  	entry->pool_idx = pool->idx;
> > +	entry->nid = nid;
> 
> [Severity: Medium]
> Can shrink_memcg() miss zswap entries queued on nodes without normal
> memory?
> 
> Previously, entry_to_nid() derived the list_lru node ID from the
> GFP_KERNEL slab page backing struct zswap_entry, so entries were always
> queued on a node in N_NORMAL_MEMORY.  Now entry->nid is set to
> folio_nid(folio), which for movable user folios can be a node in N_MEMORY
> that has only ZONE_MOVABLE (such as a CXL memory-tier node or hotplugged
> movable node) and is not in N_NORMAL_MEMORY.
> 
> However, shrink_memcg() only walks N_NORMAL_MEMORY nodes:
> 
> mm/zswap.c:shrink_memcg() {
>     ...
> 	for_each_node_state(nid, N_NORMAL_MEMORY) {
> 		unsigned long nr_to_walk = SWAP_CLUSTER_MAX;
> 
> 		shrunk += list_lru_walk_one(&zswap_list_lru, nid, memcg,
> 					    &shrink_memcg_cb, &ctl, &nr_to_walk);
> 		scanned += SWAP_CLUSTER_MAX - nr_to_walk;
> 	}
>     ...
> }
> 
> As a result, both per-memcg and global zswap pool limit reclaim in
> shrink_memcg() will skip entries originating from non-N_NORMAL_MEMORY
> nodes.  Should shrink_memcg() iterate over N_MEMORY instead?

Can you please look into this and insert a patch before this one to fix
it if needed?
