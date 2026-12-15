Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324147;
	b=4rrIj2ypsq4pVHore0JpOg15unXlIcg7bCKPNyo9LyEe4G07oJOCpMmJRT+7bt35uYpu
	 ioHuJ7zZctr4jolNSjPSiOcasM/V7GqbixhGuYMD3fkp04Nci5aFw2pcYE4GRAWNvcruk
	 bP3/vDyFbfUxCkzx+d0x2YvX/iWheOsr6G3nNvbK3vKu9/BLAMVBzJvVBtOjhHV//jEVC
	 S+99phukrhRqWtDwK0W21eOnKVgsrpj8UfDH2neonWFSyvnn5Y+1oLLt8hVg9lH4vldpo
	 jOfndeD8MAfu/w2ZctyxoYmA4lLsY/NnDWj/uZnkJC3o2TzhHq9y2DM6WlT93ljZuyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Oy+UFaTNr4SvoOiN7I1oqk0iTRQsgr8Z8QCqMGduR0w=;
	b=a/53X5mpxEjcjqKHI2CcvDomNnQzhB3dT+7rGTxMxey7+iQ2Vpsgp/SXSPZvjedE52yj
	 UG/2ViZpSGCjZryqCokCBcsKBwsfuqsXQUT5LSoWsz3E97sE8FgvQZ1mOY6JlVMe7deQl
	 WZy4lEsyISxHJBi/qn3EIVEEFRtE0Hc7d7BLoEZZ0J2O15uVymTG/4Yokelh458JUfzB3
	 29Nz/51G3Sykf2irsfsRhuTMuYDUQCl6ZdteIxOLoP+xwn8BNsNWEhhjlsZ5tf/xfMeOl
	 gGp6Ml6J2Z8mSAJLSzT9f3mSOuTsDPKQix9814UNIOqbw5Erbkl83V7Vr8jayUUXJbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KStcB/ek";
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB628606A690
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 08:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB628606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KStcB/ek
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ffcf1681so586138c88.1
        for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 00:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324145; x=1797928945; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oy+UFaTNr4SvoOiN7I1oqk0iTRQsgr8Z8QCqMGduR0w=;
        b=KStcB/ekAAztXivUNjiyPZRQ2Zf+IvjkRyrdMTvFBNsF5qiEnWOoGwNAKgnoCf9fsr
         7/QIUtdpW5tA8Xu4a+hCoqQHKPvbRQtQpqf2Q4JgjhJe8Gko5m8aK0rXp618jUTtjuOS
         MgmzbVhO4xcGle9415n32AYS2WGPBMAyzEmhMuWYlKJ2SjAHJ5YsvORRiy7Z9DpMzHXG
         XskIBILLo/dTUversMjGymiJt9ZlDR9iXL8Y3XMTOVpQOBO5KMm3wOept3p+/W9Qt7tC
         kLfA2l09kIWbv9feYJ9j7tJ2syfRztVBKYdfLMNHlJVJHWvT2japRngiGM2QcxpVmDaI
         zFVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324145; x=1797928945;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oy+UFaTNr4SvoOiN7I1oqk0iTRQsgr8Z8QCqMGduR0w=;
        b=esavRA6krr3rpP6PejMf5bqZVQicIAJZO2ZqjEdtsBGOsBTakb/ZPj7sBoNlkW8p5K
         R29iD+O0PRdlipDc4B0DU47DL4G9Co8FlXxFZ89BIO2Ium6Ukhz+iG0VxCzBhuS9eIFU
         qsC1eMLR0OgMO/umGOqkLokHwqfMgeSDVASOWlsaSpVocijmmPaSi7699nnT0uZ1W08B
         ABg+z3nhmQ68aexBeuH4MbbntSv0Jj8IX9UM73xnpt+d+NM1pEt9P22+fUqbfwYRmBWc
         TaMh/Hq0GFDDYi3lDTkud7Osf7dtQUTl7G6gJia3UkbpR0gZQe4/vecZQNw0CVl4HXKH
         +Vvg==
X-Forwarded-Encrypted: i=1; AL+hErFDg/5TQ05EvzpDPi6swvXvq1cgR+G39VGU6dHcs4XhvdLxYGxnFITCw9dVmmLLUDD13xsnUSw4K29rD/8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RSAsUOAd0R94U3y68MJgAj4uycAZAnADDzJ0ELmDL4TD2waMi
	TxEvbLdUkm7xVjNpCKuj06l4KZXsI0WyEqSB2sX2cw3oe2LYcK+zrb7n
X-Gm-Gg: AZFdTZc79aj4R+B3Oq1DOq6IW0W4PRW4ZrmVUFl/xrWydWwlNzVkavnB0yOZCF7zOmp
	3QAKtUCxZqXEyRKqLhlIjaWXBvX9TWPz+Jmtt0BcG3RvJIs6pRHHYQGySfudO3hy8oRt7R0yG8a
	xgYPRYWMJmPagFZRDn4J5hfjVL9XgsTARG2AI4IQNwuqgZBnY6Cn9Hqt1CRk/MzaQrLVjakn15H
	KqorxVA8D79j4vHxn/93VWVtCxdZqC+/8soBho8sd1yCKocdtZH78TggfPd1ISotFWiFADwoKJV
	JgwTQner1uYcFZb0mY/kqa6c8ioxgJdvIu5t1h3r1WqSeVNC9bRPb21ghDz4WblMQGSmfkHbYZd
	TVFpd8ZmC/1yWhsF8FMSUYtGgZOj9KBnyjzSE2cAaYzkIb+vbHJQSWloqC7pUhP/XeIsEBPebvN
	SVqVc7tMH8Hdv+F09YnaQmcrelZusRbj9xF8pCsvateVTRJMjVJbAST89Tz9TCcNpNCkNquhf+q
	s3R6y8t2izGbzti+02aCG06mJ9hDE2lpBZ+zuNS92oZu3VT01oQuG/j2cBRnRUytglx5Fbmt8oC
	EycpRaYYIWSSGp/2X2T/E9+w2YTBUPDsnrx86p3Afw==
X-Received: by 2002:a05:701a:cc60:10b0:1ae:b906:7733 with SMTP id a92af1059eb24-1b783c03ec7mr1327764c88.23.1797324145359;
        Tue, 15 Dec 2026 00:42:25 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:24 -0800 (PST)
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
	senozhatsky@chromium.org
Subject: [PATCH v7 02/10] mm: zswap: Store the folio's node id in the zswap_entry
Date: Tue, 15 Dec 2026 00:42:08 -0800
Message-Id: <20261215084216.426-3-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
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
index 0dfaffdcf1aa..7e7dc1456337 100644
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
@@ -1530,7 +1528,7 @@ static bool zswap_store_page(struct folio *folio, long index,
 	struct zswap_entry *entry, *old;
 
 	/* allocate entry */
-	entry = zswap_entry_cache_alloc(GFP_KERNEL, folio_nid(folio));
+	entry = zswap_entry_cache_alloc(GFP_KERNEL);
 	if (!entry) {
 		zswap_reject_kmemcache_fail++;
 		return false;
@@ -1545,6 +1543,7 @@ static bool zswap_store_page(struct folio *folio, long index,
 	 * to an unrelated live pool.
 	 */
 	entry->pool_idx = pool->idx;
+	entry->nid = folio_nid(folio);
 
 	old = xa_store(swap_zswap_tree(page_swpentry),
 		       swp_offset(page_swpentry),
-- 
2.39.5

