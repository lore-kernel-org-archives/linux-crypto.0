Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103452;
	b=CiAXCnvdQVzlCsRGttyHIO1C6SeFKPxyTzpjry1OyqR4S2I8+xt7mgs9AUvA8oVRYy8T
	 BvUhzYFldhYLyP9WlXy3rrgEPoGQzLuUv/8s1rvy9YbNPo5yihtrmOqZl7Fucuhd61tID
	 a6lobM6MRF5eqgGe25iE/e2s8BnwtuUsC73NN2/UeQQAAGKZtS0+S/pVCEb9axl2Jlibf
	 NJJQkN/uXTLf4502p6EZj8YBw4sjvND0MX2Lmu1LwJ5ed44Fnw41VCFKRnHk2btoE8ITJ
	 zMFed0fAA8a0HDhsucRbmmXOcaM7ZC0b7mc/nCUaqxD6v6MaKyjTapCAI1dmIEPvA1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QLZsy5fgvQq6I8m/oBwq/qlOxMxDl7sG1jdOXiVmGDY=;
	b=412wg+szSZBpmeNVw4b7CiPreC33fBrUoXhTIC33lGqFvaFESpwqv67lM18S3Y1m/CSM
	 abg5RO9HGZ510aeiKp+bFqbJJtXT33P/Mu3ODfwbQI7DeGsm4m7GdOwNxSMsqX5ZFufB5
	 zCFxNckuKRmYyHlEFEg4YD15BnY3/NGOeVcf3qgkn9qkZunJBz/Tysqr6PfGWKLAsk7Rz
	 sL3jfrMCnVRCgHm+l/H+tQZh3aNWOLxIUqMKR6KxuCgeFqOk8rl+rZMYeXXcBOxXowiB+
	 5MIqLTTniN+XH4UbDQMIBfargFQYfzoWvGdsBUgK8j9mP4ficNJkcEa4EOjIhfsALJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FtIe4f+E;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4052A606A69E
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 05:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4052A606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FtIe4f+E
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3282db206d3so24091eec.0
        for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 21:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796103451; x=1796708251; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QLZsy5fgvQq6I8m/oBwq/qlOxMxDl7sG1jdOXiVmGDY=;
        b=FtIe4f+EjA9UQd/UQGjZsAA5OOR4IKU29YU/aIfsDtm4GxymjZn8v8ZbRfOjtCQsRP
         tnN8HlSDUuxXFTHKofS2rcKRd6vkqFiuchWHn92BN/zwueedNEePECQAxMgoOghdoqCS
         B0mQ6lp8ZrQBeBfN4Gz2mDvHBqcR5TmK5cLSnsxHwv5UEaGOuJ9mJSufj6vqmmK3jIUG
         UoM8i+V0dlBpzFAQTMHuZjwm9mLExvxb8gzWwYrfbHhBmpWaWO666bn7GEZ2LhSdVzov
         cA3uhNEYryhYXoLWUkEXZCT+t6BclmyceGrHP7e6s7ewZQqG4NCXIsjCi5cuQGAyOT05
         b4hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796103451; x=1796708251;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QLZsy5fgvQq6I8m/oBwq/qlOxMxDl7sG1jdOXiVmGDY=;
        b=GW3zcGNYYguXfOuJXy9SWVg+7yOz3SpL1PNPApSAYlDtFhkUwhRNKB2TdMCNFNPa9N
         VNYHmjxcGZfq6u7+77yWVH3vtDRxBfakDX/34fQNJ6lIcOBDSP9vAMDIInxFrhJbdEAV
         2bFtLvQbNmmbWnGzDgIqpWEpyfdaXHv9oVsZEs3kZnaBWjNEJSSGF8ukFNgBMzCmnrcs
         J6yynWP5rBd7xRW+pvcFL21V9NbbDdznyJJE+67YuPksc1Ks4venyAg1wb3Q1kwwnPae
         uC5eBcbglwsSXCOmYiyW8sfXztmFOGxCOaMZ7okAuPzciYkmjmHdTq9UtUHYfqwVtD+/
         ANNw==
X-Forwarded-Encrypted: i=1; AL+hErEjnWV68SaChl48MMtyzhj+Lnz+kxyAw5mLX061DWHc4EQ4cHfqqJKOoYjzLmnbJcShlOW7jxZAZVfqUJ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xi3llcxlyNvfSzAPg4Cyr4xmh0zckYvY4mOK6Y1bNSlrrx14e
	zb0/ZjZqXwLTtn/6Uq+0JrI2n8pUcFiqW4L8cPE0jREOYqbDfAES9Imj
X-Gm-Gg: AZFdTZeV1gngYo4a3jyh8hX/jplmzG6RpUSiEs9vlT82lNGEHS8GbVWejjf9n2NaOzZ
	G/nrGkiRK1OSvCJKir9wxRS0CN6HwWJBS6bv2ckYUTmsQbJ0U842753hmRUJgR1iRmlen9i8quC
	VSfQhMTNcxiZ6+Kw0xUOwCSqggpYYNCSva4QdtkcgaT/t7nUDlZvuF0KlpBb9EjIcJdoRFoQqRc
	fnzfJfYYGkZ37cbyYB3XoIVmShklSn+Psen3BuVPijaFaJstt6sTEfTdwgTLcN5alk1ZgnlBhnX
	sI307tHC66R5UGxlptDp/wtKTmWemtAOfeX5ukG8aWBskQY7xITMcqTBfLAu4Bxiq2L0hf/7pIa
	ncG5IL1TNrkZu7PWVmVfL264vJjCUCz46qeGd0WYc+cvV6MEIjfZ+FTADhXI0xbm882qg1FcV/6
	7o9WciqU/iHe2LLb9d9Y+JJjtvVo1Ufjod2tT11BV0IgrF1cE3+SmD8hHvj89tFRKXhJGIPfGNM
	fV+m0Ot5f6ZI3bQ26JBtu8erc2RiK8IhXF1qheyrZkaHAAFAtPXvM6bHiBHBtpbr6YfYBNrsLfm
	tQoiF24F5lonuZTNABFkKVzaJ9zLz0xcFpLmnGUxIeU=
X-Received: by 2002:a05:701b:260e:b0:1a9:c52f:655c with SMTP id a92af1059eb24-1b556900476mr40020517c88.36.1796103451056;
        Mon, 30 Nov 2026 21:37:31 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm81183292c88.1.2026.11.30.21.37.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:37:30 -0800 (PST)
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
Subject: [PATCH v5 6/9] mm: zswap: Obtain folio's wb_enabled status once in zswap_store().
Date: Mon, 30 Nov 2026 21:37:08 -0800
Message-Id: <20261201053711.8090-7-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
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

Instead of querying mem_cgroup_zswap_writeback_enabled() in each call to
zswap_compress() for large folios, obtain the folio memcg's writeback
enabled status once in zswap_store(), and pass it to zswap_store_page(),
which passes it to zswap_compress(), thus eliminating redundant
computes.

Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index cdca497ef8db..c0c00696599b 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -890,7 +890,8 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
 }
 
 static bool zswap_compress(struct folio *folio, long index,
-			   struct zswap_entry *entry, struct zswap_pool *pool)
+			   struct zswap_entry *entry, struct zswap_pool *pool,
+			   bool wb_enabled)
 {
 	struct zswap_comp_ctx *comp_ctx;
 	struct scatterlist input, output;
@@ -942,12 +943,8 @@ static bool zswap_compress(struct folio *folio, long index,
 	 * to the active LRU list in the case.
 	 */
 	if (comp_ret) {
-		rcu_read_lock();
-		if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
-			rcu_read_unlock();
+		if (!wb_enabled)
 			goto unlock;
-		}
-		rcu_read_unlock();
 		comp_ret = 0;
 		dlen = PAGE_SIZE;
 		dst = kmap_local_folio(folio, index * PAGE_SIZE);
@@ -1532,7 +1529,8 @@ static void shrink_worker(struct work_struct *w)
 
 static bool zswap_store_page(struct folio *folio, long index,
 			     struct obj_cgroup *objcg,
-			     struct zswap_pool *pool)
+			     struct zswap_pool *pool,
+			     bool wb_enabled)
 {
 	swp_entry_t page_swpentry = folio_swap_entry(folio, index);
 	struct zswap_entry *entry, *old;
@@ -1545,7 +1543,7 @@ static bool zswap_store_page(struct folio *folio, long index,
 		return false;
 	}
 
-	if (!zswap_compress(folio, index, entry, pool))
+	if (!zswap_compress(folio, index, entry, pool, wb_enabled))
 		goto compress_failed;
 
 	/*
@@ -1624,6 +1622,7 @@ bool zswap_store(struct folio *folio)
 	struct mem_cgroup *memcg = NULL;
 	struct zswap_pool *pool;
 	bool ret = false;
+	bool wb_enabled;
 	long index;
 
 	VM_WARN_ON_ONCE(!folio_test_locked(folio));
@@ -1658,8 +1657,12 @@ bool zswap_store(struct folio *folio)
 		mem_cgroup_put(memcg);
 	}
 
+	rcu_read_lock();
+	wb_enabled = mem_cgroup_zswap_writeback_enabled(folio_memcg(folio));
+	rcu_read_unlock();
+
 	for (index = 0; index < nr_pages; ++index) {
-		if (!zswap_store_page(folio, index, objcg, pool))
+		if (!zswap_store_page(folio, index, objcg, pool, wb_enabled))
 			goto put_pool;
 	}
 
-- 
2.39.5

