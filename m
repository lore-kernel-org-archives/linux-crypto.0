Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370565;
	b=km/ZkWjnAs01W+zIZYRQRjvqOceQvecmMSjGNM5kxDgZU3uVj5mTSlVJnxw2P1Opd087
	 V/LbZAytjFWiC7q4hkuJU4Z1Z9skqVYcs9oB62RbizxSSRrJ/4Su3sxxjjFo0OdE0IRws
	 mQKZmzDqU5BsOlArxrb8006NfhbsAtap3HH/1bUrRh6SSTpa7RDsqtFFPS/JlN9Q35rGO
	 zPuxkqhntpzpAq0ldLCuYb9dfjVr1PyYf0slpH+1sXwbLHjjpaRKr7zrYFiD/fh7L2XY8
	 k3nrqTVK65J1pi4b6Vben2GaIc1DpVRI0n3Gq/3jtJXVO595dNdnBAKbnqo9fzeeQww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q7o4h0IxJJpHj28irHyODJzhOBhbV68AmBZdNhm49BQ=;
	b=sQzxE1Sc+281noX/RJyTicy8KdN7iOxM6IgsHpga+dhCGEVD8shvspKuUYuNjb0dV6Wt
	 XUI0DhSAioA5zzac1E3CWvPQVQbqn1uFM9f73yqt0otOHeqdAtGJjpswqez/GTd5hAKUv
	 5v9p+Wc77bSPA2acpSJJtG3UCMVFlGQZf8PrgghsYkf3cen0DfVYHvh6MuS9VVy55a3AA
	 j8fMHyrX5EDzauyOd9kPOCJ1f/g+s6uoJIle+OJQwVpXBs3HTNV78nFpkaf9CDOGlDDc/
	 SP13Hqr29yHYwEeS93ZWYLDIlTaCwSalolG20xYGia0Ro/UORXbbZrdtTBamznnf69g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhKorWbk;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED621606A337
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 11:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED621606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhKorWbk
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6395940c88.1
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 03:22:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370564; x=1798975364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q7o4h0IxJJpHj28irHyODJzhOBhbV68AmBZdNhm49BQ=;
        b=hhKorWbkAvzY3gaaA97CR/hBH+H2xxmLxdY7ovY5kPdKiTzWb9wS0gmxdV+1bBknEW
         LrGYua/q51M79z1onHw1uEesBRrK3pvVMgvVeFQjmPm+DXd8azmaewJLc0SusT8R6kHo
         36mKg/j2ZjmJQFmMceMF6QDfux5pEPyTpVS0hIefWa33sZjyqRWtd70n+xblgcXnly1+
         9n5TiyV8/BGyuG7jjSeKtfvYHNZdDMlsgxSARaplLpKycIlh50/AuhwkUmGmaQD68xL6
         rf++9QorKRiE7Lox0UV3Y5QWYE/5/wYo7OTRP8WuMdKiCiIxOjAzHHWFt4thB1MTyr2l
         fHbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370564; x=1798975364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q7o4h0IxJJpHj28irHyODJzhOBhbV68AmBZdNhm49BQ=;
        b=Rd2t720ai93pIij4uEKrq/Spc/jTJdHa66aeti94ata42SAIhtkfWp5pZZgUvsaPt5
         j184P1ycq5Ywm48WmgsWIfxQB6AuhFsjD4wxg+m0Egqrpy7faDgev8smn53HtMWTUNac
         tN8T2ZzhL9f8k63JYXdK1QDW21BZx60moWoU5HLxTGWTH76JXKns4UQfjf98yg6ux081
         aTUs9VDYiOn2z9OUz2mJDIN3VTMaEO0YIAdh+G+/gybPcU8jlwE0lt5FvvcSXK3kjFDM
         KeTl2X2EVl4rB5OQdneydG2t647P1kdreUBNkHWD3vi3c3Lt1l1451NGxQy5X00d/+nL
         GkQw==
X-Forwarded-Encrypted: i=1; AL+hErFduR0sXeLhhlJbArGQWWfodTCWaMbfBXSKLASlpX0nR4uo2zSwQRHVhDZiSWjijiHkRfIIVNYrYnBJsj4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQRsBB8Q27ISyAdqLd93B79gsXsk48sqVbmegYfjcH1sKWh7/A
	N+nSepjpNlJn4V+lO9Xe5mq95NeVvanS35W9jIf6S8TF8aKKak1fpiGx
X-Gm-Gg: AZFdTZfdc6EaozC9VPNB35TZte28mVd3L0S1Y9iD1GB+K2GKOBkDdlS1n4kBTr4oakl
	imY5aQ2hd6JBxvJzS/57XGk0x5kNMHLtZXSriBkEiB/C6Jd3ZjLza3cTcAhmC2Wk566L4EbeXQ9
	lkdh6lfAafLBvtax3hRPuH0CKOVCurFGdgKggwUOR0WmJ0Y4KV3IyYXskf3/d6uXgmIBej5WZJE
	DXzRntVx/2NnA2um836fyBLyWdc4YFcxuhWhh8qajLZXSqnHQ7Fw6Fp3Vh3V8dVdok/skqUn3ao
	2ofPNrZiY68NCQG+nkjCumQT648kzQtTLM2BnX5pMGdfPe5hNzDSUdArbbfUqHTLin7wuav0/Gf
	6cr4vJlMC5J8++GM8trDjOW44RJAz9r7UbQJ19xszujJJFvMfrXVR1lVmWsuxYlU9kWpc4kkSjl
	jJEW1U5LlpT5sRBbMfxS9RQyJ0y2olZcEoqZKAih47PaIQoGKjmtBlVJlvuC85Lx+Gyih/vSU2N
	Q17xue8cAAf5pGOaX49XdbdgjKsTleTPXOwtRL44BXBUpJ1M8puoYO1vm8kkzULeW70EmRQgR4g
	V1fJ6ayGMSVnCe4E7bwvRXz/qly2odVJcmy0ACbLDzyPSP8XFORkpTmgbVc1dcY=
X-Received: by 2002:a05:7022:b059:10b0:1b6:2e5c:5464 with SMTP id a92af1059eb24-1c9b731bbcfmr16660959c88.18.1798370563982;
        Sun, 27 Dec 2026 03:22:43 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:43 -0800 (PST)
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
Subject: [PATCH v9 04/10] mm: zswap: Batched objcg charging/referencing and pool referencing
Date: Sun, 27 Dec 2026 03:22:19 -0800
Message-Id: <20261227112225.32140-5-kanchanapsridhar2026@gmail.com>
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

With this patch, zswap_store_pages() does the zswap atomics counter
increments, getting pool references, getting objcg references and objcg
zswap charging at the batch level.

A new obj_cgroup_charge_zswap_many() is added to enable batch charging
of compressed bytes for multiple pages/incompressible pages in order to
accurately update the MEMCG_ZSWAP* counters. The size of struct
obj_stock_pcp is preserved for 64KiB base page kernels. To address the
issue flagged by Sashiko with a batch of 4 (ZSWAP_MAX_BATCH_SIZE) pages
exceeding all the uint16_t stock nr_bytes[] entries on 64KiB kernels,
per Yosry's suggestion, a U16_MAX guard is added within
obj_cgroup_charge() to skip the obj_stock lookup if the size being
charged exceeds what stock->nr_bytes[] can hold.

The zswap xarray "tree" store loop for the batch now does this, which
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

Performance validation with LZ4 on Intel Sapphire Rapids (96 cores):
====================================================================

 ------------------------------------------------------------------
        Kernel Build, allmodconfig, -j 94, LZ4 zswap compressor
                   mTHP enabled: 32k/64k/128k/2048k
 ------------------------------------------------------------------
                                  before           after
 ------------------------------------------------------------------
 real (s)                        1035.82         1007.25
 sys  (s)                       53686.77        51035.26
 user (s)                       35630.33        35599.85
 zswpout                       925089094       906676795
 zswpin                        594526209       576897700
 pgmajfault                    591823594       574281084
 zswpwb                                0               0
 high_events                     6464675         6296797
 mTHP_zswpout:
  32k                            1302661         1305489
  64k                            1009753         1012318
  128k                           1019156         1022938
  2048k                           440404          434497
 2048kB-swpout-fallback           134138          135710
 32k/64k/128k-swpout-fallback          0               0
 mTHP-zswpout-%                   30.77%          31.08%
 ------------------------------------------------------------------

Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 include/linux/memcontrol.h | 15 +++++--
 mm/memcontrol.c            | 29 +++++++++---
 mm/zswap.c                 | 90 ++++++++++++++++++++++----------------
 3 files changed, 86 insertions(+), 48 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index caef9f40cdeb..9d8eeb65cca6 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1266,6 +1266,11 @@ struct mem_cgroup *mem_cgroup_from_css(struct cgroup_subsys_state *css)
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
@@ -1968,7 +1973,9 @@ static inline void mem_cgroup_calculate_protection_path(struct mem_cgroup *root,
 
 #if defined(CONFIG_MEMCG) && defined(CONFIG_ZSWAP)
 bool obj_cgroup_may_zswap(struct obj_cgroup *objcg);
-void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
+void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t size,
+				  unsigned int nr_pages,
+				  unsigned int nr_incomp_pages);
 void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
 bool memcg_zswap_writeback_enabled(const struct mem_cgroup *memcg);
 
@@ -1982,8 +1989,10 @@ static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 {
 	return true;
 }
-static inline void obj_cgroup_charge_zswap(struct obj_cgroup *objcg,
-					   size_t size)
+static inline void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg,
+						size_t size,
+						unsigned int nr_pages,
+						unsigned int nr_incomp_pages)
 {
 }
 static inline void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg,
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index d2f747b0c561..15d85645647f 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2157,6 +2157,12 @@ struct obj_stock_pcp {
 	uint8_t drain_idx;
 };
 
+#if PAGE_SHIFT > 16
+#define OBJ_STOCK_MAX_BYTES UINT_MAX
+#else
+#define OBJ_STOCK_MAX_BYTES U16_MAX
+#endif
+
 static DEFINE_PER_CPU_ALIGNED(struct obj_stock_pcp, obj_stock) = {
 	.lock = INIT_LOCAL_TRYLOCK(lock),
 	.index = -1,
@@ -3691,7 +3697,12 @@ int obj_cgroup_charge(struct obj_cgroup *objcg, gfp_t gfp, size_t size)
 	size_t remainder;
 	int ret;
 
-	if (likely(consume_obj_stock(objcg, size)))
+	/*
+	 * Skip obj_stock lookup if @size exceeds what stock->nr_bytes[] can
+	 * hold; this avoids a guaranteed miss and prevents size_t truncation.
+	 */
+	if (likely(size <= OBJ_STOCK_MAX_BYTES &&
+		   consume_obj_stock(objcg, size)))
 		return 0;
 
 	/*
@@ -6369,14 +6380,18 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 }
 
 /**
- * obj_cgroup_charge_zswap - charge compression backend memory
+ * obj_cgroup_charge_zswap_many - bulk charge compression backend memory
  * @objcg: the object cgroup
- * @size: size of compressed object
+ * @size: total compressed length of a batch of compressed objects
+ * @nr_pages: number of pages stored in zswap
+ * @nr_incomp_pages: number of incompressible pages stored in zswap
  *
  * This forces the charge after obj_cgroup_may_zswap() allowed
  * compression and storage in zswap for this cgroup to go ahead.
  */
-void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
+void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t size,
+				  unsigned int nr_pages,
+				  unsigned int nr_incomp_pages)
 {
 	struct mem_cgroup *memcg;
 
@@ -6395,9 +6410,9 @@ void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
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
index bea3775e2489..aa4550207441 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -473,12 +473,12 @@ static int __must_check zswap_pool_tryget(struct zswap_pool *pool)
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
@@ -1565,7 +1565,8 @@ static bool zswap_store_pages(struct folio *folio,
 			      struct obj_cgroup *objcg)
 {
 	struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
-	u8 i, nr_pages, store_fail_idx = 0;
+	u8 i, nr_pages, store_fail_idx = 0, nr_incomp = 0;
+	size_t total_batch_comp_length = 0;
 	bool ret;
 
 	VM_WARN_ON_ONCE(start >= end || (end - start) > ZSWAP_MAX_BATCH_SIZE);
@@ -1612,10 +1613,8 @@ static bool zswap_store_pages(struct folio *folio,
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
@@ -1629,47 +1628,62 @@ static bool zswap_store_pages(struct folio *folio,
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
 		if (entry->length == PAGE_SIZE)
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
+	zswap_pool_get_many(pool, nr_pages);
+	if (objcg) {
+		obj_cgroup_get_many(objcg, nr_pages);
+		obj_cgroup_charge_zswap_many(objcg, total_batch_comp_length,
+					     nr_pages, nr_incomp);
 	}
+	atomic_long_add(nr_pages, &zswap_stored_pages);
+	if (nr_incomp)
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
+	for (i = 0; i < nr_pages; ++i)
+		zswap_lru_add(entries[i]);
 
 	return true;
 
 store_pages_failed:
-	for (i = store_fail_idx; i < nr_pages; ++i) {
+	/*
+	 * We only cleanup the current batch here. The cleanup of other
+	 * batches in the folio is deferred to zswap_store().
+	 */
+	for (i = 0; i < store_fail_idx; ++i) {
+		xa_erase(swap_zswap_tree(entries[i]->swpentry),
+			 swp_offset(entries[i]->swpentry));
+	}
+
+	for (i = 0; i < nr_pages; ++i) {
 		if (zs_handle_is_allocated(&entries[i]->handle))
 			zs_free(pool->zs_pool, &entries[i]->handle);
 	}
 
-	zswap_entries_cache_free_batch(&entries[store_fail_idx],
-				       nr_pages - store_fail_idx);
-
+	zswap_entries_cache_free_batch(entries, nr_pages);
 	return false;
 }
 
-- 
2.39.5

