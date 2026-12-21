Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835384;
	b=kKxrSFlnajo8GWttVqQr2SdWawqB1vh+idZHiDCdvpdwVfF4A3+c+/cG0YTvjyIdvI+q
	 2F1Z5ZT0aOB+GAR4nS+NfYqicJNn6j2AevvJp17KEx9t5CvvQ0iPeKxh/PBmXJPMA7gwj
	 O0EYF6+eyrgcLUZYJmsjIyw/gnU6EE46U5Ww7C6BVI8I1KhYzxaMmJv0yjEg45DeV1wt9
	 5uw8cuFO/SrY76sQk+iwTAqqqtZlGsaJzhB2RWi0+tluUud/+sDofl3mabjoByfKOzUYd
	 9PZcPjPM+1f55YxIcxpoxKC8f7uUcag0jJqi54mNlU17ocjFZKlfBbDSxdm8eOIvb0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4OGLLSoFgOixMo/H+NbcdTqgdRH7AAGKXAYuOuAXIug=;
	b=Kc/CHFV6l2nGBU7VLT8u4/mdGNkWglr/dFlSp6f5VG7kkGROwCvctGjW4XOK78SVVTo0
	 C2B3E/xSZ6uVdn0rDDX4jJOhMChNcTt0rFIgLzj9l4DTQAilXlJHYuBJp3eRyA13rkEGn
	 TL1t+OM8ffFqIBnWl7JKPRMMDsayZzSzL5zeUmQtXxyVf5SR7/8usWAGP41z80LJ5dSe2
	 yCgd2tzPSmSrbHC4OI0c/7JtG/RaHJuq/K32IsAaBQnbU2jxKrWAarJx1iU/4TT8lXzbZ
	 QoRBfukk5JdJoNV4uX6RBlD5ISr/7LYM/bebEhVmL9Ob2M0QpPbRe81/9m9cO5rDFxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xzBn4l4u;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D0D1606A333
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 06:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D0D1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xzBn4l4u
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso1931995eec.1
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 22:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835382; x=1798440182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4OGLLSoFgOixMo/H+NbcdTqgdRH7AAGKXAYuOuAXIug=;
        b=xzBn4l4uq5H+7RXmHSuGyaPZJKpZGTMeZ7WaOwBvhhAKTw2kn4j5qIJf/6Lbzdr+3i
         nl4ZgHS32JYo3+d6GTNmfoQOdulFsven+Bbkun1st2lbnBGygzUhmVX1Gn4aXYGWVHiL
         6HwcTHdxZcnyBfuhVJzAx8iQXjYOH3y/Lc9lsH/SN6Y7TYADdHB+GByInrIg7jfAUCla
         zrDkB/zggU+aQveCcDsXmRVSUX9r2xTMU9j/N1Yo/tUolhn7CujmttBH2h1j5gQLYwgN
         wVwgLgghvHl5x9qaJz1O0aNQNZJnVE2NYeN2ba2RzmshaCasUisk0ieXm6QK3hEnH/0D
         jyTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835382; x=1798440182;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4OGLLSoFgOixMo/H+NbcdTqgdRH7AAGKXAYuOuAXIug=;
        b=2hEtrxJN2aee3ZMbOxL5LiI0q7rTycGfZ6/eb52eHO8AagDJPTomLCBCmvr/phdUeY
         04EKvGlM/0pbZv1PuAFQ4dtSNvBC2GeDwlkawkzOsLimr9LoF7zRwtUcMH4aLGyr0xio
         u96V1kx5FsQ4o1HoSK3M0m4drVDwKd2mNV8gIM8DlME1CX6dRt3mO3X9eFE75MUse+vv
         RpHBuv3AXvBk+xfhZ3vokrupjZdmG6/xuN1MSWVXF54MTHQ9STSoqBRrSMJP1az0dbIO
         idmYAu6JfE/xM9Y1j9ya4uhuNeKOzZLRj+2t8eU1/kOO5pwdayX9/2iILfAIWul+HeS2
         cc+g==
X-Forwarded-Encrypted: i=1; AL+hErEvLQCHs4nTmBzyaJDJyBSxp7cFf2rPNXxByvcWeduVcDGcqxWBpE4JcQ7Iw8Itg2GSPygJwq1LdVz5NkQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEJCwXQe+xopRlSVYdv6JdyKP2GoVPqcG4+r8NjenxxktDnGJx
	RN1inpdLky0T+mTAGbu2E7mq4kQnJUwPcHQaX3Ucu4FH+/9pA2/vdsWk
X-Gm-Gg: AZFdTZeuTkasmRNthyljrOxU0nio8c2BZxmMqr1+R+h097QNocL8UyPn/fjGMixr0HY
	4+W/kmKRS+4zPkbQMdYRtbGWV2Oy4Y80UHpWjaaDXj5UwH8a5KVyfj295r436r8m7WPa4gM07Mu
	Af6BMMPfnzfQXt8eWFvPotW28u+6yqnEwvf4RG1WMTlsfY9DOxnjanf2RfH0Xd2QKl1/OLM1M7z
	/oXDePc9x8Bh8Hj6p2AaArMkeaaBLnzCmUHEJAYlRK3Dv+S2msik+1j6+rb4Qn53700//tY6+PT
	Pc+NXNVkC8qHOxlQO/b4FM/qOONqEEG4LeRxLv7lqcolSHDXr2LfIKafkpNqYDzQvzm7bVy93FH
	mLdBzlb+AeAQYAEenZ2+taQ02xqj29YbDqGztgYNavjcEYwIGc7jRyfikuVGBQMrDPbmoEbLPNh
	yZQhVWB/qFBfgV00D0RxsjIXYJvgKrSPAQYWLxoMeZ9gkoowz9sHTxYJQ6dtohUemDmeymUXwU9
	mGNrAMO9f85VOmKcl/qaXYZ3zGVMoDNTcXHVqFn8NeiQRtOu126+V+Ay6xXL1wDt28CZbUuapdR
	47Ni+8/rftf++5+2ddAqeNJSSvEkthUtQFDrgK6hoTUQvs1bI4YaG2Ce01yis8M=
X-Received: by 2002:a05:693c:41d4:10b0:38a:ac63:84a with SMTP id 5a478bee46e88-38aac630ac2mr3708567eec.30.1797835382492;
        Sun, 20 Dec 2026 22:43:02 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.43.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:43:01 -0800 (PST)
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
Subject: [PATCH v8 05/10] mm: zswap: Batched entry initialization and xarray stores
Date: Sun, 20 Dec 2026 22:42:33 -0800
Message-Id: <20261221064238.7333-6-kanchanapsridhar2026@gmail.com>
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

Two other phases of zswap_store_pages() are broken down into
routines that work on a batch of data when a large folio is being
processed:

 zswap_init_entries()
 zswap_tree_stores()

We thereby keep the working set for each of the core store
functionalities (alloc/initialize zswap entries, pool/objcg reference
increments, objcg charging) to be focused on a batch, thereby minimizing
cache evictions and benefiting from cache locality.

The struct zswap_store_context is used to pass constraints and data
among these batching components. The resulting code is highly simplified
and maintainable, where each of the batching sub-routines of
zswap_store() can be optimized modularly.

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

 Sys time (sec)      3,731.5372     3,710.4901
 CoV Sys time             0.63%	         0.69%
 Throughput (KB/s)       63,260	        63,705
 CoV Throughput           0.71%	         0.86%
 -------------------------------------------------

 CoV (Variance):
   Coefficient of variation (relative standard deviation) measures
   spread relative to the mean rather than statistical variance.

Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 126 +++++++++++++++++++++++++++++++++++++----------------
 1 file changed, 88 insertions(+), 38 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index e16a1dec7c1b..69faa4dfa81d 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1561,56 +1561,60 @@ static void shrink_worker(struct work_struct *w)
 * main API
 **********************************/
 
+/* Functions called by zswap_store(), that operate on batches of pages. */
+
 /*
- * Store multiple pages in @zc->folio, starting from the page at index @start up
- * to the page at index @end-1.
+ * zswap_init_entries() co-locates most of the zswap entry fields' setup under
+ * the assumption that all phases of store processing will succeed.
  */
-static bool zswap_store_pages(struct zswap_store_context *zc,
-			      unsigned long start,
-			      unsigned long end,
-			      struct zswap_pool *pool,
-			      struct obj_cgroup *objcg)
+static inline void zswap_init_entries(struct zswap_store_context *zc,
+				      struct zswap_pool *pool,
+				      struct obj_cgroup *objcg)
 {
-	u8 i, store_fail_idx = 0, nr_incomp = 0;
-	size_t total_batch_comp_length = 0;
-	bool ret;
-
-	VM_WARN_ON_ONCE(start >= end || (end - start) > ZSWAP_MAX_BATCH_SIZE);
-
-	zc->nr_pages = end - start;
-	zc->folio_start = start;
-
-	ret = zswap_entries_cache_alloc_batch(zc);
-	if (unlikely(!ret))
-		return false;
+	struct zswap_entry *entry;
+	u8 i;
 
 	/*
 	 * Co-locate entry initialization as much as possible here to
 	 * minimize potential cache misses.
 	 */
 	for (i = 0; i < zc->nr_pages; ++i) {
+		entry = zc->entries[i];
 		/*
-		 * Set pool_idx before the xa_store() below publishes the entry, or a
-		 * concurrent reader could resolve a stale pool_idx left by slab reuse
-		 * to an unrelated live pool.
+		 * Set pool_idx before the xa_store() in zswap_tree_stores()
+		 * publishes the entry, or a concurrent reader could resolve a
+		 * stale pool_idx left by slab reuse to an unrelated live pool.
 		 */
-		zc->entries[i]->pool_idx = pool->idx;
-		zc->entries[i]->swpentry = folio_swap_entry(zc->folio,
-							zc->folio_start + i);
-		zc->entries[i]->objcg = objcg;
-		zc->entries[i]->referenced = true;
-		zc->entries[i]->nid = zc->nid;
-		INIT_LIST_HEAD(&zc->entries[i]->lru);
+		entry->pool_idx = pool->idx;
+		entry->swpentry = folio_swap_entry(zc->folio,
+						   zc->folio_start + i);
+		entry->objcg = objcg;
+		entry->referenced = true;
+		entry->nid = zc->nid;
+		INIT_LIST_HEAD(&entry->lru);
 	}
+}
 
-	for (i = 0; i < zc->nr_pages; ++i) {
-		if (!zswap_compress(zc->folio, zc->folio_start + i,
-				    zc->entries[i], pool))
-			goto store_pages_failed;
-	}
+/*
+ * zswap_tree_stores() stores the batch entries in xarray and locally aggregates
+ * statistics for the batch. Once all entries are stored successfully, it does
+ * objcg zswap charging, objcg/pool referencing and zswap atomic counter
+ * increments for the batch in one bulk operation. Finally, the batch entries
+ * are added to the zswap LRU list. If an error occurs during xa_store(),
+ * localized state unwinding is done to erase prior batch entries from the
+ * xarray. Remaining batch cleanup occurs in zswap_store_pages(), and folio
+ * cleanup in zswap_store().
+ */
+static bool zswap_tree_stores(struct zswap_store_context *zc,
+			      struct zswap_pool *pool,
+			      struct obj_cgroup *objcg)
+{
+	u8 i, store_fail_idx = 0, nr_incomp = 0;
+	size_t total_batch_comp_length = 0;
+	struct zswap_entry *old, *entry;
 
 	for (i = 0; i < zc->nr_pages; ++i) {
-		struct zswap_entry *old, *entry = zc->entries[i];
+		entry = zc->entries[i];
 
 		old = xa_store(swap_zswap_tree(entry->swpentry),
 			       swp_offset(entry->swpentry),
@@ -1622,11 +1626,11 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 			zswap_reject_alloc_fail++;
 			/*
 			 * Entries up to this point have been stored in the
-			 * xarray. Local cleanup in 'store_pages_failed' needs
+			 * xarray. Local cleanup in 'tree_store_failed' needs
 			 * to unwind entries from [0 to @store_fail_idx).
 			 */
 			store_fail_idx = i;
-			goto store_pages_failed;
+			goto tree_store_failed;
 		}
 
 		/*
@@ -1677,7 +1681,7 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 
 	return true;
 
-store_pages_failed:
+tree_store_failed:
 	/*
 	 * We only cleanup the current batch here. The cleanup of other
 	 * batches in the folio is deferred to zswap_store().
@@ -1687,6 +1691,52 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 			 swp_offset(zc->entries[i]->swpentry));
 	}
 
+	return false;
+}
+
+/*
+ * Store multiple pages in @zc->folio, starting from the page at index @start up
+ * to the page at index @end-1, i.e. @zc->nr_pages. Each phase of
+ * zswap_store_pages() does batch processing of @zc->nr_pages in the folio.
+ * State unwinding is kept to a minimum as a result of the batch processing: a
+ * batch proceeds to the next phase of store processing only if it passes this
+ * stage. The batch cleanup is consolidated under the @store_pages_failed
+ * label. Errors in storing a batch result in folio level cleanup occurring in
+ * zswap_store().
+ */
+static bool zswap_store_pages(struct zswap_store_context *zc,
+			      unsigned long start,
+			      unsigned long end,
+			      struct zswap_pool *pool,
+			      struct obj_cgroup *objcg)
+{
+	bool ret;
+	u8 i;
+
+	VM_WARN_ON_ONCE(start >= end || (end - start) > ZSWAP_MAX_BATCH_SIZE);
+
+	zc->nr_pages = end - start;
+	zc->folio_start = start;
+
+	ret = zswap_entries_cache_alloc_batch(zc);
+	if (unlikely(!ret))
+		return false;
+
+	zswap_init_entries(zc, pool, objcg);
+
+	for (i = 0; i < zc->nr_pages; ++i) {
+		if (!zswap_compress(zc->folio, zc->folio_start + i,
+				    zc->entries[i], pool))
+			goto store_pages_failed;
+	}
+
+	ret = zswap_tree_stores(zc, pool, objcg);
+	if (unlikely(!ret))
+		goto store_pages_failed;
+
+	return true;
+
+store_pages_failed:
 	for (i = 0; i < zc->nr_pages; ++i) {
 		if (zs_handle_is_allocated(&zc->entries[i]->handle))
 			zs_free(pool->zs_pool, &zc->entries[i]->handle);
-- 
2.39.5

