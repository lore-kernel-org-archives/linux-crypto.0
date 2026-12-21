Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835382;
	b=ujHaU/TYbwa8Iv6BuaXLSyFxR6XNoeQYyPQ84xV2gLGv25xVfRtMnD7D9hSXRcV/fU8W
	 wVv3dhFYuLGC9Kyq1Hz8ba4qjPdZGuSzxQqvO/CCA4iNnqxhKKs5YII7bM+/vSk9FuT22
	 C0EL8FJh//shqTrHU1KoTWmdgnQ190VmupxnG4wruQxzag7yGBlsj9l8NWjV1cM11D3g5
	 NJaBUubgV1+JKYk94Sr+55tnLEK5KcAQ8TiLrjmN+6Yj2+oFj7o5dSButTE3hfoLbXFFF
	 2iAChkgMYBNwPXa/wvvZMZjwAD053FLwJFDyVTNm6o3ld+P2uXcF13oUi+qW/e/GC6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HMARC7pSz7r2LunqWMiA41+mmhoNpp/O/ml3vFHCh8I=;
	b=b1HO08cgrGVmrh8ONMRNQDYjF/nWc/an9MVi7meDEXpMc9tMdd01HKsntvAIjV37nmJh
	 N+giSdzHF20DF8LW7CoafhrIitRjzlPr7YC0GJXIanwDjzLlX4XGxAWSfPKvImMRC3kfD
	 He8afzbolWHRWp9AUgj+8you1JxO13ZoU2ejwLTTJOz8p5b0KXY0TMVDOTuF1Fagtci2V
	 xnn9z8B9QBJyx7eySj81fujSGsX20bjQtt1CoWhFLb3uQf0w0MnHZk1VpllRc8xWTBVzA
	 hDZQbpFFwBsY1QPFx/0NXdeNwibMqEZbyEuaJaRCsG95NEIufwvNjPIHuKdOjaNKUvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IJZMGqEu;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC4DB606A33D
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 06:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC4DB606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IJZMGqEu
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3869f03af6aso3135047eec.1
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 22:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835381; x=1798440181; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HMARC7pSz7r2LunqWMiA41+mmhoNpp/O/ml3vFHCh8I=;
        b=IJZMGqEuIacj+sGR8M4QPVFaDiNmqHXrBodHYmwTJ3hHdwsheWCRXZt6/D3f156VAi
         3WZ1HYd1O25EbVYbPm3anw57hsEycaqO3RP9ei7itr5D4wOgFr8nl/Aklu4MuTL5GNOe
         e6KviUl4033CbLx7gdI+QkB1ReX9m1Sx60Z5inh6kNyxz/VhFXXfL5DqPqmwzRIlu+dr
         qkC5bpGYXldpCyb2/AZd/qlnx7/gcdKkd1WygKhIY0luqGVUxbotkVm1RY3Gfc+gLRRU
         wsxRGo2voTtkrQ1uDp1HRx361P1J+A2agrB9123z3O/LcUMD6NA5tJTbgmKVLfmMHJNw
         WlGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835381; x=1798440181;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HMARC7pSz7r2LunqWMiA41+mmhoNpp/O/ml3vFHCh8I=;
        b=c1EYQWl+w8lGMqvkcCLQ0U0xHIcmyCCSDva37ZFyFDGntsDgARPc4lT3WflVPfE3dp
         a0vb38FAEQWKq6d+dIkofzjBoEsDnpsDg2VbDJGfFfQXE+7LR7mEeGwNLBjHZ0sqlN+r
         in4oL0Aa7KavJGTyETHQ9R/4IqlF05a/YaaVHs2EzL+csSihWnZtBA5OrqwXcf7TXwfM
         wpnCxz/8Rsh/xsr/N48bpFZiXYwigaXpsUH3Vq+41wC8dZeerUStkBQMq5vh3vd/OnoP
         agYGF6vw3F8+uwfp56C/BesetK7uyokQonJ+Ojx4/jDSWXlXW6lWc/y3NAXNHnV27t95
         piSA==
X-Forwarded-Encrypted: i=1; AL+hErFcpy9hRwXXMhldfZuSk5aYVJmYINmqBq6wtvDkrY+/zSgpudC3iU9BdAxfuvzvlYcND4giWm6CVhXU7LE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTSahMhm3dao6GvMA9QobW3Ot70M01tRipCA6Jmf0V19nRVJjR
	HyE7zkRSbxdIY15udkbcHi0EGrb262EMswnNWNXOSCcZ/XNMYZEMhTvu
X-Gm-Gg: AZFdTZc7JYpugRJJf5419WGbwcdk710FgKy+wQKjODh6JxsDWfYPKrgE6hmUWD1KY+p
	gEmFizqnCdjy1VDwgJyzKxR0ykG0hp5JimRn+7x2kQ8I3HNIqhcxGyCEaouOEJaaf2KYyj3KwAy
	JY+uZn2yY8594wJP9Q2xoUhyc4JnrS1n3lbeNm/CNm23s2wVMKA5m98DwyQy7ytza6GBvVc37Je
	Ke67/7YyHm190QA0yCSg3CDyGvJr4zJk2KhUKss+03wAHGtKc+GutCEJjM9LTgMzYFTh6lmOxSL
	2qBDGqEQ7bRA6Ye4/2VKbPUQlehoI+EhoSvUKIYOKiNgLD0cL9DR+lD1XPGr3KXWsHe/Ds+UWZN
	xIqPzNcsL/4mEbGmK22dpZIXFEFkqB/TG1CTc3vxAzkzBk8aG3PEEF9FE3Z6GeQbcmO2A2q83Y2
	16o1ZuPK+pYgsKCTGuKxajUQgFJBW9lMdO60SBAjQrYXoHR62hrb+dzk5HRuOuydbFWQnmL9RPZ
	QmU0YSy1z6zY5bq/adMVg6JudEEjiOpmH0M96DSzYLee8INLk1WURjEtXyhqUZXcO7Cn7QUSJe+
	Dgy9KLMjFFHI2RDUo/Jj+YuvKbZ0DkNE2K4mEb/y2bl9FJS0bgCmtkGz4lFvw08=
X-Received: by 2002:a05:7301:1926:b0:38a:4653:4fd5 with SMTP id 5a478bee46e88-38a9a30abf9mr9591537eec.14.1797835380919;
        Sun, 20 Dec 2026 22:43:00 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:42:50 -0800 (PST)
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
Subject: [PATCH v8 04/10] mm: zswap: Batched objcg charging/referencing and pool referencing
Date: Sun, 20 Dec 2026 22:42:32 -0800
Message-Id: <20261221064238.7333-5-kanchanapsridhar2026@gmail.com>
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

With this patch, zswap_store_pages() does the zswap atomics counter
increments, getting pool references, getting objcg references and objcg
zswap charging at the batch level.

A new obj_cgroup_charge_zswap_many() is added to enable batch charging
of compressed bytes for multiple pages/incompressible pages in order to
accurately update the MEMCG_ZSWAP* counters. As suggested by Sashiko, we
charge whole pages directly and pass only the sub-page remainder to
obj_cgroup_charge() to preserve the per-CPU obj_stock byte cache, which
is u16-bounded on 64KiB base-page kernels.

The xarray zswap "tree" store loop for the batch now does this, which
changes the error handling for batched stores:

1) Calls xa_store() for each batch zswap entry. An error here branches
   to a "store_pages_failed" label that calls xa_erase() for previous
   batch entries stored in the xarray; frees zsmalloc memory allocated
   for the batch and frees all batch entries before it returns false to
   zswap_store(), which in turn will call zswap_invalidate() to clean up
   previous batches for this folio.
2) If xa_store() is successful, the total compressed length bytes along
   with number of incompressible pages for the batch are aggregated in
   local variables.
3) Once all batch entries are successfully stored in the xarray, the
   objcg for zswap is charged, objcg/pool references are incremented and
   the "zswap_stored_pages" & "zswap_stored_incompressible_pages" atomic
   counters are updated for the batch.
4) Finally, all batch entries are added to the LRU once they are in the
   xarray and accounted, to preserve the publishing order.

Performance validation with ZSTD on Intel Sapphire Rapids:
==========================================================
usemem30 with Silesia dataset at 100% over-commit:
  usemem -w --read-silesia -O -b 5 -s 10 -n 30 6g
  Cgroup memory.high: 90G
  zswap max_pool_percent: 50%
  zswap compressor: ZSTD
  mTHP enabled: 2048kB

 -------------------------------------------------
                         before          after
 -------------------------------------------------
 Workload metrics (Average across 10 iterations):

 Sys time (sec)      3,725.2198     3,731.5372
 CoV Sys time             0.85%	         0.63%
 Throughput (KB/s)       63,329	        63,260
 CoV Throughput           0.88%	         0.71%
 zswap_store()       2,271.4653	    2,265.9400
   aggregate
   latency (sec)
 CoV zswap_store()        0.04%	         0.03%
   latency

 zswap_store() latency distribution - PMD folios:
 Average (us)        15,925.824     15,850.314
 p50 (us)            16,801.496     16,713.317
 p95 (us)            20,269.154     20,199.495
 p99 (us)            20,591.615     20,543.885
 Calls                  922,600        922,607

 zswap_store() latency distribution - 4K folios:
 Average (us)            29.155         29.203
 p50 (us)                29.068         29.114
 p95 (us)                31.695         31.709
 p99 (us)                33.533         33.509
 Calls              275,130,861	   275,170,246
 -------------------------------------------------

 Note:
   zswap_store() bpftrace latency runs were done separately, so as to
   not allow bpftrace overhead to skew workload level metrics
   (Sys time/Throughput).

 CoV (Variance):
   Coefficient of variation (relative standard deviation) measures
   spread relative to the mean rather than statistical variance.

Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 include/linux/memcontrol.h | 13 ++++--
 mm/memcontrol.c            | 32 ++++++++++----
 mm/zswap.c                 | 90 ++++++++++++++++++++++----------------
 3 files changed, 86 insertions(+), 49 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 968789451035..de1df6da511f 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1248,6 +1248,11 @@ struct mem_cgroup *mem_cgroup_from_css(struct cgroup_subsys_state *css)
 	return NULL;
 }
 
+static inline void obj_cgroup_get_many(struct obj_cgroup *objcg,
+				       unsigned long nr)
+{
+}
+
 static inline void obj_cgroup_get(struct obj_cgroup *objcg)
 {
 }
@@ -1950,7 +1955,8 @@ static inline void mem_cgroup_calculate_protection_path(struct mem_cgroup *root,
 
 #if defined(CONFIG_MEMCG) && defined(CONFIG_ZSWAP)
 bool obj_cgroup_may_zswap(struct obj_cgroup *objcg);
-void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
+void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t size,
+				  u8 nr_pages, u8 nr_incomp_pages);
 void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
 bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg);
 
@@ -1964,8 +1970,9 @@ static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 {
 	return true;
 }
-static inline void obj_cgroup_charge_zswap(struct obj_cgroup *objcg,
-					   size_t size)
+static inline void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg,
+						size_t size, u8 nr_pages,
+						u8 nr_incomp_pages)
 {
 }
 static inline void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg,
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index f077e59a339f..13bbbaf5b75f 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6348,16 +6348,22 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 }
 
 /**
- * obj_cgroup_charge_zswap - charge compression backend memory
+ * obj_cgroup_charge_zswap_many - bulk charge compression backend memory
+ *                                from compressing a batch of pages.
  * @objcg: the object cgroup
- * @size: size of compressed object
+ * @size: total compressed length of a batch of compressed objects
+ * @nr_pages: # of pages that were compressed to store in zswap
+ * @nr_incomp_pages: # of incompressible pages to store in zswap
  *
  * This forces the charge after obj_cgroup_may_zswap() allowed
  * compression and storage in zswap for this cgroup to go ahead.
  */
-void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
+void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t size,
+				  u8 nr_pages, u8 nr_incomp_pages)
 {
+	unsigned int nr_whole_pages;
 	struct mem_cgroup *memcg;
+	size_t rem;
 
 	if (!cgroup_subsys_on_dfl(memory_cgrp_subsys))
 		return;
@@ -6367,16 +6373,26 @@ void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
 
 	VM_WARN_ON_ONCE(!(current->flags & PF_MEMALLOC));
 
-	/* PF_MEMALLOC context, charging must succeed */
-	if (obj_cgroup_charge(objcg, GFP_KERNEL, size))
+	/*
+	 * PF_MEMALLOC context, charging must succeed. Charge whole pages
+	 * directly and pass only the sub-page remainder to obj_cgroup_charge()
+	 * to preserve the per-CPU obj_stock byte cache (which is u16-bounded
+	 * on 64KiB base-page kernels).
+	 */
+	nr_whole_pages = size >> PAGE_SHIFT;
+	rem = size & (PAGE_SIZE - 1);
+	if (nr_whole_pages &&
+	    obj_cgroup_charge_pages(objcg, GFP_KERNEL, nr_whole_pages))
+		VM_WARN_ON_ONCE(1);
+	if (rem && obj_cgroup_charge(objcg, GFP_KERNEL, rem))
 		VM_WARN_ON_ONCE(1);
 
 	rcu_read_lock();
 	memcg = obj_cgroup_memcg(objcg);
 	mod_memcg_state(memcg, MEMCG_ZSWAP_B, size);
-	mod_memcg_state(memcg, MEMCG_ZSWAPPED, 1);
-	if (size == PAGE_SIZE)
-		mod_memcg_state(memcg, MEMCG_ZSWAP_INCOMP, 1);
+	mod_memcg_state(memcg, MEMCG_ZSWAPPED, nr_pages);
+	if (nr_incomp_pages)
+		mod_memcg_state(memcg, MEMCG_ZSWAP_INCOMP, nr_incomp_pages);
 	rcu_read_unlock();
 }
 
diff --git a/mm/zswap.c b/mm/zswap.c
index 87613267985b..e16a1dec7c1b 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -481,12 +481,12 @@ static int __must_check zswap_pool_tryget(struct zswap_pool *pool)
 }
 
 /* The caller must already have a reference. */
-static void zswap_pool_get(struct zswap_pool *pool)
+static inline void zswap_pool_get_many(struct zswap_pool *pool, u8 nr)
 {
-	percpu_ref_get(&pool->ref);
+	percpu_ref_get_many(&pool->ref, nr);
 }
 
-static void zswap_pool_put(struct zswap_pool *pool)
+static inline void zswap_pool_put(struct zswap_pool *pool)
 {
 	percpu_ref_put(&pool->ref);
 }
@@ -1571,7 +1571,8 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 			      struct zswap_pool *pool,
 			      struct obj_cgroup *objcg)
 {
-	u8 i, store_fail_idx = 0;
+	u8 i, store_fail_idx = 0, nr_incomp = 0;
+	size_t total_batch_comp_length = 0;
 	bool ret;
 
 	VM_WARN_ON_ONCE(start >= end || (end - start) > ZSWAP_MAX_BATCH_SIZE);
@@ -1621,10 +1622,8 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 			zswap_reject_alloc_fail++;
 			/*
 			 * Entries up to this point have been stored in the
-			 * xarray. zswap_store() will erase them from the xarray
-			 * and call zswap_entry_free(). Local cleanup in
-			 * 'store_pages_failed' only needs to happen for
-			 * entries from [@i to @nr_pages).
+			 * xarray. Local cleanup in 'store_pages_failed' needs
+			 * to unwind entries from [0 to @store_fail_idx).
 			 */
 			store_fail_idx = i;
 			goto store_pages_failed;
@@ -1638,47 +1637,62 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 		if (unlikely(old))
 			zswap_entry_free(old);
 
-		/*
-		 * The entry is successfully compressed and stored in the tree,
-		 * and further failures will be cleaned up in zswap_store().
-		 * Grab refs to the pool and objcg, charge zswap memory, and
-		 * increment zswap_stored_pages. The opposite actions will be
-		 * performed by zswap_entry_free() when the entry is removed
-		 * from the tree.
-		 */
-		zswap_pool_get(pool);
-		if (objcg) {
-			obj_cgroup_get(objcg);
-			obj_cgroup_charge_zswap(objcg, entry->length);
-		}
-		atomic_long_inc(&zswap_stored_pages);
+		total_batch_comp_length += entry->length;
+
 		if (unlikely(entry->length == PAGE_SIZE))
-			atomic_long_inc(&zswap_stored_incompressible_pages);
+			++nr_incomp;
+	}
 
-		/*
-		 * We finish by adding the entry to the LRU while it's already
-		 * in xarray. This is safe because:
-		 *
-		 * 1. Concurrent stores and invalidations are excluded by folio lock.
-		 *
-		 * 2. Writeback is excluded by the entry not being on the LRU yet.
-		 *    The publishing order matters to prevent writeback from seeing
-		 *    an incoherent entry.
-		 */
-		zswap_lru_add(entry);
+	/*
+	 * Each batch entry is successfully compressed and stored in the tree,
+	 * and further failures will be cleaned up in zswap_store().
+	 * Next, we do bulk accounting for the batch: grab refs to the pool and
+	 * objcg, charge zswap memory, increment zswap_stored_pages and
+	 * zswap_stored_incompressible_pages. The opposite actions will be
+	 * performed by zswap_entry_free() when the entry is removed from the
+	 * tree.
+	 */
+	zswap_pool_get_many(pool, zc->nr_pages);
+	if (objcg) {
+		obj_cgroup_get_many(objcg, zc->nr_pages);
+		obj_cgroup_charge_zswap_many(objcg, total_batch_comp_length,
+					     zc->nr_pages, nr_incomp);
 	}
+	atomic_long_add(zc->nr_pages, &zswap_stored_pages);
+	if (unlikely(nr_incomp))
+		atomic_long_add(nr_incomp, &zswap_stored_incompressible_pages);
+
+	/*
+	 * We finish by adding all batch entries to the LRU once they are in
+	 * the xarray and accounted. This is safe because:
+	 *
+	 * 1. Concurrent stores and invalidations are excluded by folio lock.
+	 *
+	 * 2. Writeback is excluded by the entry not being on the LRU yet.
+	 *    The publishing order matters to prevent writeback from seeing
+	 *    an incoherent entry.
+	 */
+	for (i = 0; i < zc->nr_pages; ++i)
+		zswap_lru_add(zc->entries[i]);
 
 	return true;
 
 store_pages_failed:
-	for (i = store_fail_idx; i < zc->nr_pages; ++i) {
+	/*
+	 * We only cleanup the current batch here. The cleanup of other
+	 * batches in the folio is deferred to zswap_store().
+	 */
+	for (i = 0; i < store_fail_idx; ++i) {
+		xa_erase(swap_zswap_tree(zc->entries[i]->swpentry),
+			 swp_offset(zc->entries[i]->swpentry));
+	}
+
+	for (i = 0; i < zc->nr_pages; ++i) {
 		if (zs_handle_is_allocated(&zc->entries[i]->handle))
 			zs_free(pool->zs_pool, &zc->entries[i]->handle);
 	}
 
-	zswap_entries_cache_free_batch(&zc->entries[store_fail_idx],
-				       zc->nr_pages - store_fail_idx);
-
+	zswap_entries_cache_free_batch(zc->entries, zc->nr_pages);
 	return false;
 }
 
-- 
2.39.5

