Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370562;
	b=ZxiEInrwPVGxGAzk7Orj866mssAoHvZKS9znIu7Fs+Plb9XPKU2UMgg8qVsvWetQ72QN
	 B3/OXA/lTCHloE4ZKZ37nnKkRbMporYkwMvArzz1BZdzcs4oaa+J0PdcZbax/2XRstypz
	 y6OtfOb4zzl7Fhg6M0HUpmzB7sg8GPKFnuz5hXy0FxVwP59uQA/xHWUDGyFeIGObPnxD2
	 WGtzHOStuaKbNJLDvwLLSWLzHL6HEBlt7nFUXiIWziKTDL1r5HTEhTe904+GTl5M4MRWt
	 4HXUT6R5L8vc4uSnWMzqx47mdsOHRBpJRhNm5Hm6+ZJJfolTYCt8KXx4DVTwvkcn1JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UFT3HlwJIzQcP599IEJWHJ0MmqsLoxc4vUhFOTRcgj4=;
	b=OrCZW4hK+F2TgjoOpGL9Wro36DYOGRy3YO1yA7O+6n8dtJBdWkBNm6kie0xf4uJ1FKB1
	 OOF7rL0eQblsBkBVna5KD4UeSvCWNHFHErxsxYU6ubzsg5Vifigo5oQEfQ8mPa3dFBtmo
	 YjrMedbIXipb95wSa5HJAjz1vd2rdR1D14Y/WUxR81Bm0Ib8+ByMnvqeiAlhwYmhZqwt2
	 yZ5YEQkqN6TE5IYdWbwHHNiZbP5KRtZaJWJ4nZGlMdrVVX65+Rnq13Qkt+qoYWCHGZs7x
	 afCYp3tPgKd+74UKcLpTVy5TgbUK0Xd4FCpPay4xOLkweeQxb27RgOTZXF/tcXvC46w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bn6XN+kh;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C815606A689
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 11:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C815606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bn6XN+kh
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-15ea896ddc8so5332044c88.0
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 03:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370561; x=1798975361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UFT3HlwJIzQcP599IEJWHJ0MmqsLoxc4vUhFOTRcgj4=;
        b=Bn6XN+khz2Sb7R0y2x7L5fW6AncWrUfhFzk7qriLWofQrNBo9jWUEwDpAoyeAytdnT
         rAaNMuOMuJT9yxD2WgyB4s6BBZOjg46lauU/AwF1hTuV1B5Dzytk8WoGQItMOBGc93WJ
         CAt2c/yzFxxJ5SRlYmNdKlt10Y+uhL9SmxUMGhidzWAuy5dslPX+2egtwU6ZetW2uUBZ
         7SphLyNN1VF6qEVGPUntj1U8y9llmFU27mccXGH3wJMbave6YBw3FdGHARKWptD5/J3p
         ylVNa4es7AlndQwtBwvcdDH6nAd3/wqseIwSXNK09/Pbevaj7qYYao3OR9h4zm509phf
         Gifw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370561; x=1798975361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UFT3HlwJIzQcP599IEJWHJ0MmqsLoxc4vUhFOTRcgj4=;
        b=suHHdxTGEja5O3IP7jN+oxHVLkzFp5BozRzXvssRg7ZQSWlkTuVLMyY4UN8JncHfOA
         QxEgm4QCVg1OTYH+PbwRsmlOGqmG5S3o28WrwXog2HspXtP0fOSM8BUQvoWCiJOiQx98
         9pfIHu5Vlrzg9r8U0g6bMUmTkSH0iy443B779x3gsrZdGayyNcleza7GQJ7iAWdXaZbZ
         ndOEubI53lHSz5LNjbECqKCRbqYemExWLeZvq6YB8L2ijEGNYUF7iMCqlaGt+EbgB8N4
         UpUgF7XFhS0X0LDLxt2kejnY7O4+3cpReTA8evu9850ouIxNhJOzgBt5qiR42V7Gu5eV
         i34g==
X-Forwarded-Encrypted: i=1; AL+hErHpapd5oT/gvf91h8pAVWl51lZEMrbCInSVmNvbkU5OT5/kgLkcBUoLGLxd4z3CnDKqWMvKw2yvAXMp4+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNpRDDSiVCOsDFUOqjwYs+KzI1+Fh0mtVFmDY8IFtxLPU49LN8
	nJA0FypImwxJyYjdCbE5rX4ORFlFXV2ZxzsWreOFM3iqbfLdc4t52gvF
X-Gm-Gg: AZFdTZcfaZW+wwff/7IM7+NCmoKqvGZCOzMy9h5MPeg0X6qyE++5eB5GcyLg0/hHyGv
	zAfxM9vEHhtCJztfK8UTAe4YgKPy6xi2vbuAoKMoQUnHHr0lsHmymSIcGWQ/zGoASfudgPNYePK
	AH1Xg2kWMrglJ1I9Yfc+euoIZQdPOVgX7B5y7Ut9UzHfuCfXgLI3n6fgUICPydAZ4ReS8Ot6l7T
	yJgsa1xU4gjJ6JcMG/FrC5sIB1Gq4RsgUCqUK08eI8iHUbnejVVuvH+2lMBRQn34b+iUZGFzzMv
	tGBNo3mZRiprtWzdmWmHEA+vMuNgKSFWC1A2r6rczXE9CaoY2DVPaky+omX9cm7oKC+9ryI7Rrc
	ozXdep72MMtu+HDgJoTIkNBjRgh0WyZIm+IZxbFL3zv3EK/9Rnz+xCHSECCyTxkOk16y99XccMk
	G9cbAJO8oM5J8RD6E+kIHoO4a89Olph0JynoCwNotzmchiKiLnmWrjtVOscOI3TthGs8MrSDbsW
	FprKX4IGwdZLngqQfb/p+yV1pTs5x+cSjbId8pLgtSAW31o5V47n6JQHb9HyUUYPWRXZpuvBWvL
	mIpPs7/Z7itaT6+Hr97NOKRQyn+8f3g0f7Y36fGrdltpZvGY7B3clYUkhCGyjZ5mWSSgckfvczH
	ZZIbHJg9X
X-Received: by 2002:a05:701a:cc5d:20b0:1b7:8a24:edc5 with SMTP id a92af1059eb24-1c9b7db193fmr16362870c88.23.1798370561005;
        Sun, 27 Dec 2026 03:22:41 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:40 -0800 (PST)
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
Subject: [PATCH v9 02/10] mm: zswap: Store the folio's node id in the zswap_entry
Date: Sun, 27 Dec 2026 03:22:17 -0800
Message-Id: <20261227112225.32140-3-kanchanapsridhar2026@gmail.com>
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

Performance validation with LZ4 on Intel Sapphire Rapids (96 cores):
====================================================================

 ------------------------------------------------------------------
        Kernel Build, allmodconfig, -j 94, LZ4 zswap compressor
                   mTHP enabled: 32k/64k/128k/2048k
 ------------------------------------------------------------------
                                  before           after
 ------------------------------------------------------------------
 real (s)                        1013.80         1010.40
 sys  (s)                       51722.24        51518.24
 user (s)                       35555.92        35403.20
 zswpout                       910144700       906990011
 zswpin                        577815406       576299863
 pgmajfault                    575080511       573592856
 zswpwb                                0               0
 high_events                     6277957         6238493
 mTHP_zswpout:
  32k                            1295329         1299684
  64k                            1001303         1008865
  128k                           1007093         1015152
  2048k                           438279          450040
 2048kB-swpout-fallback           138506          124260
 32k/64k/128k-swpout-fallback          0               0
 mTHP-zswpout-%                   31.09%          31.91%
 ------------------------------------------------------------------

Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 41 ++++++++++++++++++++---------------------
 1 file changed, 20 insertions(+), 21 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 43146c997299..8b1ec698b894 100644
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
-struct zswap_entry {
-	swp_entry_t swpentry;
-	unsigned int length;
-	bool referenced;
-	u8 pool_idx;
-	struct zs_handle handle;
-	struct obj_cgroup *objcg;
-	struct list_head lru;
+struct zswap_entry {                    /* 64-bit layout */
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

