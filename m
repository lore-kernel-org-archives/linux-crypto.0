Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370564;
	b=MVl5EpsaIuNJVe3Vey2uCsXogZ93J7ByU9+QypqgaSbHi0zuFzMT7A25i+u2MtpqZQbu
	 UMZE3ycLn+j59XEF7O8CQXfbtr5qUm6hooD7C4nj00o8YJ3iay+RUkxJDutlTOtqVQva3
	 0Omw/m//1bb0Yx4azlkKVknKxBamN47qrWrGq0o5N532psIT98mPxMHz1iMgRTwjk4//i
	 C30wGPuTabOzNhiS8QYhB4u68hUqi9I7AtLJa5sr/Wo2oukJjqB73/5S0nmIzgeGliBwz
	 OEOavo1teLEfVxELmryULWC83hcPNMYoPdkS0AldJj9vb79Z/+JrpJS4SzV7VF2VOVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cT3YqimmrJPPyY5DV5FrSLRih4Tvn8zszBTca1pcStU=;
	b=xE7viAz3d4B4f3cTVdmgJAONvAHMeCrt7HlYbDhRlzxh7jmVJBy5vF3eKaWDTmLY/EfP
	 y1sDA7kfEVATcGy6m9NRanmJ1sVf2I4w158v3d7cuAM8UzIvr2bSBddOvv8j1ICKeQhAs
	 y0PA1np7TEtahxJzrKSRd0t57PuoDrj/zkBMhqFHDzCgzCUlz/8ojxkAJqdDMRd22Ln7f
	 PT8sFBm0mLHxM3Nscm3fKs0cqCRaJ5umk1zLdlYRE/cs8Qy8x7JJOBi1URwyNV08aLBQB
	 xTWfqSlQM9WfMfWlhm2RkWoj/XrnoFE59GX4JBT+sFBhlTSf1zRQOVJiDBVqClOuZ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VMyN/GY9";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8E3606A336
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 11:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C8E3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMyN/GY9
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a2761c69fbso8948302c88.0
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 03:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370563; x=1798975363; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cT3YqimmrJPPyY5DV5FrSLRih4Tvn8zszBTca1pcStU=;
        b=VMyN/GY9ug63GXB4m81jmBGoLwnImCCWDoYvZeEdj4orn8bcpY1X9O8zBUP2+9WFUx
         EHigMVLwcerxcv8oRo8N6rFG8moMFFkmzVmzbDYm5212l8yUUQCsv/s0n4aba2T0bylp
         iFGBX8S2xoOM78cdHOGfHwjlfTbG+Cstnhn/CmhyG2dy8aZzEVCuJbc80ujZNFqNq7vn
         7sulmxi4qL7IkiI4YqvY+YMfSCVXxTXfKi6pVHu2Y8MoGYoM565IDzp1JfeNFIREqMMH
         R6h7wAnPJm9w/ATJidVQ8NpAmyuWjiAJmbqCOnwGzBZCPeufrZUdBnLLv++SM21FSSsf
         gYYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370563; x=1798975363;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cT3YqimmrJPPyY5DV5FrSLRih4Tvn8zszBTca1pcStU=;
        b=Xkgo/kh1kQV8JAl0uC53ZbuKlf2/ZnF6Gz9+ckRkoFNWC6UcXHcGAWOg39C75Kz3E1
         euAb7bPy26pOinABwipd0iIpM7SSeI+wnTqUqzN6zaq5QUKZhoe68xx4kL4ZR2DrhNGk
         Dun+I6B1aiHpuK6lCoift7ntkwTKQwYQtEBDS/rl6ryWaG3YHWFCyQfzxWP/WUgJEgS6
         zQlaWWoSE9TXdMPIHQfybQc8rj3PBVRJ5aYKfoo4rHp87HufoyRCp+ZOygN4ZSMWb0U2
         oFjF96aPGHn14hAZZhzuteuv8HXmL3y8883JAgMdkdeIkrdeLaS2pv5ORGo+paUyomi3
         j85g==
X-Forwarded-Encrypted: i=1; AL+hErEaHTZnpiexTYOr9kvFBEKetO+RqnnjciV0optj5VzzYKFehyL9R3bjJ15kIjNK4e0afQszuLK3rrTiB3I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdx8eEOKXX1A0foliEFrmgQg/tkjzkz45IBn+7dFP4U5Vg/L1K
	cws8r6jTKVaMxT+xvdOk7Hwv+XhIthBctKBPbJ1pRjkTYfTlo39oek+Y
X-Gm-Gg: AZFdTZclBK+kdVplXideTybHnjaPy5cEVwzoUsFDix0xpO6/1BUhILsUsMS2qaVmwIS
	PqEn/4Z+se+JZRVrSCc0D8yaty+jNjeW9SOrO7hntiD0UO0IHleaGe5yO2SOZ98lzw3UKkUgV/U
	4I97+tPbhNfvvDkXIYYezu0q6ZUpjwraBB5dxMYFePVX255XrnPk4/UHZeyUH2LZFHZQCepHYlG
	DjheTfu8j3Hn2BmglTJgAmhfgdQfWniFheQtzV6mkHNVI5tp2GLOplrqGIsXIO2MPGv27bAQ1b2
	NTNzBJIXxzvkC0um8MkNraOych3fdXwtPotDOvSb+WkPNKShtrMXy/qf5eoE98brvo0pLPTxBxH
	58IKVSUOK/Tm4kQSJPaKdRwJS+3jCMU8o8AOP8ZKDjcF4h4S65mCLw1VA6g68yPEj691MKfWQ8l
	DQT/ELo1eDALq14IlQrigfF+7APvIaPTDdb7F0SATWxTs/YFaQJOabOQzo0kSWATBPe+HoXHl+6
	gzjAuZsEEd7M/0JasINrSze0+qJ6HZwdHWzbYZn9Sl38ZWwrrLR4gIKh7ZLR4D7khnuG6rZaKqY
	JU050k13e+AFQFXRA1Jq5YZwhE2hPu65mAJGLslrP2+NQy50YJ5p/OK0d4/35Mg=
X-Received: by 2002:a05:701a:6952:20b0:196:e2d0:129 with SMTP id a92af1059eb24-1c9b28bb8c2mr15636648c88.2.1798370562567;
        Sun, 27 Dec 2026 03:22:42 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:41 -0800 (PST)
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
To: hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	kanchanapsridhar2026@gmail.com,
	linux-kernel@vger.kernel.org
Cc: rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org,
	baohua@kernel.org
Subject: [PATCH v9 03/10] mm: zswap: Store large folios in batches
Date: Sun, 27 Dec 2026 03:22:18 -0800
Message-Id: <20261227112225.32140-4-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Use batching when storing large folios in zswap. A new constant,
ZSWAP_MAX_BATCH_SIZE is defined as 4U to support processing batches of
up to 4 pages at a time while storing large folios. This commit
modifies the "store single page" approach to "store a batch of pages".

zswap_store_page() is replaced with zswap_store_pages(), which processes
a batch of pages with vectorized loops, and allows for batching
optimizations.

Obtain the nid once to use during each batch store of a large folio.

Performance validation with LZ4 on Intel Sapphire Rapids (96 cores):
====================================================================

 ------------------------------------------------------------------
        Kernel Build, allmodconfig, -j 94, LZ4 zswap compressor
                   mTHP enabled: 32k/64k/128k/2048k
 ------------------------------------------------------------------
                                  before           after
 ------------------------------------------------------------------
 real (s)                        1010.40         1035.82
 sys  (s)                       51518.24        53686.77
 user (s)                       35403.20        35630.33
 zswpout                       906990011       925089094
 zswpin                        576299863       594526209
 pgmajfault                    573592856       591823594
 zswpwb                                0               0
 high_events                     6238493         6464675
 mTHP_zswpout:
  32k                            1299684         1302661
  64k                            1008865         1009753
  128k                           1015152         1019156
  2048k                           450040          440404
 2048kB-swpout-fallback           124260          134138
 32k/64k/128k-swpout-fallback          0               0
 mTHP-zswpout-%                   31.91%          30.77%
 ------------------------------------------------------------------

Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 231 ++++++++++++++++++++++++++++++++++-------------------
 1 file changed, 149 insertions(+), 82 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 8b1ec698b894..bea3775e2489 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -85,6 +85,11 @@ static bool zswap_pool_reached_full;
 
 #define ZSWAP_PARAM_UNSET ""
 
+/* Store batch size for large folios. */
+#define ZSWAP_MAX_BATCH_SIZE 4U
+
+static_assert(ZSWAP_MAX_BATCH_SIZE <= U8_MAX);
+
 static int zswap_setup(void);
 
 /* Enable/disable zswap */
@@ -227,7 +232,7 @@ static_assert(MAX_NUMNODES <= S16_MAX);
 
 /*
  * No RCU section is needed around the returned pointer: a stored entry pins
- * its pool via percpu_ref (taken in zswap_store_page()), so the id cannot be
+ * its pool via percpu_ref (taken in zswap_store_pages()), so the id cannot be
  * reused under us.  Callers WARN and handle a NULL from a corrupt pool_idx.
  */
 static struct zswap_pool *zswap_entry_pool(struct zswap_entry *entry)
@@ -761,20 +766,37 @@ void zswap_memcg_offline_cleanup(struct mem_cgroup *memcg)
 **********************************/
 static struct kmem_cache *zswap_entry_cache;
 
-static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp)
+static void zswap_entry_cache_free(struct zswap_entry *entry)
 {
-	struct zswap_entry *entry;
+	kmem_cache_free(zswap_entry_cache, entry);
+}
 
-	entry = kmem_cache_alloc(zswap_entry_cache, gfp);
-	if (!entry)
-		return NULL;
-	zs_handle_init(&entry->handle);
-	return entry;
+static inline void zswap_entries_cache_free_batch(struct zswap_entry **entries, u8 nr_entries)
+{
+	u8 i;
+
+	for (i = 0; i < nr_entries; ++i)
+		kmem_cache_free(zswap_entry_cache, entries[i]);
 }
 
-static void zswap_entry_cache_free(struct zswap_entry *entry)
+static bool zswap_entries_cache_alloc_batch(struct zswap_entry *entries[], u8 nr_pages)
 {
-	kmem_cache_free(zswap_entry_cache, entry);
+	u8 i;
+
+	for (i = 0; i < nr_pages; ++i) {
+		entries[i] = kmem_cache_alloc(zswap_entry_cache, GFP_KERNEL);
+
+		if (unlikely(!entries[i])) {
+			zswap_reject_kmemcache_fail++;
+			zswap_entries_cache_free_batch(entries, i);
+			return false;
+		}
+	}
+
+	for (i = 0; i < nr_pages; ++i)
+		zs_handle_init(&entries[i]->handle);
+
+	return true;
 }
 
 /*
@@ -1531,100 +1553,136 @@ static void shrink_worker(struct work_struct *w)
 * main API
 **********************************/
 
-static bool zswap_store_page(struct folio *folio, long index,
-			     struct obj_cgroup *objcg,
-			     struct zswap_pool *pool)
+/*
+ * Store multiple pages in @folio, starting from the page at index @start up
+ * to the page at index @end-1.
+ */
+static bool zswap_store_pages(struct folio *folio,
+			      unsigned long start,
+			      unsigned long end,
+			      int nid,
+			      struct zswap_pool *pool,
+			      struct obj_cgroup *objcg)
 {
-	swp_entry_t page_swpentry = folio_swap_entry(folio, index);
-	struct zswap_entry *entry, *old;
+	struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
+	u8 i, nr_pages, store_fail_idx = 0;
+	bool ret;
 
-	/* allocate entry */
-	entry = zswap_entry_cache_alloc(GFP_KERNEL);
-	if (!entry) {
-		zswap_reject_kmemcache_fail++;
-		return false;
-	}
+	VM_WARN_ON_ONCE(start >= end || (end - start) > ZSWAP_MAX_BATCH_SIZE);
 
-	if (!zswap_compress(folio, index, entry, pool))
-		goto compress_failed;
+	nr_pages = end - start;
+
+	ret = zswap_entries_cache_alloc_batch(entries, nr_pages);
+	if (unlikely(!ret))
+		return false;
 
 	/*
-	 * Set pool_idx before the xa_store() below publishes the entry, or a
-	 * concurrent reader could resolve a stale pool_idx left by slab reuse
-	 * to an unrelated live pool.
+	 * Co-locate entry initialization as much as possible here to
+	 * minimize potential cache misses.
 	 */
-	entry->pool_idx = pool->idx;
-	entry->nid = folio_nid(folio);
-
-	old = xa_store(swap_zswap_tree(page_swpentry),
-		       swp_offset(page_swpentry),
-		       entry, GFP_KERNEL);
-	if (xa_is_err(old)) {
-		int err = xa_err(old);
+	for (i = 0; i < nr_pages; ++i) {
+		/*
+		 * Set pool_idx before the xa_store() below publishes the entry, or a
+		 * concurrent reader could resolve a stale pool_idx left by slab reuse
+		 * to an unrelated live pool.
+		 */
+		entries[i]->pool_idx = pool->idx;
+		entries[i]->swpentry = folio_swap_entry(folio, start + i);
+		entries[i]->objcg = objcg;
+		entries[i]->referenced = true;
+		entries[i]->nid = nid;
+		INIT_LIST_HEAD(&entries[i]->lru);
+	}
 
-		WARN_ONCE(err != -ENOMEM, "unexpected xarray error: %d\n", err);
-		zswap_reject_alloc_fail++;
-		goto store_failed;
+	for (i = 0; i < nr_pages; ++i) {
+		if (!zswap_compress(folio, start + i, entries[i], pool))
+			goto store_pages_failed;
 	}
 
-	/*
-	 * We may have had an existing entry that became stale when
-	 * the folio was redirtied and now the new version is being
-	 * swapped out. Get rid of the old.
-	 */
-	if (old)
-		zswap_entry_free(old);
+	for (i = 0; i < nr_pages; ++i) {
+		struct zswap_entry *old, *entry = entries[i];
+
+		old = xa_store(swap_zswap_tree(entry->swpentry),
+			       swp_offset(entry->swpentry),
+			       entry, GFP_KERNEL);
+		if (unlikely(xa_is_err(old))) {
+			int err = xa_err(old);
+
+			WARN_ONCE(err != -ENOMEM, "unexpected xarray error: %d\n", err);
+			zswap_reject_alloc_fail++;
+			/*
+			 * Entries up to this point have been stored in the
+			 * xarray. zswap_store() will erase them from the xarray
+			 * and call zswap_entry_free(). Local cleanup in
+			 * 'store_pages_failed' only needs to happen for
+			 * entries from [@i to @nr_pages).
+			 */
+			store_fail_idx = i;
+			goto store_pages_failed;
+		}
 
-	/*
-	 * The entry is successfully compressed and stored in the tree, there is
-	 * no further possibility of failure. Grab refs to the pool and objcg,
-	 * charge zswap memory, and increment zswap_stored_pages.
-	 * The opposite actions will be performed by zswap_entry_free()
-	 * when the entry is removed from the tree.
-	 */
-	zswap_pool_get(pool);
-	if (objcg) {
-		obj_cgroup_get(objcg);
-		obj_cgroup_charge_zswap(objcg, entry->length);
-	}
-	atomic_long_inc(&zswap_stored_pages);
-	if (entry->length == PAGE_SIZE)
-		atomic_long_inc(&zswap_stored_incompressible_pages);
+		/*
+		 * We may have had an existing entry that became stale when
+		 * the folio was redirtied and now the new version is being
+		 * swapped out. Get rid of the old.
+		 */
+		if (unlikely(old))
+			zswap_entry_free(old);
 
-	/*
-	 * We finish initializing the entry while it's already in xarray.
-	 * This is safe because:
-	 *
-	 * 1. Concurrent stores and invalidations are excluded by folio lock.
-	 *
-	 * 2. Writeback is excluded by the entry not being on the LRU yet.
-	 *    The publishing order matters to prevent writeback from seeing
-	 *    an incoherent entry.
-	 */
-	entry->swpentry = page_swpentry;
-	entry->objcg = objcg;
-	entry->referenced = true;
-	INIT_LIST_HEAD(&entry->lru);
-	zswap_lru_add(entry);
+		/*
+		 * The entry is successfully compressed and stored in the tree,
+		 * and further failures will be cleaned up in zswap_store().
+		 * Grab refs to the pool and objcg, charge zswap memory, and
+		 * increment zswap_stored_pages. The opposite actions will be
+		 * performed by zswap_entry_free() when the entry is removed
+		 * from the tree.
+		 */
+		zswap_pool_get(pool);
+		if (objcg) {
+			obj_cgroup_get(objcg);
+			obj_cgroup_charge_zswap(objcg, entry->length);
+		}
+		atomic_long_inc(&zswap_stored_pages);
+		if (entry->length == PAGE_SIZE)
+			atomic_long_inc(&zswap_stored_incompressible_pages);
+
+		/*
+		 * We finish by adding the entry to the LRU while it's already
+		 * in xarray. This is safe because:
+		 *
+		 * 1. Concurrent stores and invalidations are excluded by folio lock.
+		 *
+		 * 2. Writeback is excluded by the entry not being on the LRU yet.
+		 *    The publishing order matters to prevent writeback from seeing
+		 *    an incoherent entry.
+		 */
+		zswap_lru_add(entry);
+	}
 
 	return true;
 
-store_failed:
-	zs_free(pool->zs_pool, &entry->handle);
-compress_failed:
-	zswap_entry_cache_free(entry);
+store_pages_failed:
+	for (i = store_fail_idx; i < nr_pages; ++i) {
+		if (zs_handle_is_allocated(&entries[i]->handle))
+			zs_free(pool->zs_pool, &entries[i]->handle);
+	}
+
+	zswap_entries_cache_free_batch(&entries[store_fail_idx],
+				       nr_pages - store_fail_idx);
+
 	return false;
 }
 
 bool zswap_store(struct folio *folio)
 {
-	long nr_pages = folio_nr_pages(folio);
+	unsigned long nr_pages = folio_nr_pages(folio);
 	swp_entry_t swp = folio->swap;
 	struct obj_cgroup *objcg = NULL;
 	struct mem_cgroup *memcg = NULL;
+	int nid = folio_nid(folio);
+	unsigned long start, end;
 	struct zswap_pool *pool;
 	bool ret = false;
-	long index;
 
 	VM_WARN_ON_ONCE(!folio_test_locked(folio));
 	VM_WARN_ON_ONCE(!folio_test_swapcache(folio));
@@ -1658,8 +1716,17 @@ bool zswap_store(struct folio *folio)
 		mem_cgroup_put(memcg);
 	}
 
-	for (index = 0; index < nr_pages; ++index) {
-		if (!zswap_store_page(folio, index, objcg, pool))
+	/*
+	 * Store the folio in batches of ZSWAP_MAX_BATCH_SIZE. This gives better
+	 * performance than invoking zswap_store_pages() per-page, due to cache
+	 * locality of working set structures.
+	 */
+	for (start = 0; start < nr_pages; start += ZSWAP_MAX_BATCH_SIZE) {
+		end = min(start + ZSWAP_MAX_BATCH_SIZE, nr_pages);
+
+		ret = zswap_store_pages(folio, start, end, nid, pool, objcg);
+
+		if (unlikely(!ret))
 			goto put_pool;
 	}
 
-- 
2.39.5

