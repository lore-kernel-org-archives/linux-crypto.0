Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670670;
	b=d6HQ13ejcTsyTzSDCAv00EmYq1SCKAqvPMNyCDTZq++yqcwTzXjqCcOmTnWPXa4dh+9Z
	 QMjuoSX5H64sU9qnSlcHzzCgfMW6wIlmI9LcbmegIwoqmmGatkYQNL/cIgbCMP8s1W5pv
	 huxFGsGA8Ptlb1cnLij3rwJ0ZyAbnYl8vU51Uxu4YeWdCGddNWRzgULo8bnVVJbhmJAXm
	 957ckHqBvD0R7cSy6fWvMyFq4g++hN+b7/UYhtGxqfeLf7gytZf2XovwaiWey/3lfGSYK
	 PBoeKfPbcP/NSSFdB/zNzyXg4+ym35BnixjZTb1OwwwfGGmQCUFmWpDJiMS4XkMmMPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670670;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=X840FPOLNBZWB61Ltbsr9rbDsOWF++oV8m977KrynqM=;
	b=xwQf/XLwYrfVI3m7/z/pSf1MBKCtPvok0eq33vT1/YhuMbDb+4WFu6gB6X1+9kJkQvYA
	 /6cmgaLmIGFuudLEK0E77nm27UzWeTe5BVuQJArBi58IXmjT4JEpPSE6pAOSEr5fPKqmz
	 EQbwnRfXLOVVdgzW8825oRfvg3g1N3d68YGa6ahjgEkAkq3epudsCcRO40BQcDkN2XF4x
	 vsyaIsOZdJRYkxgay5BuD1lzqz0oQDlhJpDK785gdgb7D1C4uL1mnwcMHihmzfdkYWCve
	 J1uDYgKb74w+f1J1iXpyUHfrOQ1jUYqYjeB5+tw0U7/u1vgiUMNe/mJIjGv5XPhQJLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6SeliIt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05661606A31D;
	Mon,  7 Dec 2026 19:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6SeliIt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3359A1F0093B;
	Mon,  7 Dec 2026 19:11:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670669;
	bh=X840FPOLNBZWB61Ltbsr9rbDsOWF++oV8m977KrynqM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G6SeliItE+QoTz6RcufHFZIAFn3uDkT6jFyya5kq4c86K3bJkvwbDXRFEY75sfZhm
	 hAmdggp06jL8Ax9srZx5Im6oNWS6bQ3mx9xcoSOFDre8TP/TEd7/gEFWGTWERgkCr9
	 047AqlpuN05ClUZA3DOobQY4cPs6NHeFoiiogLIqNnU8LSrwpsMXRGxDDycxhhRTYd
	 Bt1CqVPcRgr0cTmB9TpKdlIJp/zKLb2CMKIyq3vz8qU87s9UPHh/4fEcm4X1rfG6Fn
	 GtTJUwCslJ55x1Jx7Dv8xboWr4T2WZUvTn4Yvn3Yrw2B/JdwLFbKWZHwWQHk05tEzk
	 /a/wVkJlnPUaw==
Date: Mon, 7 Dec 2026 19:11:07 +0000
From: Yosry Ahmed <yosry@kernel.org>
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
Subject: Re: [PATCH v5 7/9] mm: zswap: Store large folios in batches.
Message-ID: <axb-okm7HaiQK6N2@google.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-8-kanchanapsridhar2026@gmail.com>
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
In-Reply-To: <20261201053711.8090-8-kanchanapsridhar2026@gmail.com>

On Mon, Nov 30, 2026 at 09:37:09PM -0800, Kanchana P. Sridhar wrote:
> Use batching when storing large folios in zswap. A new constant,
> ZSWAP_MAX_BATCH_SIZE is defined as 4U to support processing batches of
> up to 4 pages at a time while storing large folios. This commit
> modifies the "store single page" approach to "store a batch of pages".
> 
> As part of CPU onlining per-CPU acomp_ctx setup, ZSWAP_MAX_BATCH_SIZE
> compression buffers are allocated to eventually be able to compress and
> store ZSWAP_MAX_BATCH_SIZE pages. This happens in subsequent commits.
> 
> For existing software compressors, the extra overhead is the
> the extra 'buffers' pointer, 3 additional elements in 'buffers' and 3
> additional 4K space per 'buffers[i]': in all ~12 KB per-CPU on
> x86_64. Only the first buffer is currently used.
> 
> zswap_store_page() is replaced with zswap_store_pages(), which processes
> a batch of pages and allows for batching optimizations. For now, only
> optimize allocating entries by using batch allocations from the slab
> cache.
> 
> Avoid repeatedly calling mem_cgroup_zswap_writeback_enabled() for every
> page and only call it once for the folio, since the entire folio is
> charged to a single memcg. Similarly, obtain the nid once to use during
> each batch store of a folio. To facilitate this, a "struct
> zswap_store_context" is introduced to keep function parameter lists
> concise.
> 
> Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
> Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
> ---
>  mm/zswap.c | 295 +++++++++++++++++++++++++++++++++++++----------------
>  1 file changed, 209 insertions(+), 86 deletions(-)
> 
> diff --git a/mm/zswap.c b/mm/zswap.c
> index c0c00696599b..acfb29f3404b 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -85,6 +85,9 @@ static bool zswap_pool_reached_full;
>  
>  #define ZSWAP_PARAM_UNSET ""
>  
> +/* Limit the batch size to limit per-CPU memory usage for dst buffers. */
> +#define ZSWAP_MAX_BATCH_SIZE 4U
> +
>  static int zswap_setup(void);
>  
>  /* Enable/disable zswap */
> @@ -144,10 +147,12 @@ struct zswap_acomp_req {
>  	struct mutex mutex;
>  };
>  
> -/* The compression mutex also protects the output buffer. */
> +/*
> + * The compression mutex also protects the output buffer(s).
> + */
>  struct zswap_comp_ctx {
>  	struct zswap_acomp_req areq;
> -	u8 *buffer;
> +	u8 **buffers;

Let's drop this from this patch. I think it's only needed for the last
patch, and I am convinced we need it. Either way, let's drop it from
here to avoid blocking this unnecessarily.

>  };
>  
>  /* Separate requests, so that decompression does not wait for compression. */
> @@ -162,6 +167,7 @@ struct crypto_acomp_ctx {
>   * The only case where lru_lock is not acquired while holding tree.lock is
>   * when a zswap_entry is taken off the lru for writeback, in that case it
>   * needs to be verified that it's still valid in the tree.
> + *
>   */
>  struct zswap_pool {
>  	struct zs_pool *zs_pool;
> @@ -226,6 +232,15 @@ struct zswap_entry {
>  	struct list_head lru;
>  };
>  
> +struct zswap_store_context {
> +	struct folio *folio;
> +	long folio_start;
> +	bool wb_enabled;
> +	int nid;
> +	u8 nr_pages;
> +	struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
> +};

Seems like most of these can be local variables in zswap_store_page()? I
don't think we need this.

> +
>  /*
>   * No RCU section is needed around the returned pointer: a stored entry pins
>   * its pool via percpu_ref (taken in zswap_store_page()), so the id cannot be
> @@ -284,6 +299,8 @@ static void __zswap_pool_empty(struct percpu_ref *ref);
>  
>  static void acomp_ctx_free(struct crypto_acomp_ctx *acomp_ctx)
>  {
> +	u8 i;
> +
>  	if (!acomp_ctx)
>  		return;
>  
> @@ -302,8 +319,12 @@ static void acomp_ctx_free(struct crypto_acomp_ctx *acomp_ctx)
>  
>  	acomp_ctx->acomp = NULL;
>  
> -	kfree(acomp_ctx->comp.buffer);
> -	acomp_ctx->comp.buffer = NULL;
> +	if (acomp_ctx->comp.buffers) {
> +		for (i = 0; i < ZSWAP_MAX_BATCH_SIZE; ++i)
> +			kfree(acomp_ctx->comp.buffers[i]);
> +		kfree(acomp_ctx->comp.buffers);
> +	}
> +	acomp_ctx->comp.buffers = NULL;
>  }
>  
>  static struct zswap_pool *zswap_pool_create(char *compressor)
> @@ -388,6 +409,7 @@ static struct zswap_pool *zswap_pool_create(char *compressor)
>  cpuhp_add_fail:
>  	for_each_possible_cpu(cpu)
>  		acomp_ctx_free(per_cpu_ptr(pool->acomp_ctx, cpu));
> +
>  error:
>  	if (pool->acomp_ctx)
>  		free_percpu(pool->acomp_ctx);
> @@ -778,6 +800,42 @@ static void zswap_entry_cache_free(struct zswap_entry *entry)
>  	kmem_cache_free(zswap_entry_cache, entry);
>  }
>  
> +static inline void zswap_entries_cache_free_batch(
> +	struct zswap_entry **entries,

Let's just keep this on the same line. Going over 80 characters is fine
as long as we stay below 100.

> +	u8 nr_entries)
> +{
> +	/*
> +	 * It is okay to use this to free entries allocated separately
> +	 * by zswap_entry_cache_alloc().
> +	 */
> +	kmem_cache_free_bulk(zswap_entry_cache, nr_entries, (void **)entries);
> +}
> +
> +static bool zswap_entries_cache_alloc_batch(struct zswap_store_context *zc)
> +{
> +	u8 i;
> +
> +	bool ret = kmem_cache_alloc_bulk(zswap_entry_cache, GFP_KERNEL,
> +					 zc->nr_pages, (void **)zc->entries);
> +
> +	if (likely(ret)) {

I would drop likely() and let the CPU do its thing. I don't think it's
clear this will almost always succeed.

> +		for (i = 0; i < zc->nr_pages; ++i)
> +			zs_handle_init(&zc->entries[i]->handle);
> +	} else {
> +		for (i = 0; i < zc->nr_pages; ++i) {
> +			zc->entries[i] = zswap_entry_cache_alloc(GFP_KERNEL);

zswap_entry_cache_alloc() is now only called here, and zs_handle_init()
is handled in two places. I would just turn zswap_entry_cache_alloc()
into zswap_entries_cache_alloc_batch() (i.e. pass in a nr).

Something like:

static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp, unsigned int nr)
{
	struct zswap_entry **entries;
	bool bulk_alloc;
	int i;

	bulk_alloc = kmem_cache_alloc_bulk(zswap_entry_cache, gfp, nr, entries));

	for (i = 0; i < zc->nr_pages; ++i) {
		if (bulk_alloc) {
			zs_handle_init(&entries[i]->handle);
			continue;
		}
			
		entries[i] = kmem_cache_alloc(zswap_entry_cache, gfp);
		if (!entries[i]) {
			zswap_reject_kmemcache_fail++;
			zswap_entries_cache_free_batch(entries, i);
			return NULL;
		}
		zs_handle_init(&entries[i]->handle);
	}

	return entries;
}

> +
> +			if (unlikely(!zc->entries[i])) {
> +				zswap_reject_kmemcache_fail++;
> +				zswap_entries_cache_free_batch(zc->entries, i);
> +				return false;
> +			}
> +		}
> +	}
> +
> +	return true;
> +}
> +
>  /*
>   * Carries out the common pattern of freeing an entry's zsmalloc allocation,
>   * freeing the entry itself, and decrementing the number of stored pages.
> @@ -842,7 +900,9 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
>  {
>  	struct zswap_pool *pool = hlist_entry(node, struct zswap_pool, node);
>  	struct crypto_acomp_ctx *acomp_ctx = per_cpu_ptr(pool->acomp_ctx, cpu);
> +	int nid = cpu_to_node(cpu);
>  	int ret = -ENOMEM;
> +	u8 i;
>  
>  	/*
>  	 * To handle cases where the CPU goes through online-offline-online
> @@ -853,15 +913,11 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
>  		return 0;
>  	}
>  
> -	acomp_ctx->comp.buffer = kmalloc_node(PAGE_SIZE, GFP_KERNEL, cpu_to_node(cpu));
> -	if (!acomp_ctx->comp.buffer)
> -		return ret;
> -
>  	/*
>  	 * In case of an error, crypto_alloc_acomp_node() returns an
>  	 * error pointer, never NULL.
>  	 */
> -	acomp_ctx->acomp = crypto_alloc_acomp_node(pool->tfm_name, 0, 0, cpu_to_node(cpu));
> +	acomp_ctx->acomp = crypto_alloc_acomp_node(pool->tfm_name, 0, 0, nid);
>  	if (IS_ERR(acomp_ctx->acomp)) {
>  		pr_err("could not alloc crypto acomp %s : %pe\n",
>  				pool->tfm_name, acomp_ctx->acomp);
> @@ -873,6 +929,24 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
>  	if (ret)
>  		goto req_fail;
>  
> +	/*
> +	 * Allocate up to ZSWAP_MAX_BATCH_SIZE dst buffers for all compressors.
> +	 */
> +	acomp_ctx->comp.buffers = kcalloc_node(ZSWAP_MAX_BATCH_SIZE,
> +					       sizeof(u8 *), GFP_KERNEL, nid);
> +	if (!acomp_ctx->comp.buffers) {
> +		ret = -ENOMEM;
> +		goto req_fail;
> +	}
> +
> +	for (i = 0; i < ZSWAP_MAX_BATCH_SIZE; ++i) {
> +		acomp_ctx->comp.buffers[i] = kmalloc_node(PAGE_SIZE, GFP_KERNEL, nid);
> +		if (!acomp_ctx->comp.buffers[i]) {
> +			ret = -ENOMEM;
> +			goto req_fail;
> +		}
> +	}

We should be able to drop this too.

> +
>  	/* Skip the per-CPU request when decompression can use the stack. */
>  	if (acomp_is_async(acomp_ctx->acomp)) {
>  		ret = zswap_acomp_req_init(&acomp_ctx->decomp, acomp_ctx->acomp);
> @@ -904,7 +978,7 @@ static bool zswap_compress(struct folio *folio, long index,
>  	comp_ctx = &raw_cpu_ptr(pool->acomp_ctx)->comp;
>  	mutex_lock(&comp_ctx->areq.mutex);
>  
> -	dst = comp_ctx->buffer;
> +	dst = comp_ctx->buffers[0];
>  	sg_init_table(&input, 1);
>  	sg_set_folio(&input, folio, PAGE_SIZE, index * PAGE_SIZE);
>  
> @@ -1527,90 +1601,124 @@ static void shrink_worker(struct work_struct *w)
>  * main API
>  **********************************/
>  
> -static bool zswap_store_page(struct folio *folio, long index,
> -			     struct obj_cgroup *objcg,
> -			     struct zswap_pool *pool,
> -			     bool wb_enabled)
> +/*
> + * Store multiple pages in @zc->folio, starting from the page at index @start up
> + * to the page at index @end-1.
> + */
> +static bool zswap_store_pages(struct zswap_store_context *zc,

As mentioned above,  I think we can drop zswap_store_context.

> +			      long start,
> +			      long end,
> +			      struct zswap_pool *pool,
> +			      struct obj_cgroup *objcg)
>  {
> -	swp_entry_t page_swpentry = folio_swap_entry(folio, index);
> -	struct zswap_entry *entry, *old;
> -	int nid = folio_nid(folio);
> +	u8 i, store_fail_idx = 0;
> +	bool ret;
>  
> -	/* allocate entry */
> -	entry = zswap_entry_cache_alloc(GFP_KERNEL);
> -	if (!entry) {
> -		zswap_reject_kmemcache_fail++;
> -		return false;
> -	}
> +	zc->nr_pages = end - start;
> +	zc->folio_start = start;
>  
> -	if (!zswap_compress(folio, index, entry, pool, wb_enabled))
> -		goto compress_failed;
> +	VM_WARN_ON_ONCE(zc->nr_pages <= 0 || zc->nr_pages > ZSWAP_MAX_BATCH_SIZE);
> +
> +	ret = zswap_entries_cache_alloc_batch(zc);
> +	if (unlikely(!ret))
> +		return false;
>  
>  	/*
> -	 * Set pool_idx before the xa_store() below publishes the entry, or a
> -	 * concurrent reader could resolve a stale pool_idx left by slab reuse
> -	 * to an unrelated live pool.
> +	 * We co-locate entry initialization as much as possible here to

Drop 'We'. Just "Co-locate entry..".

> +	 * minimize potential cache misses.
>  	 */
> -	entry->pool_idx = pool->idx;
> -	entry->nid = nid;
> -
> -	old = xa_store(swap_zswap_tree(page_swpentry),
> -		       swp_offset(page_swpentry),
> -		       entry, GFP_KERNEL);
> -	if (xa_is_err(old)) {
> -		int err = xa_err(old);
> +	for (i = 0; i < zc->nr_pages; ++i) {
> +		/*
> +		 * Set pool_idx before the xa_store() below publishes the entry, or a
> +		 * concurrent reader could resolve a stale pool_idx left by slab reuse
> +		 * to an unrelated live pool.
> +		 */
> +		zc->entries[i]->pool_idx = pool->idx;
> +		zc->entries[i]->swpentry = folio_swap_entry(zc->folio,
> +							zc->folio_start + i);
> +		zc->entries[i]->objcg = objcg;
> +		zc->entries[i]->referenced = true;
> +		zc->entries[i]->nid = zc->nid;
> +		INIT_LIST_HEAD(&zc->entries[i]->lru);
> +	}
>  
> -		WARN_ONCE(err != -ENOMEM, "unexpected xarray error: %d\n", err);
> -		zswap_reject_alloc_fail++;
> -		goto store_failed;
> +	for (i = 0; i < zc->nr_pages; ++i) {

No reason to split this into 3 different loops here, is there?

> +		if (!zswap_compress(zc->folio, zc->folio_start + i,
> +				    zc->entries[i], pool, zc->wb_enabled))
> +			goto store_pages_failed;
>  	}
>  
> -	/*
> -	 * We may have had an existing entry that became stale when
> -	 * the folio was redirtied and now the new version is being
> -	 * swapped out. Get rid of the old.
> -	 */
> -	if (old)
> -		zswap_entry_free(old);
> +	for (i = 0; i < zc->nr_pages; ++i) {
> +		struct zswap_entry *old, *entry = zc->entries[i];
> +
> +		old = xa_store(swap_zswap_tree(entry->swpentry),
> +			       swp_offset(entry->swpentry),
> +			       entry, GFP_KERNEL);
> +		if (unlikely(xa_is_err(old))) {
> +			int err = xa_err(old);
> +
> +			WARN_ONCE(err != -ENOMEM, "unexpected xarray error: %d\n", err);
> +			zswap_reject_alloc_fail++;
> +			/*
> +			 * Entries up to this point have been stored in the
> +			 * xarray. zswap_store() will erase them from the xarray
> +			 * and call zswap_entry_free(). Local cleanup in
> +			 * 'store_pages_failed' only needs to happen for
> +			 * entries from [@i to @nr_pages).
> +			 */
> +			store_fail_idx = i;
> +			goto store_pages_failed;
> +		}
>  
> -	/*
> -	 * The entry is successfully compressed and stored in the tree, there is
> -	 * no further possibility of failure. Grab refs to the pool and objcg,
> -	 * charge zswap memory, and increment zswap_stored_pages.
> -	 * The opposite actions will be performed by zswap_entry_free()
> -	 * when the entry is removed from the tree.
> -	 */
> -	zswap_pool_get(pool);
> -	if (objcg) {
> -		obj_cgroup_get(objcg);
> -		obj_cgroup_charge_zswap(objcg, entry->length);
> -	}
> -	atomic_long_inc(&zswap_stored_pages);
> -	if (entry->length == PAGE_SIZE)
> -		atomic_long_inc(&zswap_stored_incompressible_pages);
> +		/*
> +		 * We may have had an existing entry that became stale when
> +		 * the folio was redirtied and now the new version is being
> +		 * swapped out. Get rid of the old.
> +		 */
> +		if (unlikely(old))
> +			zswap_entry_free(old);
>  
> -	/*
> -	 * We finish initializing the entry while it's already in xarray.
> -	 * This is safe because:
> -	 *
> -	 * 1. Concurrent stores and invalidations are excluded by folio lock.
> -	 *
> -	 * 2. Writeback is excluded by the entry not being on the LRU yet.
> -	 *    The publishing order matters to prevent writeback from seeing
> -	 *    an incoherent entry.
> -	 */
> -	entry->swpentry = page_swpentry;
> -	entry->objcg = objcg;
> -	entry->referenced = true;
> -	INIT_LIST_HEAD(&entry->lru);
> -	zswap_lru_add(entry);
> +		/*
> +		 * The entry is successfully compressed and stored in the tree,
> +		 * and further failures will be cleaned up in zswap_store().
> +		 * Grab refs to the pool and objcg, charge zswap memory, and
> +		 * increment zswap_stored_pages. The opposite actions will be
> +		 * performed by zswap_entry_free() when the entry is removed
> +		 * from the tree.
> +		 */
> +		zswap_pool_get(pool);
> +		if (objcg) {
> +			obj_cgroup_get(objcg);
> +			obj_cgroup_charge_zswap(objcg, entry->length);
> +		}
> +		atomic_long_inc(&zswap_stored_pages);
> +		if (unlikely(entry->length == PAGE_SIZE))
> +			atomic_long_inc(&zswap_stored_incompressible_pages);
> +
> +		/*
> +		 * We finish by adding the entry to the LRU while it's already
> +		 * in xarray. This is safe because:
> +		 *
> +		 * 1. Concurrent stores and invalidations are excluded by folio lock.
> +		 *
> +		 * 2. Writeback is excluded by the entry not being on the LRU yet.
> +		 *    The publishing order matters to prevent writeback from seeing
> +		 *    an incoherent entry.
> +		 */
> +		zswap_lru_add(entry);
> +	}
>  
>  	return true;
>  
> -store_failed:
> -	zs_free(pool->zs_pool, &entry->handle);
> -compress_failed:
> -	zswap_entry_cache_free(entry);
> +store_pages_failed:
> +	for (i = store_fail_idx; i < zc->nr_pages; ++i) {
> +		if (zs_handle_is_allocated(&zc->entries[i]->handle))
> +			zs_free(pool->zs_pool, &zc->entries[i]->handle);
> +	}
> +
> +	zswap_entries_cache_free_batch(&zc->entries[store_fail_idx],
> +				       zc->nr_pages - store_fail_idx);
> +
>  	return false;
>  }
>  
> @@ -1620,10 +1728,14 @@ bool zswap_store(struct folio *folio)
>  	swp_entry_t swp = folio->swap;
>  	struct obj_cgroup *objcg = NULL;
>  	struct mem_cgroup *memcg = NULL;
> -	struct zswap_pool *pool;
> +	int nid = folio_nid(folio);
>  	bool ret = false;
> -	bool wb_enabled;
> -	long index;
> +	struct zswap_pool *pool;
> +	long start, end;
> +	struct zswap_store_context zc = {
> +		.folio = folio,
> +		.nid = nid,
> +	};
>  
>  	VM_WARN_ON_ONCE(!folio_test_locked(folio));
>  	VM_WARN_ON_ONCE(!folio_test_swapcache(folio));
> @@ -1658,11 +1770,22 @@ bool zswap_store(struct folio *folio)
>  	}
>  
>  	rcu_read_lock();
> -	wb_enabled = mem_cgroup_zswap_writeback_enabled(folio_memcg(folio));
> +	zc.wb_enabled = mem_cgroup_zswap_writeback_enabled(folio_memcg(folio));
>  	rcu_read_unlock();
>  
> -	for (index = 0; index < nr_pages; ++index) {
> -		if (!zswap_store_page(folio, index, objcg, pool, wb_enabled))
> +	/*
> +	 * For batching and non-batching compressors, store the folio in

At this point we don't have batching compressors, and whether or not we
will is up for debate. Let's keep the comment accurate to the code at
this point.

> +	 * batches of ZSWAP_MAX_BATCH_SIZE, where the pages in the batch
> +	 * are compressed in batches of the compressor's batch_size. This gives
> +	 * better performance than invoking zswap_store_pages() per-page,
> +	 * due to cache locality of working set structures.
> +	 */
> +	for (start = 0; start < nr_pages; start += ZSWAP_MAX_BATCH_SIZE) {
> +		end = min(start + ZSWAP_MAX_BATCH_SIZE, nr_pages);
> +
> +		ret = zswap_store_pages(&zc, start, end, pool, objcg);

Not a big deal, but I would split loop-ifying zswap_store_pages() and
using bulk slab allocations. Ideally the bulk slab allocation change
would come with numbers for the incremental gain.

> +
> +		if (unlikely(!ret))
>  			goto put_pool;
>  	}
>  
> -- 
> 2.39.5
> 
