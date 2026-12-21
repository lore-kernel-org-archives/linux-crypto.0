Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835369;
	b=IZe9lD3a2ZyBzXrkv5QxgjM889d8IK47eLxmcoMogKWFf7PST8xug9TiP59Blmj3gH81
	 u6Yp8EInp+bQ/IMvxdi0aCVVBKeX86eVWgZSzy1tILpm/1usFQTxv6kgAYBopypMQ+8FO
	 Io62fis+B3fsHRLanhWp4Tgjy0f1slAzfrUONBH3feKOKxocjIW07Jt4pgXMUreas16Rv
	 QHtTOaYpclbmEPldzH5SbGXkHzBcek/NbXCh5xcGSLwE2/+dNFpwKP7blwrX6dyIuTpI1
	 t+N5I1GdayZQpnt9u26wUbbvaQAeCi8LmLLk+g9plcCk1/YT2UVo2SVuejJHQ5Q9cAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MptsbFif4hfcOcSmlsX9YgCSNkVQEoJcPyvegxA/UZ4=;
	b=zI8xBHqB06zQpVwVCPmV/DnpSQ4KfBkfpdW9gHLqSl4iMLSk/wfu7uoC/YG4QCFnboBR
	 FjvWCNAZOwuvE29r1On4lJWeJFGmfAdbTHLtsplM6PeFOpehydKY9ju1S0IfWsXuBxdRH
	 u66C08yeV19O2xurCTY+NoqDBaz4v8+nwm2slsgeOstit7bRgHF3n+RmE+5Xr+u3LhGFZ
	 QQa4pyVdrFMNJlY6H6oEhDJGwoLEcSwdAlxp1eztv5gZmMMBwUdcKRCeiAaAYPnRKMpNI
	 ocopunT930Diu3u3daXdCtTwIudzBbD9MBbAvqDnpsQ36mMgaCWaTDAmyLFP9PH7XoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRyn8sMS;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2228606A687
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 06:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2228606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRyn8sMS
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386bd881d39so8305890eec.1
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 22:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835368; x=1798440168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MptsbFif4hfcOcSmlsX9YgCSNkVQEoJcPyvegxA/UZ4=;
        b=uRyn8sMStWcZTheecwf6RZj2qkJXcRJ1ynG/labgMY9FQ4019Ab6G8KnfFgGTVR+Rw
         BZHtCFRrbtaa7BLoqi9uhyPfzzDaMj/35oC0hQbwkLWctZTRqKZDvYYFs8JjZFtviJgP
         z9pVxzCMfa7cuCw4NY2mcXxIcAFaqgSS8C0J+u0tB8j+C4PZuy4G0O1Tje4TeK5CUezf
         YvY1nAp0osvofipzXLOOTWWxvk+qlremg/bIQgWUUCFlJ3xoNxzcCkBmeQOnOE5SuTZu
         rNAP9/0qGrdVfzTXCUhgSgc7RdUtJsCViaXbXGA5VzHnHYagxr9FyeHjljBPkq4+1xro
         NO3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835368; x=1798440168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MptsbFif4hfcOcSmlsX9YgCSNkVQEoJcPyvegxA/UZ4=;
        b=cywWIAbT3Rb48GbkAVMIZoJWEl6FgmbCypOU8GsgWLuTbusHFCDIvnlKsMtslChOD8
         q9/IEmas4h2RffGzstl+QHF2Hk/+PSsgPSu3vra6trwwCjOVJbVxtgjx93JZ46AcgBb3
         2foJxuddF8AB2Qn1KKYSZLyBp/TEN90mDpmad5i/vSFcz7SOKmf5Nms7UPJf40BCfu0K
         zpzOcCNxBADKA0e1FzkZRfIQI7cRZTtDyEW7v217gHvgi37HEWwYNgYJCd0mEJtdbuK+
         xS6RGFhMIC9OmzPbZ8qLPGu+qFvVZ2vl7tdqeOlIpCgaWkEBCadtxk6enDWmRz0/SCVF
         dAAA==
X-Forwarded-Encrypted: i=1; AL+hErHbqJzbV+tkqVsN052iMvIHnmypyoLIMRRCBjWjHWJa6guiXEdS5LTIv7CyFq/rA6UQxRTzGDhkf6OJMOc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEH6DhCDLrvEFP4bicT2MQWZWdayUa8eABF+T/On5S5f7yOdQrm
	eOtZlhYGbx+b3HozjwtNiTnQoBEYKWET5ruvlneK0j3P+fmjG38qwFeM
X-Gm-Gg: AZFdTZfwR0BBjrhz3hhXtRzQ2QbzZApUmRQ0kyiH5AmFNvdYfCbLZVu0PPCTc5o00W4
	KjTJEmAEl3LkwrBK7sJ4ARxcqvq0bUR1tYD8vJTKfm11CskNqMmdHnJb5qNc4XOzTG2LVkLv65O
	mC5Hu4gdX/k6+K6APNRZzQqwr/cppBSY829RRxf0Mxxd9pydq04FYoUSw5C7OQ86TlMCNg/xw/a
	9MVt/acOMRytDgNq08uYvySc6QGnMgjuclzGDnfBj12p0dVFQNv9zfIKy6MTuC6mKoe1WTriuZj
	Tx56KCnGRWWWj4hz9F2R9T3e92fWvT67Mmo6QnkDcAXxhBDEBjvkl8E3Gl0MeHaQRgrpsP4e0Jz
	SRTpC2YE9Z68qW9MNVLWXwUy9r/eBnM8/+Qp2LGQ5qdyD9z/NdaWMP1rcUC9kSeSNiPT2KKcDbZ
	qUg+CWmws15lks26oRSpsxcQ2hWYZIUBP8vNU6e+CgSqzSqW+2jaVLk2x9tRs2T9H9JRU6pqJIy
	hCS8rktH7Dkmoe6kXKQ26dNz5FfxpP2Z22WJtORw4JqqwO1+zoa3rDV2NruUIf7+nYNaoE0MdGR
	O03mTIhG4AYrsvtnJyjmFmK93lQlW6VJtArjP+iFXiNmHAbJ/yh6XcJXr2ENjC5j9zD1VT6Avth
	4x9AzRsfw
X-Received: by 2002:a05:693c:2341:20b0:38a:9f3c:3daf with SMTP id 5a478bee46e88-38a9f3c510emr5450902eec.16.1797835367887;
        Sun, 20 Dec 2026 22:42:47 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.42.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:42:47 -0800 (PST)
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
Subject: [PATCH v8 02/10] mm: zswap: Store the folio's node id in the zswap_entry
Date: Sun, 20 Dec 2026 22:42:30 -0800
Message-Id: <20261221064238.7333-3-kanchanapsridhar2026@gmail.com>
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

When storing a folio in zswap, save the folio's node id in the zswap
entry instead of relying on the zswap_entry being allocated on the same
node. Accordingly, replace the SLUB allocation in
zswap_entry_cache_alloc() to be node-agnostic.

As per Sashiko's suggestion, the nid is stored in an "s16 nid". This
works because CONFIG_NODES_SHIFT is capped at 10 (MAX_NUMNODES <= 1024)
across all Linux architectures, and s16 also accommodates NUMA_NO_NODE
(-1). This removes the need to do bitfield packing, keeps "referenced"
as a normal bool in its own byte, and packs cleanly with zero holes on
both 64-bit (48 bytes) and 32-bit (28 bytes). The size of the
zswap_entry remains unchanged. This also fixes the data race flagged by
Sashiko when using bitfields to pack the entry's "length" with 1 bit for
"referenced".

Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 39 +++++++++++++++++++--------------------
 1 file changed, 19 insertions(+), 20 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 43146c997299..b3d83b932caa 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -202,25 +202,29 @@ static struct shrinker *zswap_shrinker;
  * swpentry - associated swap entry, the offset indexes into the xarray
  * length - the length in bytes of the compressed page data.  Needed during
  *          decompression.
+ * nid - NUMA node id of the original page of this zswap entry.
+ * pool_idx - id of the zswap_pool that the entry's data is in.
  * referenced - true if the entry recently entered the zswap pool. Unset by the
  *              writeback logic. The entry is only reclaimed by the writeback
  *              logic if referenced is unset. See comments in the shrinker
  *              section for context.
- * pool_idx - id of the zswap_pool that the entry's data is in.
  * handle - zsmalloc allocation handle that stores the compressed page data
  * objcg - the obj_cgroup that the compressed memory is charged to
  * lru - handle to the pool's lru used to evict pages.
  */
 struct zswap_entry {
-	swp_entry_t swpentry;
-	unsigned int length;
-	bool referenced;
-	u8 pool_idx;
-	struct zs_handle handle;
-	struct obj_cgroup *objcg;
-	struct list_head lru;
+	swp_entry_t swpentry;		/* 8 bytes:  0..7  */
+	unsigned int length;		/* 4 bytes:  8..11 */
+	s16 nid;			/* 2 bytes: 12..13 */
+	u8 pool_idx;			/* 1 byte:  14	   */
+	bool referenced;		/* 1 byte:  15	   */
+	struct zs_handle handle;	/* 8 bytes: 16..23 */
+	struct obj_cgroup *objcg;	/* 8 bytes: 24..31 */
+	struct list_head lru;		/* 16 bytes: 32..47 */
 };
 
+static_assert(MAX_NUMNODES <= S16_MAX);
+
 /*
  * No RCU section is needed around the returned pointer: a stored entry pins
  * its pool via percpu_ref (taken in zswap_store_page()), so the id cannot be
@@ -680,14 +684,8 @@ static int zswap_enabled_param_set(const char *val,
 * lru functions
 **********************************/
 
-static inline int entry_to_nid(struct zswap_entry *entry)
-{
-	return page_to_nid(virt_to_page(entry));
-}
-
 static void zswap_lru_add(struct zswap_entry *entry)
 {
-	int nid = entry_to_nid(entry);
 	struct mem_cgroup *memcg;
 
 	/*
@@ -704,19 +702,18 @@ static void zswap_lru_add(struct zswap_entry *entry)
 	rcu_read_lock();
 	memcg = obj_cgroup_memcg(entry->objcg);
 	/* will always succeed */
-	list_lru_add(&zswap_list_lru, &entry->lru, nid, memcg);
+	list_lru_add(&zswap_list_lru, &entry->lru, entry->nid, memcg);
 	rcu_read_unlock();
 }
 
 static void zswap_lru_del(struct zswap_entry *entry)
 {
-	int nid = entry_to_nid(entry);
 	struct mem_cgroup *memcg;
 
 	rcu_read_lock();
 	memcg = obj_cgroup_memcg(entry->objcg);
 	/* will always succeed */
-	list_lru_del(&zswap_list_lru, &entry->lru, nid, memcg);
+	list_lru_del(&zswap_list_lru, &entry->lru, entry->nid, memcg);
 	rcu_read_unlock();
 }
 
@@ -764,10 +761,11 @@ void zswap_memcg_offline_cleanup(struct mem_cgroup *memcg)
 **********************************/
 static struct kmem_cache *zswap_entry_cache;
 
-static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp, int nid)
+static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp)
 {
 	struct zswap_entry *entry;
-	entry = kmem_cache_alloc_node(zswap_entry_cache, gfp, nid);
+
+	entry = kmem_cache_alloc(zswap_entry_cache, gfp);
 	if (!entry)
 		return NULL;
 	zs_handle_init(&entry->handle);
@@ -1541,7 +1539,7 @@ static bool zswap_store_page(struct folio *folio, long index,
 	struct zswap_entry *entry, *old;
 
 	/* allocate entry */
-	entry = zswap_entry_cache_alloc(GFP_KERNEL, folio_nid(folio));
+	entry = zswap_entry_cache_alloc(GFP_KERNEL);
 	if (!entry) {
 		zswap_reject_kmemcache_fail++;
 		return false;
@@ -1556,6 +1554,7 @@ static bool zswap_store_page(struct folio *folio, long index,
 	 * to an unrelated live pool.
 	 */
 	entry->pool_idx = pool->idx;
+	entry->nid = folio_nid(folio);
 
 	old = xa_store(swap_zswap_tree(page_swpentry),
 		       swp_offset(page_swpentry),
-- 
2.39.5

