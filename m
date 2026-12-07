Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668967;
	b=ACtC2AkHplw8JRKEfQZ6erDBPC91kLYZrJOuzQKInZS7NxWqHcp8LpEEz4zVOJJkq4EE
	 53ismDbKYbjeDWRWX6+0SLxQ7yRU+lAQcSdqcFp5uDILrwsxSGEOyG2w9FOZjYzKRfZCj
	 kEek3wz2IU7NRoy45AojdOz8xI1usRtWZi0ppC5WrWJDIHkT4K9RhokLz4SKJ7A4zoSOX
	 0XQ+wEmFjeJollwAQv3o1PqbYa9nTf1s2BNRtGZORzUWwJ///1MlDkQguTOydMY5PXnRX
	 QrioxcFs4n60wR7MFLk6KV4rRayDN/GYCaxwqpdvuZYiEUVkGT9AnBy86I61WC19A/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668967;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FRHjYijXQjRSSPR/k18hg2QS7pJPQBisJMuuI3z7WXc=;
	b=qktRZ7GWZKwZVHjfWxijRtz/4y9xD5K/CjFK3as/bK+y2RgTQVUhjw5Hvg7TTcQjZ5j1
	 /r/ZUqcrheEGpg2Z1HINub1aWgVF/XeQ9QK7NXMJVjU4GGCASBz+3CW0GabQ/eMKTg6s6
	 9Pckp9Irku27rXWthDXaYMdzA9m/1QzvChHRJB5HeJPvFWsw0qnh/CT0O58YFJwkbbyBP
	 31sMMvRkH2pMW9ChZGaRfwDOLka6MPGtt7guvKW7GoBgSWorJakPBUrUuh+4XIXliYn93
	 j8guXsPp+R2k8BQYkO7Fdsn0oc9ENCRgHZVdJohKGpBKlrc3zG77GJUjYLNpyUFChtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P66nSaeH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09D4606A31D;
	Mon,  7 Dec 2026 18:42:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P66nSaeH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1FB61F00936;
	Mon,  7 Dec 2026 18:42:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668967;
	bh=FRHjYijXQjRSSPR/k18hg2QS7pJPQBisJMuuI3z7WXc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=P66nSaeHjjwBOCQ1QUG+e3Kr39YGlEuhqDK16ukvDDfB0DiGXQbj4Qo6BilM8ceSC
	 hgxiy7SXrIJFF/aoBIPJKtlEo0GVTLjYwg+Y0G2S/buVnzSPf7aR1WL0cXM/pmcTA8
	 rFlTQD6uj3BsS/jmsrnuxyAnyFSxeYyAYaWYloBwHqJhkc1TsQtEZDjNo1QLIctVaY
	 Hah3fqCxbSWS/zAbDHlqR/jdRgyMDLniiLXYsTt6wU+ORuXXgl0fmZ7mgzM9raVLoB
	 zDIgDAzJ+n2Z6hIJE8qXtkSMTVE8uF2SFgPxI8jiscZJ33VPAzzhaBwuIW38vg8cZT
	 2MbpiZn2k0Vug==
Date: Mon, 7 Dec 2026 18:42:45 +0000
From: Yosry Ahmed <yosry@kernel.org>
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
Subject: Re: [PATCH v5 6/9] mm: zswap: Obtain folio's wb_enabled status once
 in zswap_store().
Message-ID: <axb9yK62wSqItol1@google.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-7-kanchanapsridhar2026@gmail.com>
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
In-Reply-To: <20261201053711.8090-7-kanchanapsridhar2026@gmail.com>

On Mon, Nov 30, 2026 at 09:37:08PM -0800, Kanchana P. Sridhar wrote:
> Instead of querying mem_cgroup_zswap_writeback_enabled() in each call to
> zswap_compress() for large folios, obtain the folio memcg's writeback
> enabled status once in zswap_store(), and pass it to zswap_store_page(),
> which passes it to zswap_compress(), thus eliminating redundant
> computes.
> 
> Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
> ---
>  mm/zswap.c | 21 ++++++++++++---------
>  1 file changed, 12 insertions(+), 9 deletions(-)
> 
> diff --git a/mm/zswap.c b/mm/zswap.c
> index cdca497ef8db..c0c00696599b 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -890,7 +890,8 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
>  }
>  
>  static bool zswap_compress(struct folio *folio, long index,
> -			   struct zswap_entry *entry, struct zswap_pool *pool)
> +			   struct zswap_entry *entry, struct zswap_pool *pool,
> +			   bool wb_enabled)
>  {
>  	struct zswap_comp_ctx *comp_ctx;
>  	struct scatterlist input, output;
> @@ -942,12 +943,8 @@ static bool zswap_compress(struct folio *folio, long index,
>  	 * to the active LRU list in the case.
>  	 */
>  	if (comp_ret) {
> -		rcu_read_lock();
> -		if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
> -			rcu_read_unlock();
> +		if (!wb_enabled)
>  			goto unlock;
> -		}
> -		rcu_read_unlock();
>  		comp_ret = 0;
>  		dlen = PAGE_SIZE;
>  		dst = kmap_local_folio(folio, index * PAGE_SIZE);
> @@ -1532,7 +1529,8 @@ static void shrink_worker(struct work_struct *w)
>  
>  static bool zswap_store_page(struct folio *folio, long index,
>  			     struct obj_cgroup *objcg,
> -			     struct zswap_pool *pool)
> +			     struct zswap_pool *pool,
> +			     bool wb_enabled)
>  {
>  	swp_entry_t page_swpentry = folio_swap_entry(folio, index);
>  	struct zswap_entry *entry, *old;
> @@ -1545,7 +1543,7 @@ static bool zswap_store_page(struct folio *folio, long index,
>  		return false;
>  	}
>  
> -	if (!zswap_compress(folio, index, entry, pool))
> +	if (!zswap_compress(folio, index, entry, pool, wb_enabled))
>  		goto compress_failed;
>  
>  	/*
> @@ -1624,6 +1622,7 @@ bool zswap_store(struct folio *folio)
>  	struct mem_cgroup *memcg = NULL;
>  	struct zswap_pool *pool;
>  	bool ret = false;
> +	bool wb_enabled;
>  	long index;
>  
>  	VM_WARN_ON_ONCE(!folio_test_locked(folio));
> @@ -1658,8 +1657,12 @@ bool zswap_store(struct folio *folio)
>  		mem_cgroup_put(memcg);
>  	}
>  
> +	rcu_read_lock();
> +	wb_enabled = mem_cgroup_zswap_writeback_enabled(folio_memcg(folio));
> +	rcu_read_unlock();

All these RCU lock-unlocks are annoying. We should add a helper that
takes in a folio. Can you slot this before this patch (untested):

(Separate note, I don't like mem_cgroup_zswap_writeback_enabled() or
folio_mem_cgroup_zswap_writeback_enabled(), these names are too long,
but that's a fight for another day)

diff --git a/mm/page_io.c b/mm/page_io.c
index c6824fcd483e0..d3bb5489da627 100644
--- a/mm/page_io.c
+++ b/mm/page_io.c
@@ -240,13 +240,10 @@ int swap_writeout(struct swap_io_ctx *ctx, struct folio *folio)
                goto out_unlock;
        }


-       rcu_read_lock();
-       if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
-               rcu_read_unlock();
+       if (!folio_mem_cgroup_zswap_writeback_enabled(folio)) {
                folio_mark_dirty(folio);
                return AOP_WRITEPAGE_ACTIVATE;
        }
-       rcu_read_unlock();

        __swap_writeout(ctx, folio);
        return 0;
diff --git a/mm/zswap.c b/mm/zswap.c
index ae19e301fced7..3c3fbb533fa30 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -898,13 +898,10 @@ static bool zswap_compress(struct folio *folio, long index,
         * to the active LRU list in the case.
         */
        if (comp_ret || !dlen || dlen >= PAGE_SIZE) {
-               rcu_read_lock();
-               if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
-                       rcu_read_unlock();
+               if (!folio_mem_cgroup_zswap_writeback_enabled(folio)) {
                        comp_ret = comp_ret ? comp_ret : -EINVAL;
                        goto unlock;
                }
-               rcu_read_unlock();
                comp_ret = 0;
                dlen = PAGE_SIZE;
                dst = kmap_local_folio(folio, index * PAGE_SIZE);
@@ -1207,7 +1204,7 @@ static unsigned long zswap_shrinker_scan(struct shrinker *shrinker,
        bool encountered_page_in_swapcache = false;

        if (!zswap_shrinker_enabled ||
-                       !mem_cgroup_zswap_writeback_enabled(sc->memcg)) {
+           !mem_cgroup_zswap_writeback_enabled(sc->memcg)) {
                sc->nr_scanned = 0;
                return SHRINK_STOP;
        }
