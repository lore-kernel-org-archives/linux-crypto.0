Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668157;
	b=RZrVwW/ovhLw2aWLHW9lI2VSHZ/ddV1z6N2qIci2cj0zVM3/hVAdah2mEsuL68OeXep9
	 +Ewz2MoUaU5Ri6nN8fBn38b8QKpP/KS1ACJjcgM4aOlU901/ie+cLFrMn/70+l/a9bnNC
	 34QXaeuqpYJAjpcBZ5323J5+hTJmTIgwgmbIeVe2ZuP9sasDuAC2wpez72xAvrcbOE2jh
	 wbjsI2dLNHgtl1SxPlSo7DjIS+SOwsJqZF9m0K2Zvvi9DCTB2Q/1plkjLT3f8T7iMD4+c
	 g5n5zUNOJW0RcixvhnM6+SD4CF0mXcgC4kEfGHIhmIjKpbcpotj6mhf+OFroGJzbqAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668157;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7wLsImbQRFtwPhliVXE5TauestNY5wasfA49fvkArkY=;
	b=M0YPPKL9GUCYODeFNYLGZ73mhHAXNotAHWLaBPwnA9memll3FdCs+PNWhoNS6F+0sM7P
	 Re+8TJxi6ZwR7P7IQ+fSmoIrLwJBuIa5QiGQGm3SZB4mPHdU5ffqp2MCPP1tg19f1S7KV
	 mRGo2sYG6cEyZTB7tbi0su26haddQ2A2I76znJe93+tyR6x7IY5Lx8pKYs3dEoqPIlrcn
	 wrjJvIDsrs2nNFx/YYb2nFCMfqiIfAln4jFUCs/65Wmv8bI2DWA4D4vH6Wk5r6JLU3vnf
	 SMKOuMwLdASj/1xxlR0/0hyZElysGbeLyqiyI8v1Antvrhzxp691lE9SYMRDhe7cjlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODSo+869;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E648606A32F;
	Mon,  7 Dec 2026 18:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODSo+869
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A30E1F00936;
	Mon,  7 Dec 2026 18:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668157;
	bh=7wLsImbQRFtwPhliVXE5TauestNY5wasfA49fvkArkY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ODSo+8694U1sIt2xg6OGlKqVoBfTCoUnXY7qI3WfhZ69JPTm+FV2pGKgzLbLzpHhz
	 Q6Us9LSMPtWbB+ZWzDZhE/wrGLa5fhKpgogufwe91mQy47ukGJCK5ah/r33Je9+h1f
	 iPSWlJzl+WT12zlrdFjTgcgoMNSt5I43EEgjQinwpcfyD2/6O1LBtI06UU5vUY22K6
	 JXL8PeL7+QpjJUnA1/Ch6NVlSjqilOmfX5pNTsSU5Hx7gpuyfilSgunu4nbTX6qETV
	 dGBKWWnlahFwWbfcsy+Il0UpRtPrHr4R3nwpMvRIdcBOhdWyLTB1pphx4YUuOToPho
	 aBQuVQJeLVMCA==
Date: Mon, 7 Dec 2026 18:29:15 +0000
From: Yosry Ahmed <yosry@kernel.org>
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
Subject: Re: [PATCH v5 5/9] mm: zswap: Store the folio's node id in the
 zswap_entry.
Message-ID: <axb6gMP7W6ZCgrXS@google.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-6-kanchanapsridhar2026@gmail.com>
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
In-Reply-To: <20261201053711.8090-6-kanchanapsridhar2026@gmail.com>

On Mon, Nov 30, 2026 at 09:37:07PM -0800, Kanchana P. Sridhar wrote:

Please drop the '.' at the end of the subject.

> When storing a folio in zswap, save the folio's node id in the zswap
> entry instead of relying on the zswap_entry being allocated on the same
> node. This enables optimizations such as batch allocation of zswap
> entries for large folios using kmem_cache_alloc_bulk() that does not
> support specifying a node id.
> 
> Accordingly, replace the SLUB allocation in zswap_entry_cache_alloc() to
> be node-agnostic.
> 
> The size of the zswap_entry remains unchanged as 'referenced' is lumped
> in with the 'length' (as it doesn't need a full unsigned int anyway).
> A build time assertion checks for the zswap_entry's 'length' bitfield
> being large enough to represent PAGE_SIZE, which can be 256KB on some
> architectures.
> 
> Suggested-by: Nhat Pham <nphamcs@gmail.com>
> Suggested-by: Yosry Ahmed <yosry.ahmed@linux.dev>
> Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
> Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
> ---
>  mm/zswap.c | 33 ++++++++++++++++++---------------
>  1 file changed, 18 insertions(+), 15 deletions(-)
> 
> diff --git a/mm/zswap.c b/mm/zswap.c
> index 9ee20b576eff..cdca497ef8db 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -181,6 +181,7 @@ struct zswap_pool {
>   */
>  #define ZSWAP_FIRST_POOL_ID 1
>  #define ZSWAP_MAX_POOL_ID U8_MAX
> +#define ZSWAP_MAX_COMPR_LENGTH_SHIFT 19U

Why SHIFT? I think BITS is clearer? ZSWAP_COMPRESSED_LENGTH_BITS?

>  static DEFINE_XARRAY_FLAGS(zswap_pools, XA_FLAGS_ALLOC1 | XA_FLAGS_LOCK_BH);
>  static struct zswap_pool __rcu *zswap_current_pool;
>  
> @@ -207,15 +208,19 @@ static struct shrinker *zswap_shrinker;
>   *              logic if referenced is unset. See comments in the shrinker
>   *              section for context.
>   * pool_idx - id of the zswap_pool that the entry's data is in.
> + * nid - NUMA node id of the original page of this zswap entry.
>   * handle - zsmalloc allocation handle that stores the compressed page data
>   * objcg - the obj_cgroup that the compressed memory is charged to
>   * lru - handle to the pool's lru used to evict pages.
>   */
>  struct zswap_entry {
>  	swp_entry_t swpentry;
> -	unsigned int length;
> -	bool referenced;
> -	u8 pool_idx;
> +	struct {
> +		unsigned int length:ZSWAP_MAX_COMPR_LENGTH_SHIFT;
> +		bool referenced:1U;
> +		u8 pool_idx;
> +	};

Why do we need an anonymous struct here?

> +	int nid;
>  	struct zs_handle handle;
>  	struct obj_cgroup *objcg;
>  	struct list_head lru;
> @@ -680,14 +685,8 @@ static int zswap_enabled_param_set(const char *val,
>  * lru functions
>  **********************************/
>  
> -static inline int entry_to_nid(struct zswap_entry *entry)
> -{
> -	return page_to_nid(virt_to_page(entry));
> -}
> -
>  static void zswap_lru_add(struct zswap_entry *entry)
>  {
> -	int nid = entry_to_nid(entry);
>  	struct mem_cgroup *memcg;
>  
>  	/*
> @@ -704,19 +703,18 @@ static void zswap_lru_add(struct zswap_entry *entry)
>  	rcu_read_lock();
>  	memcg = obj_cgroup_memcg(entry->objcg);
>  	/* will always succeed */
> -	list_lru_add(&zswap_list_lru, &entry->lru, nid, memcg);
> +	list_lru_add(&zswap_list_lru, &entry->lru, entry->nid, memcg);
>  	rcu_read_unlock();
>  }
>  
>  static void zswap_lru_del(struct zswap_entry *entry)
>  {
> -	int nid = entry_to_nid(entry);
>  	struct mem_cgroup *memcg;
>  
>  	rcu_read_lock();
>  	memcg = obj_cgroup_memcg(entry->objcg);
>  	/* will always succeed */
> -	list_lru_del(&zswap_list_lru, &entry->lru, nid, memcg);
> +	list_lru_del(&zswap_list_lru, &entry->lru, entry->nid, memcg);
>  	rcu_read_unlock();
>  }
>  
> @@ -764,10 +762,11 @@ void zswap_memcg_offline_cleanup(struct mem_cgroup *memcg)
>  **********************************/
>  static struct kmem_cache *zswap_entry_cache;
>  
> -static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp, int nid)
> +static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp)
>  {
>  	struct zswap_entry *entry;
> -	entry = kmem_cache_alloc_node(zswap_entry_cache, gfp, nid);
> +
> +	entry = kmem_cache_alloc(zswap_entry_cache, gfp);
>  	if (!entry)
>  		return NULL;
>  	zs_handle_init(&entry->handle);
> @@ -1537,9 +1536,10 @@ static bool zswap_store_page(struct folio *folio, long index,
>  {
>  	swp_entry_t page_swpentry = folio_swap_entry(folio, index);
>  	struct zswap_entry *entry, *old;
> +	int nid = folio_nid(folio);
>  
>  	/* allocate entry */
> -	entry = zswap_entry_cache_alloc(GFP_KERNEL, folio_nid(folio));
> +	entry = zswap_entry_cache_alloc(GFP_KERNEL);
>  	if (!entry) {
>  		zswap_reject_kmemcache_fail++;
>  		return false;
> @@ -1554,6 +1554,7 @@ static bool zswap_store_page(struct folio *folio, long index,
>  	 * to an unrelated live pool.
>  	 */
>  	entry->pool_idx = pool->idx;
> +	entry->nid = nid;

nid is only used here AFAICT, so just call folio_nid() here.

>  
>  	old = xa_store(swap_zswap_tree(page_swpentry),
>  		       swp_offset(page_swpentry),
> @@ -1928,6 +1929,8 @@ static int zswap_setup(void)
>  	struct zswap_pool *pool;
>  	int ret;
>  
> +	BUILD_BUG_ON(ZSWAP_MAX_COMPR_LENGTH_SHIFT <= PAGE_SHIFT);

It's probably clearer if we put this where the entry length is assigned?
Or use a static assert right after the zswap_entry definition?

> +
>  	zswap_entry_cache = KMEM_CACHE(zswap_entry, 0);
>  	if (!zswap_entry_cache) {
>  		pr_err("entry cache creation failed\n");
> -- 
> 2.39.5
> 
