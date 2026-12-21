Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835370;
	b=kUst1WsigjEvkv8lo1OZUXEl+A/3UYQ0r/Ctdpn7IEMJOKivmcPv4cRw/davNgl86yzO
	 W8VLtVMkbYiJyHmptQGxXmeYyeZsuYR9S6aXtqWm1LKyw9yeb14zc+iKhyV+cX9m5l4l1
	 DnKdIaD2Mjo6DtfDZ9zPQB8lUHHHosnhb+51FaDHl65PrLGNHHGanOp+rT2u5u33qNu4P
	 FLJG3lKuCBmcD6vaY0JqKAIuAYeEOdvbmmBe3nZpHODWUcRwaHHDCe/vaMPp3+s9+So2C
	 cRrYmS9yTV8sY34NjDyJIP7eP543wggmZ7sIv3HxrCae0G7/40V8gGjtgvhEM/TnlVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=35w2Ig6+XjeJdIYdoagrM/3Famiod0pzyZ0TiiU83jM=;
	b=faInUCKMzUW+CzQpq96IWwfLIuoS2bNH2bUnSlx63Hn1JrwDoIJsPUuF/AONhNANjJOr
	 90z2ccKRi+MFbCeAxOTPC/AtzV01FcIeLd0k6Ss21qc6/i6DkiFT6pDafus4mnjzrIZon
	 Qf9k4GxaEFpqdaOXn+om/KvjRk9lJ/dj+jvbAvuUHCaaE4U/3Ogauz970zucv94dHXXoi
	 2dIRHI0d3qu1dKU8fL5TAFB9M0db4/0RbEF+Jnzox11Sz2OfX8fm1Ekeci/5ayYELEJ9s
	 52Z5mWutR5nY4Dr0rHPqwGyTEc6r3Rdfd0eKsd2S0nQOUBCVInl55bm5ZfWJ8Yp0/8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0HmtH0JV;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B13606A688
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 06:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B13606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0HmtH0JV
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a3a7cb097so7162094eec.0
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 22:42:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835369; x=1798440169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=35w2Ig6+XjeJdIYdoagrM/3Famiod0pzyZ0TiiU83jM=;
        b=0HmtH0JVdQGL4gjXceG4K5uNqUMCn8MForc2Z2UE7yeUINgU8MI6NP2Wvu+tc3AwgE
         V/wtLYb2ufsx9EZd8R4cmrKuCetBRSR2A8+jxunuwTl+R+jo/AqDc2BrXi3SmSAT+kEJ
         spFLGZE9zI7B2wwdqYywDCVSI9JO+10yPopZkesT4fgshPHHdYk7IP+sfDtjfembwNKy
         zvXEqlvQLxEJDn8J2apCde9Vqx9amfraTiFSfsMrcfq7nCWqcd/4k3Ok1YUReJx7IpU/
         9ap0sNCuuRCvJb7guscM9EMiJfIvm50e/TNvouZaNVOrpX+ifdVkwWaMDR2YNU+LhM1T
         CUvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835369; x=1798440169;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=35w2Ig6+XjeJdIYdoagrM/3Famiod0pzyZ0TiiU83jM=;
        b=WM7FBHZtrp4ZayUDWjraPZ8aQoMh2oHOPfd0O/WPVtZTCCwXeeohlHDcW9OJHtFiqS
         nRJHeje3w64Cy29WJIT4cLKmVqzj2oyowocE8YAvF6O7Cj3mRQM20XCfWo58bOwoEsmv
         0QsqZhG/Bm20qf5ktnYorMtP/EfGp8T/NwNL4P7H5g9GoyVhleWuC5wwCFcFW2Xy5OG2
         lXAu0e0eisodw0EAW3hTkXZQ0YGMbWf4HR0pI99OfjE4XZQUodk1IlI50JHz8yHKBfNQ
         M7sY6sm50gG8j55cJW+gGYAg71Bp0DphkOIgc3KL9rFkIQSZSd+VGL/D0hPdQSdpFT41
         HjkQ==
X-Forwarded-Encrypted: i=1; AL+hErH6iEHxvMs8iddVysTKVwjnOEa2ja6PVWq4spVLtp6z4IFuiccAFEqwlCgP1dG2qCh4lwqbjNlTvV3TDFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF44yTs/FcImNuCwN+qKc0phwc0ZRE86ZsyHIh7D8nm011tFcaX
	3LPk2I7TMgcWKExQW7CI9EosuW4EZ7Fd9OD6RVS+Tbclf975ilyIE6ft
X-Gm-Gg: AZFdTZelESz1UNbfl4PhISne/RZF3udIs2432e3XP5TJNhGgRI9/0WX1OIcnwdalowt
	RjAa2gyGFfNQqToNzA1zB9mJDjHJNSjS8AEam90dkbMUPxYgeBrkVL4LTeu/08IKbxk5EQqG8CI
	muWOPGtgNMa8ram+oQ8athWeymSoWgvPEPBvj8Bq0svfJgOgcs7g12agKgl8mULIhwArrMrf+AE
	47yqbuFdfcJwPrkspMMPFqzNqqGEtCwcBC2wY2WWFWChLm05JJ7E057RK5gyYLVUCyky5nbsxne
	GhtC467OWjGhAGIzIN+h8H7LLmeMzF9yJ6UErpPFrhp1mA8BoqK/6e7wrbh9a0KTs8MHW43UYyf
	Hsqb9qwRb1tjByNnciWbmWTZZGb6OhTpRZbRDpLN4OyRLBzvLpt5HKbL26jxEquNyOLfPGwdl0h
	Mysd9PAAT2yarD4uLh4Kp54zar28PivcQsyaJyxoviURlz+aydcK6WfVUt7cWtD35JxFaZe0LLB
	XFgw0yVplqO7qqc89ua51MZYzx9V4ZEFLhmc6db0IASHSg/RtVxqvBxhQjFLmWPck2tAajriLBi
	SJNIBJwF8eRJ4bad930W15SxDs79FrmsE/RmdJW7Xs4jgyBogPMo5RSEKpgL1ko=
X-Received: by 2002:a05:7300:3b05:b0:38a:c3f9:59ee with SMTP id 5a478bee46e88-38ac3f960b3mr2197176eec.23.1797835369363;
        Sun, 20 Dec 2026 22:42:49 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.42.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:42:48 -0800 (PST)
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
Subject: [PATCH v8 03/10] mm: zswap: Store large folios in batches
Date: Sun, 20 Dec 2026 22:42:31 -0800
Message-Id: <20261221064238.7333-4-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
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

Obtain the nid once to use during each batch store of a large folio. To
facilitate this, a "struct zswap_store_context" is introduced to cache
information that doesn't change across batches, and to keep function
parameter lists and stack sizes concise.

Performance validation with ZSTD on Intel Sapphire Rapids:
==========================================================
usemem30 with Silesia dataset at 100% over-commit:
  usemem -w --read-silesia -O -b 5 -s 10 -n 30 6g
  Cgroup memory.high: 90G
  zswap max_pool_percent: 50%
  zswap compressor: ZSTD
  mTHP enabled: 2048kB

 -------------------------------------------------
                    mm-unstable      This patch
 -------------------------------------------------
 Workload metrics (Average across 10 iterations):

 Sys time (sec)      3,737.9983      3,725.2198
 CoV Sys time             0.85%           0.85%
 Throughput (KB/s)       63,311          63,329
 CoV Throughput           0.99%           0.88%
 zswap_store()       2,285.2471      2,271.4653
   aggregate
   latency (sec)
 CoV zswap_store()        0.04%           0.04%
   latency

 zswap_store() latency distribution - PMD folios:
 Average (us)        16,006.664      15,925.824
 p50 (us)            16,883.760      16,801.496
 p95 (us)            20,323.428      20,269.154
 p99 (us)            20,689.746      20,591.615
 Calls                  922,601         922,600

 zswap_store() latency distribution - 4K folios:
 Average (us)            29.383          29.155
 p50 (us)                29.310          29.068
 p95 (us)                31.924          31.695
 p99 (us)                33.835          33.533
 Calls              275,147,524     275,130,861
 -------------------------------------------------

 Note:
   zswap_store() bpftrace latency runs were done separately, so as to
   not allow bpftrace overhead to skew workload level metrics
   (Sys time/Throughput).

 CoV (Variance):
   Coefficient of variation (relative standard deviation) measures
   spread relative to the mean rather than statistical variance.

Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 246 +++++++++++++++++++++++++++++++++++------------------
 1 file changed, 163 insertions(+), 83 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index b3d83b932caa..87613267985b 100644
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
@@ -225,9 +230,17 @@ struct zswap_entry {
 
 static_assert(MAX_NUMNODES <= S16_MAX);
 
+struct zswap_store_context {
+	struct folio *folio;
+	unsigned long folio_start;
+	int nid;
+	u8 nr_pages;
+	struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
+};
+
 /*
  * No RCU section is needed around the returned pointer: a stored entry pins
- * its pool via percpu_ref (taken in zswap_store_page()), so the id cannot be
+ * its pool via percpu_ref (taken in zswap_store_pages()), so the id cannot be
  * reused under us.  Callers WARN and handle a NULL from a corrupt pool_idx.
  */
 static struct zswap_pool *zswap_entry_pool(struct zswap_entry *entry)
@@ -761,20 +774,37 @@ void zswap_memcg_offline_cleanup(struct mem_cgroup *memcg)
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
+static bool zswap_entries_cache_alloc_batch(struct zswap_store_context *zc)
 {
-	kmem_cache_free(zswap_entry_cache, entry);
+	u8 i;
+
+	for (i = 0; i < zc->nr_pages; ++i) {
+		zc->entries[i] = kmem_cache_alloc(zswap_entry_cache, GFP_KERNEL);
+
+		if (unlikely(!zc->entries[i])) {
+			zswap_reject_kmemcache_fail++;
+			zswap_entries_cache_free_batch(zc->entries, i);
+			return false;
+		}
+	}
+
+	for (i = 0; i < zc->nr_pages; ++i)
+		zs_handle_init(&zc->entries[i]->handle);
+
+	return true;
 }
 
 /*
@@ -1531,100 +1561,141 @@ static void shrink_worker(struct work_struct *w)
 * main API
 **********************************/
 
-static bool zswap_store_page(struct folio *folio, long index,
-			     struct obj_cgroup *objcg,
-			     struct zswap_pool *pool)
+/*
+ * Store multiple pages in @zc->folio, starting from the page at index @start up
+ * to the page at index @end-1.
+ */
+static bool zswap_store_pages(struct zswap_store_context *zc,
+			      unsigned long start,
+			      unsigned long end,
+			      struct zswap_pool *pool,
+			      struct obj_cgroup *objcg)
 {
-	swp_entry_t page_swpentry = folio_swap_entry(folio, index);
-	struct zswap_entry *entry, *old;
+	u8 i, store_fail_idx = 0;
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
+	zc->nr_pages = end - start;
+	zc->folio_start = start;
+
+	ret = zswap_entries_cache_alloc_batch(zc);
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
+	for (i = 0; i < zc->nr_pages; ++i) {
+		/*
+		 * Set pool_idx before the xa_store() below publishes the entry, or a
+		 * concurrent reader could resolve a stale pool_idx left by slab reuse
+		 * to an unrelated live pool.
+		 */
+		zc->entries[i]->pool_idx = pool->idx;
+		zc->entries[i]->swpentry = folio_swap_entry(zc->folio,
+							zc->folio_start + i);
+		zc->entries[i]->objcg = objcg;
+		zc->entries[i]->referenced = true;
+		zc->entries[i]->nid = zc->nid;
+		INIT_LIST_HEAD(&zc->entries[i]->lru);
+	}
 
-		WARN_ONCE(err != -ENOMEM, "unexpected xarray error: %d\n", err);
-		zswap_reject_alloc_fail++;
-		goto store_failed;
+	for (i = 0; i < zc->nr_pages; ++i) {
+		if (!zswap_compress(zc->folio, zc->folio_start + i,
+				    zc->entries[i], pool))
+			goto store_pages_failed;
 	}
 
-	/*
-	 * We may have had an existing entry that became stale when
-	 * the folio was redirtied and now the new version is being
-	 * swapped out. Get rid of the old.
-	 */
-	if (old)
-		zswap_entry_free(old);
+	for (i = 0; i < zc->nr_pages; ++i) {
+		struct zswap_entry *old, *entry = zc->entries[i];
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
+		if (unlikely(entry->length == PAGE_SIZE))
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
+	for (i = store_fail_idx; i < zc->nr_pages; ++i) {
+		if (zs_handle_is_allocated(&zc->entries[i]->handle))
+			zs_free(pool->zs_pool, &zc->entries[i]->handle);
+	}
+
+	zswap_entries_cache_free_batch(&zc->entries[store_fail_idx],
+				       zc->nr_pages - store_fail_idx);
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
-	struct zswap_pool *pool;
+	int nid = folio_nid(folio);
 	bool ret = false;
-	long index;
+	struct zswap_pool *pool;
+	unsigned long start, end;
+	struct zswap_store_context zc = {
+		.folio = folio,
+		.nid = nid,
+	};
 
 	VM_WARN_ON_ONCE(!folio_test_locked(folio));
 	VM_WARN_ON_ONCE(!folio_test_swapcache(folio));
@@ -1658,8 +1729,17 @@ bool zswap_store(struct folio *folio)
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
+		ret = zswap_store_pages(&zc, start, end, pool, objcg);
+
+		if (unlikely(!ret))
 			goto put_pool;
 	}
 
-- 
2.39.5

