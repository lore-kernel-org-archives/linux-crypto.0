Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324158;
	b=omt0KUK2ZrgxK/QDQUo+jK4Ch2EO32WDcirLmi+NStPXwqpvzD5S2gs1TPDfrmh/XIrD
	 TMA3+EFSywAXtFg01lzdLcn2J7b+ucOAXLd3yQVf0IGqY5nFFRTlEXrkDdCuX5Ot6j5Dd
	 6lGw7ul0S+wzh4rYScMKF+kczFGm5XbsgNbzaAeLxjwFawfW/bQcgp1vVYE9fG3I3nZwF
	 4Zi7oNgXWFWtVm0uAx0VBS/TrscaU3qBe03jWY0GGEvt/qqU5wn+7B+SOCj7pOqCsKVwS
	 mE9yM2PuHZgWlyKC673wLJ74RSpBlRNZ4AeJ+0gra3/+X1+8kbYE44LQjcXQEXKme5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dZ7BwNGJgsUvKZdsDNd0RAiFabw7J8lrUXEmJz6CxLw=;
	b=ekTyw7/PQDDJj0lqJLxn1p6ysZAuZxlkbTFOnnusWrqAX1ouSGAd1KH7LORv/th4JEwa
	 1WKdraPHIOmQGGn258pFtRaCwSfwb/S9Ww626RdnK+KUzcQ2iflBLLVjNYXwKB1fMtd18
	 bTq9+MEUCw0rRU8PHztUqa2lTpCuApGkH7t0aMdAtkK3TTQMOAd15FGfVJHDcUNbRlnXB
	 hH6WYPeyYlg/ZpB6C1C5Gw3fW9GBz/rYn9ga+bQFmH8v3J6QzW4T6SV1ik+1bWKnxayHk
	 BcjbyizMVZzMt6rLocJDsn+dU24HBm91Cw33yIWKK9Pd3YgbwOrq3CeK2C7aa/2cuwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qxypGacO;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14169606A6AD
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 08:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14169606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qxypGacO
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b7839816d1so576713c88.1
        for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 00:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324157; x=1797928957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dZ7BwNGJgsUvKZdsDNd0RAiFabw7J8lrUXEmJz6CxLw=;
        b=qxypGacOSfK5O7PSgT9Zqkk3+wdVRUruYfs2XHgUBL6IunxpJOzrCp9dWNT6QBEwt3
         Iz/1Q0xQLFZMfOR06t/anmwxJtQOac/wL1dqu4qKylcCWjg9ArcJ8pwd3sp+Fj0exYHZ
         GCSrKfV/CV2+WHaPkVJMaRGTDTcWdrqQzjoJTd9lUolxjcOesGQpcJE5HifdsHiiJKfx
         7uth8a/rX+T7Bc25HZc+mFNu2FE4O/9XmdRNpqxT5zikzrNP1VdItejM9VwO6+E8eZPO
         kp7oYvGparuMg1mu6sjp0ySUbrTJ0PexI2n6wDxyOzmgcP5zreLLSjrI9utB0ilyD+bp
         TPiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324157; x=1797928957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dZ7BwNGJgsUvKZdsDNd0RAiFabw7J8lrUXEmJz6CxLw=;
        b=NFpQoiU8BBVsZSFi2UmsP/Nr+h/MkKAQMxKvjzDqugo/UnlHOPkbOc+yA7/Kfgn5Ch
         DU/TEjHh8WDqLxKsz2IeTuxit3lDDDLJp4U6PdkjBxHgCQ72yYYtoR8TnRzEUZJLeByR
         PzxMaj4mY60gm467zHrCsDQPyaqU0hfyrXk5xQTN+OwJ9BHwFAVa/DxvWih7YMqUmiNM
         eC2l62NflbZqovRXSwWmz+AxoJ7Adsx6FZr9DJWoOCC1Kok4TDL1mauUeSuKE3qZz4vq
         c0Sbspr4sZLAD0eP3Q/bviaDU4DqtSsF05+dY/Rxn90h1xo6fNwd7H5TD+jtS0MMuGT2
         QJOg==
X-Forwarded-Encrypted: i=1; AL+hErGyv0L4dcrrz/iZfMqh7ET6j1EMpzOc+7MVnR4QqqJFhnC6xcR0cbZEyRDhUdOARoOjV9aeNz2bfPWJkvE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5+kUZ7vXRkVZ0a0yOzm6A3k8c0ONsKQsGxifQeTX55JpmozYK
	quAyTp5ywWGSzc9413yR6rXOFFOfKjfK0C5nzrL/M+0Lil3HHUglqwjd
X-Gm-Gg: AZFdTZeauJ+4jmXv43PrXTQNsvdEv3hebtXoabsUCQF7xHOr93jx3VUJsnCvc+wUk04
	bnMWotLW7rC7GErBJM6WpcRRVoFSJeZAEJwBz/+yLVc8V9MY3GC6gvH74kIZ50pofUTaZ7pJi8L
	rjA2ocMGipcr/7sFX/XSNg2q+n8KXQ6+maX6bixPegXB1diUCTQmpgqKo5+iKujrN4681LTieRV
	YzqMdpF7r0xzQsVmcw0/EngzohA0ec2d3jlmy0Kd9W0ngOSPoefUdYJ/nAY1s64g/3C2V1ncsL+
	B8JzxmVkKw4/yc+UkHc02vHjUBUs9Tmp+DWhRZrfvRiPE/ryCeEWYrbzG5UcbBp7IlquK4a3FAX
	glZGQhy5NsYq4wq0E6HYrFwoMqFtd7fjSl9euxQfyZCEVotv/rtfTDlu/ecYGJz/+k8cJWHS0IL
	tB2527K2797PJLDbEUQ6E2S8FIraOmWiv/2rMxPaWC3TFyh5r3dMqU6vn3wzm4b93MjxS6fgIEC
	/2nA6ncaU+ruELaN56rfuydoQTEh8WRFDJ5HUX/HR4yamocpuqy6GP+qPBNJlwa0ObP/R1hop31
	AElazyNXdw9RMujwwTY/mCqkvlIY3bGkEzAtXLbI5A==
X-Received: by 2002:a05:701a:cc20:20b0:190:8f72:445e with SMTP id a92af1059eb24-1b6252eaae7mr7403993c88.11.1797324156853;
        Tue, 15 Dec 2026 00:42:36 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:36 -0800 (PST)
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
Subject: [PATCH v7 10/10] mm: zswap: Batched zswap_compress() for storing large folios in batches
Date: Tue, 15 Dec 2026 00:42:16 -0800
Message-Id: <20261215084216.426-11-kanchanapsridhar2026@gmail.com>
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

A new batching implementation of zswap_compress() is provided for
compressors that do and do not support batching. This completes the
transformation of zswap_store_pages() to function at the level of a
batch of pages, rather than at the level of a single page in a large
folio.

The vectorized implementation of calling the earlier zswap_compress()
sequentially, one page at a time in zswap_store_pages(), is replaced
with this new version of zswap_compress() that accepts multiple pages to
compress as a batch.

When the crypto_acomp is used to set up the per-CPU acomp_ctx
during CPU onlining, the compressor's batch_size is obtained by calling:

  crypto_acomp_batch_size(acomp_ctx->acomp)

This is bounded by ZSWAP_MAX_BATCH_SIZE to limit the memory
overhead and to reflect the store batch constraint of max # of pages in
a batch. The clamped batch_size is stored in the per-CPU
acomp_ctx->comp.compr_batch_size.

As noted in previous commits in this series, ZSWAP_MAX_BATCH_SIZE
per-CPU compression buffers are available for sequential and batching
compression algorithms.

Regardless of compression batching, we always process large folios in
batches of ZSWAP_MAX_BATCH_SIZE.

If the compressor does not support batching, each page in the batch is
compressed sequentially. For batching compressors, up to
acomp_ctx->comp.compr_batch_size pages in the batch are compressed per
call to crypto_acomp_compress().

The batching implementation of zswap_compress() is broken into two
phases. The first phase calls crypto_acomp_compress() until all pages in
the batch have been compressed. If there is a compression error, the
folio's memcg's zswap writeback enabled status is queried and cached in
"struct zswap_store_context", which avoids costly memcg hierarchy
traversals in case of compression errors in subsequent batches, if the
folio is indeed writeback enabled. All existing error handling
functionality is preserved when processing a compress batch's errors.

When the first phase finishes, the compressed buffers and compressed
lengths for the batch are available in the acomp_ctx->comp.sg_table->sgl
scatterlists.

In the second phase of zswap_compress(), a new zswap_update_entries()
iterates through the (up to) ZSWAP_MAX_BATCH_SIZE SG lists in
acomp_ctx->comp.sg_table->sgl, allocates zsmalloc memory and copies all
compressed buffers to the compressed pool.

A significant zswap architectural change is that the batched
zswap_compress() incorporates Herbert's suggestion for SG lists to
represent the batch's inputs/outputs to interface with the crypto API
[1].

The introduction of zswap_update_entries() presents an opportunity to
optimize the task of storing a batch of compressed buffers. Subsequent
RFC patch series will be submitted to optimize this phase by replacing
zsmalloc with the SLUB allocator to improve zswap_store()/zswap_load()
latencies.

The batching framework introduced in this series improves zswap_store()
latency considerably, under stringent memory over-commit at scale, using
the real-world representative Silesia compression dataset, as the
performance testing data below demonstrates.

Performance validation methodology:
===================================
Validation was done with ZSTD as the zswap compressor, with mm-unstable
as of 12-12-2026 (Baseline: commit 596355856fa1) and with this patch
series.

These settings were used to minimize variation:

 - All cores were fixed to run at 2.4GHz with "performance" scaling
   governor.
 - Turbo boost was disabled.
 - CPU power-saving C-states restricted with:

     GRUB_CMDLINE_LINUX_DEFAULT="intel_idle.max_cstate=1 processor.max_cstate=1"

 After booting into each kernel:

  1) Enable PMD mTHP (only).

  2) Constrain the cgroup's memory.high.

  3) Run 2 warm-up iterations of usemem30 with Silesia. Don't use this
     data for benchmarking since sys time typically skews higher for
     initial runs.

  4) Next, run 10 benchmarking iterations of usemem30 with Silesia:
     - Log these high-level metrics: Sys time and individual usemem
       throughput.

  5) Benchmark summary data includes Sys time and Throughput components
     from the 10 iterations of usemem30:

     - Total Samples
     - Mean Value
     - Std Deviation
     - CoV (Variance): Coefficient of variation (relative standard
       deviation) measures spread relative to the mean rather than
       statistical variance.

 All experiments were run without the zswap shrinker enabled, and with
 default vm.swappiness of 60. An LLM was used to help generate the
 benchmarking and data processing scripts.

 Validation platform:
 --------------------
 Intel Xeon Sapphire Rapids bare-metal instance with:
 - 48 physical cores
 - 190G RAM
 - 200G SWAP disk partition

Performance validation with ZSTD on Intel Sapphire Rapids:
==========================================================
 100% memory over-commit, 2048kB mTHP enabled.
 =============================================
 Workload: 30 concurrent usemem processes, each allocates 6G, and copies
 the Silesia dataset into the allocated memory.

 The original usemem creates synthetic data, which compresses to one
 size uniformly, which is not representative of real world workloads. To
 study how zswap compress batching works in realistic scenarios,
 benchmarking was done with a locally modified version of usemem that
 does the following if a --read-silesia option is set: it reads the
 combined Silesia compression dataset [2], which is ~202.12 MiB. After
 each of the 30 usemem processes allocates 6G, it fills the allocated
 bytes with copies of the Silesia dataset. Hence, we get realistic data
 being compressed/swapped out and swapped in. This helps to quantify the
 realistic performance benefit of zswap compress batching at scale.

usemem30 with Silesia dataset at 100% over-commit:
  usemem -w --read-silesia -O -b 5 -s 10 -n 30 6g
  Cgroup memory.high: 90G
  zswap max_pool_percent: 50%
  zswap compressor: ZSTD
  mTHP enabled: 2048kB

                         before          after
 ----------------------------------------------
 Workload metrics (Average across 10 iterations):

 Sys time (sec)      3,710.4901     3,698.1512
 CoV Sys time             0.69%	         0.67%
 Throughput (KB/s)       63,705	        63,815
 CoV Throughput           0.86%	         0.80%
 zswap_store()       2,265.9400	    2,262.5814
   aggregate
   latency (sec)
 CoV zswap_store()        0.03%          0.03%
   latency

 zswap_store() latency distribution - PMD folios:
 Average (us)        15,850.314     15,772.051
 p50 (us)            16,713.317	    16,638.863
 p95 (us)            20,199.495	    20,106.987
 p99 (us)            20,543.885	    20,442.296
 Calls                  922,607	       922,600

 zswap_store() latency distribution - 4K folios:
 Average (us)            29.203         29.345
 p50 (us)                29.114	        29.283
 p95 (us)                31.709	        31.817
 p99 (us)                33.509	        33.642
 Calls              275,170,246	   275,162,578

 Note:
   zswap_store() bpftrace latency runs were done separately, so as to
   not allow bpftrace overhead to skew workload level metrics
   (Sys time/Throughput).

 CoV (Variance):
   Coefficient of variation (relative standard deviation) measures
   spread relative to the mean rather than statistical variance.

Conclusions:
============
 The v7 data demonstrates how the low-level zswap_store() bptrace
 latency savings posted in earlier versions translate to performance
 improvements at the system level and workload level. Performance
 validation is done at scale with 30 concurrent usemem processes, with
 Sys time and Throughput being the key high-level metrics.

 The immediate benefit of zswap compress batching is saving CPU compute
 cycles, that can imply lower power consumption and existing kernel
 optimizations with reduced CPU compute cycles spent in critical
 paths. This patch-series delivers modest throughput improvements.

 As other kernel components related to mTHP become more efficient, the
 net realized performance benefit can only be better with this
 patch-series than without, given the significant Sys time reduction
 with zswap store and compress batching, when compressing the Silesia
 compression data corpus that is representative of real-world
 workloads.

 The batching framework established in this series allows us to make
 locking and bulk-processing improvements in each stage of
 zswap_store(). One of the ideas that has shown very promising results
 is to replace zsmalloc with SLUB compressed caches and an RFC will be
 submitted separately for this idea, that directly optimizes
 zswap_update_entries(), where compressed buffers can be binned based on
 size and bulk allocated from SLUB.

 The speedup with zswap store batching of large folios has a propelling
 effect on other parts of mm, especially, by enabling large folios to be
 swapped out without splitting, as the higher-order folio vmstat data
 shows. This enables other mm components that are optimized for large
 folios, such as munmap(), folio refcounts/mapcounts updates, PTE
 invalidation upon freeing memory, zswap_invalidate(); which benefit
 from xarray offsets/range continuity. As a result, subsequent large
 folio swapouts are more likely to find contiguous swap slots, there are
 fewer large folio splits during reclaim (as the v4 data with 1024kB
 mTHP demonstrates) and the cycle continues. This directly contributes
 to more memory over-commit opportunity.

Architectural considerations for the zswap batching framework:
==============================================================
The zswap batching framework is designed to be hardware-agnostic.
It can be leveraged by any hardware accelerator or software-based
compressor.

Potential future clients of the batching framework:
===================================================
This patch-series demonstrates the performance benefits of compression
batching when used in zswap_store() of large folios. Compression
batching can be used for other use cases such as batching compression in
zram, batch compression of different folios during reclaim, kcompressd,
file systems, etc. Decompression batching can be used to improve
efficiency of zswap writeback (Thanks Nhat for this idea), batching
decompressions in zram, etc.

[1]: https://lore.kernel.org/all/aJ7Fk6RpNc815Ivd@gondor.apana.org.au/T/#m99aea2ce3d284e6c5a3253061d97b08c4752a798
[2]: https://wanos.co/assets/silesia.tar

Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 367 +++++++++++++++++++++++++++++++++++++++++------------
 1 file changed, 283 insertions(+), 84 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 26f08f143b6a..ddbab2f1d5a8 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -38,6 +38,7 @@
 #include <linux/xarray.h>
 #include <linux/list_lru.h>
 #include <linux/zsmalloc.h>
+#include <linux/prefetch.h>
 
 #include "swap.h"
 #include "internal.h"
@@ -149,10 +150,22 @@ struct zswap_acomp_req {
 	struct mutex mutex;
 };
 
-/* The compression mutex also protects the output buffer. */
+/*
+ * The compression mutex also protects the output buffer(s).
+ *
+ * @compr_batch_size: The max batch size of the compression algorithm,
+ *                    bounded by ZSWAP_MAX_BATCH_SIZE.
+ *
+ * @sgl: Array of ZSWAP_MAX_BATCH_SIZE scatterlists for batch compression.
+ *       As part of the zswap_pool's per-CPU "struct crypto_acomp_ctx", each
+ *       scatterlist in @sgl is statically mapped to the dst @buffers at pool
+ *       creation time for fast per-CPU processing of batch compressed data.
+ */
 struct zswap_comp_ctx {
 	struct zswap_acomp_req areq;
-	u8 *buffer;
+	u8 compr_batch_size;
+	struct scatterlist sgl[ZSWAP_MAX_BATCH_SIZE];
+	u8 *buffers[ZSWAP_MAX_BATCH_SIZE];
 };
 
 /* Separate requests, so that decompression does not wait for compression. */
@@ -235,6 +248,9 @@ struct zswap_store_context {
 	unsigned long folio_start;
 	int nid;
 	u8 nr_pages;
+	bool wb_enabled;
+	struct zswap_comp_ctx *comp_ctx;
+	struct zs_pool *zs_pool;
 	struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
 };
 
@@ -296,6 +312,8 @@ static void __zswap_pool_empty(struct percpu_ref *ref);
 
 static void acomp_ctx_free(struct crypto_acomp_ctx *acomp_ctx)
 {
+	u8 i;
+
 	if (!acomp_ctx)
 		return;
 
@@ -314,8 +332,12 @@ static void acomp_ctx_free(struct crypto_acomp_ctx *acomp_ctx)
 
 	acomp_ctx->acomp = NULL;
 
-	kfree(acomp_ctx->comp.buffer);
-	acomp_ctx->comp.buffer = NULL;
+	for (i = 0; i < ZSWAP_MAX_BATCH_SIZE; ++i) {
+		kfree(acomp_ctx->comp.buffers[i]);
+		acomp_ctx->comp.buffers[i] = NULL;
+	}
+
+	acomp_ctx->comp.compr_batch_size = 0;
 }
 
 static struct zswap_pool *zswap_pool_create(char *compressor)
@@ -871,7 +893,9 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
 {
 	struct zswap_pool *pool = hlist_entry(node, struct zswap_pool, node);
 	struct crypto_acomp_ctx *acomp_ctx = per_cpu_ptr(pool->acomp_ctx, cpu);
+	int nid = cpu_to_node(cpu);
 	int ret = -ENOMEM;
+	u8 i;
 
 	/*
 	 * To handle cases where the CPU goes through online-offline-online
@@ -882,15 +906,11 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
 		return 0;
 	}
 
-	acomp_ctx->comp.buffer = kmalloc_node(PAGE_SIZE, GFP_KERNEL, cpu_to_node(cpu));
-	if (!acomp_ctx->comp.buffer)
-		return ret;
-
 	/*
 	 * In case of an error, crypto_alloc_acomp_node() returns an
 	 * error pointer, never NULL.
 	 */
-	acomp_ctx->acomp = crypto_alloc_acomp_node(pool->tfm_name, 0, 0, cpu_to_node(cpu));
+	acomp_ctx->acomp = crypto_alloc_acomp_node(pool->tfm_name, 0, 0, nid);
 	if (IS_ERR(acomp_ctx->acomp)) {
 		pr_err("could not alloc crypto acomp %s : %pe\n",
 				pool->tfm_name, acomp_ctx->acomp);
@@ -898,10 +918,37 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
 		goto fail;
 	}
 
+	/*
+	 * Constrain the crypto algorithm's batch size by ZSWAP_MAX_BATCH_SIZE,
+	 * store this in the per-CPU zswap_comp_ctx's @compr_batch_size.
+	 */
+	acomp_ctx->comp.compr_batch_size = min(ZSWAP_MAX_BATCH_SIZE,
+					       crypto_acomp_batch_size(acomp_ctx->acomp));
+
 	ret = zswap_acomp_req_init(&acomp_ctx->comp.areq, acomp_ctx->acomp);
 	if (ret)
 		goto req_fail;
 
+	/*
+	 * Allocate ZSWAP_MAX_BATCH_SIZE dst buffers for all compressors.
+	 */
+	for (i = 0; i < ZSWAP_MAX_BATCH_SIZE; ++i) {
+		acomp_ctx->comp.buffers[i] = kmalloc_node(PAGE_SIZE, GFP_KERNEL, nid);
+		if (!acomp_ctx->comp.buffers[i]) {
+			ret = -ENOMEM;
+			goto fail;
+		}
+	}
+
+	sg_init_table(acomp_ctx->comp.sgl, ZSWAP_MAX_BATCH_SIZE);
+
+	/*
+	 * Statically map the per-CPU destination buffers to the per-CPU
+	 * SG lists; crucial for performance.
+	 */
+	for (i = 0; i < ZSWAP_MAX_BATCH_SIZE; ++i)
+		sg_set_buf(&acomp_ctx->comp.sgl[i], acomp_ctx->comp.buffers[i], PAGE_SIZE);
+
 	/* Skip the per-CPU request when decompression can use the stack. */
 	if (acomp_is_async(acomp_ctx->acomp)) {
 		ret = zswap_acomp_req_init(&acomp_ctx->decomp, acomp_ctx->acomp);
@@ -918,88 +965,228 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
 	return ret;
 }
 
-static bool zswap_compress(struct folio *folio, long index,
-			   struct zswap_entry *entry, struct zswap_pool *pool)
+/*
+ * zswap_update_entries() is called only when all pages in a store batch have
+ * been successfully compressed (subsumes the writeback_enabled fallback in case
+ * of compress errors). The only error that can occur in this phase is zs_malloc
+ * allocation failure, upon which an error status is returned to
+ * zswap_store_pages().
+ */
+static inline bool zswap_update_entries(struct zswap_store_context *zc)
 {
-	struct zswap_comp_ctx *comp_ctx;
-	struct scatterlist input, output;
-	int comp_ret = 0, alloc_ret = 0;
-	unsigned int dlen = PAGE_SIZE;
-	gfp_t gfp;
-	u8 *dst;
-	bool mapped = false;
+	gfp_t gfp = GFP_NOWAIT | __GFP_NORETRY | __GFP_HIGHMEM | __GFP_MOVABLE;
+	struct zswap_entry *entry;
+	struct scatterlist *sg;
+	unsigned int dlen;
+	u8 batch_iter;
+	u8 *buf;
+	int err;
+
+	/* Caller should ensure that each dst sg->length is > 0. */
+	for (batch_iter = 0; batch_iter < zc->nr_pages; ++batch_iter) {
+		sg = &zc->comp_ctx->sgl[batch_iter];
+		entry = zc->entries[batch_iter];
+		dlen = sg->length;
+
+		prefetchw(entry);
+
+		if (unlikely(dlen == PAGE_SIZE)) {
+			buf = kmap_local_folio(zc->folio,
+					(zc->folio_start + batch_iter) * PAGE_SIZE);
+			err = zs_store(zc->zs_pool, &entry->handle, buf, dlen, gfp, entry->nid);
+			kunmap_local(buf);
+		} else {
+			buf = zc->comp_ctx->buffers[batch_iter];
+			err = zs_store(zc->zs_pool, &entry->handle, buf, dlen, gfp, entry->nid);
+		}
 
-	comp_ctx = &raw_cpu_ptr(pool->acomp_ctx)->comp;
-	mutex_lock(&comp_ctx->areq.mutex);
+		if (unlikely(err)) {
+			if (err == -ENOSPC)
+				zswap_reject_compress_poor++;
+			else
+				zswap_reject_alloc_fail++;
 
-	dst = comp_ctx->buffer;
-	sg_init_table(&input, 1);
-	sg_set_folio(&input, folio, PAGE_SIZE, index * PAGE_SIZE);
+			return false;
+		}
 
-	sg_init_one(&output, dst, PAGE_SIZE);
-	acomp_request_set_params(comp_ctx->areq.req, &input, &output,
-				 PAGE_SIZE, dlen);
+		entry->length = dlen;
+	}
+
+	return true;
+}
+
+/*
+ * zswap_compress() batching implementation for sequential and batching
+ * compressors.
+ *
+ * Description:
+ * ============
+ * Compress multiple @zc->nr_pages in @zc->folio starting from the
+ * @zc->folio_start index in batches of @nr_batch_pages; the latter
+ * representing the lesser of the @zc->nr_pages to be batch compressed and the
+ * compressor's batch size.
+ *
+ * @zc->nr_pages can be in (1, ZSWAP_MAX_BATCH_SIZE] even if the compressor does
+ * not support batching.
+ *
+ * If @nr_batch_pages is 1, each page is compressed sequentially.
+ *
+ * If @nr_batch_pages is > 1, the compressor may use batching to optimize
+ * compression.
+ *
+ * In all cases, the store processing that needs to happen post-compression
+ * occurs in batches of @zc->nr_pages. Error handling is minimal, mostly to
+ * update zswap statistics, with catch-all cleanup for the batch occuring in the
+ * @store_pages_failed label in zswap_store_pages().
+ */
+static bool zswap_compress(struct zswap_store_context *zc)
+{
+	u8 nr_batch_pages, batch_start, comp_batch_iter;
+	struct scatterlist *sg, *dst_sg;
+	bool dlen_err, last_sg;
+	unsigned int slen;
+	int err, dlen;
 
 	/*
-	 * it maybe looks a little bit silly that we send an asynchronous request,
-	 * then wait for its completion synchronously. This makes the process look
-	 * synchronous in fact.
-	 * Theoretically, acomp supports users send multiple acomp requests in one
-	 * acomp instance, then get those requests done simultaneously. but in this
-	 * case, zswap actually does store and load page by page, there is no
-	 * existing method to send the second page before the first page is done
-	 * in one thread doing zswap.
-	 * but in different threads running on different cpu, we have different
-	 * acomp instance, and compression and decompression use separate
-	 * requests, so multiple threads can do (de)compression in parallel.
+	 * @nr_batch_pages is constrained by the per-CPU comp_ctx's compressor
+	 * batch size and the @zc->nr_pages in this store batch.
 	 */
-	comp_ret = crypto_wait_req(crypto_acomp_compress(comp_ctx->areq.req),
-				   &comp_ctx->areq.wait);
-	dlen = comp_ctx->areq.req->dlen;
-	if (!comp_ret) {
-		if (dlen == PAGE_SIZE)
-			comp_ret = -ENOSPC;
-		else if (WARN_ON_ONCE(!dlen || dlen > PAGE_SIZE))
-			comp_ret = -EINVAL;
-	}
+	nr_batch_pages = min(zc->comp_ctx->compr_batch_size, zc->nr_pages);
 
 	/*
-	 * If a page cannot be compressed into a size smaller than PAGE_SIZE,
-	 * save the content as is without a compression, to keep the LRU order
-	 * of writebacks.  If writeback is disabled, reject the page since it
-	 * only adds metadata overhead.  swap_writeout() will put the page back
-	 * to the active LRU list in the case.
+	 * Compress the @nr_pages in @folio starting at index @folio_start
+	 * in batches of @nr_batch_pages.
 	 */
-	if (comp_ret) {
-		if (!folio_memcg_zswap_writeback_enabled(folio))
-			goto unlock;
+	for (batch_start = 0; batch_start < zc->nr_pages;
+	     batch_start += nr_batch_pages) {
+		/*
+		 * Clamp the last iteration's batch size if the compressor's
+		 * batch_size does not evenly divide @zc->nr_pages.
+		 * @slen indicates the total source length bytes for
+		 * @nr_batch_pages.
+		 */
+		nr_batch_pages = min(nr_batch_pages, zc->nr_pages - batch_start);
+		slen = nr_batch_pages * PAGE_SIZE;
 
-		comp_ret = 0;
-		dlen = PAGE_SIZE;
-		dst = kmap_local_folio(folio, index * PAGE_SIZE);
-		mapped = true;
+		/*
+		 * Send @nr_batch_pages to crypto_acomp for compression:
+		 *
+		 * These pages are in @zc->folio's range of indices in the
+		 * interval:
+		 *     [@zc->folio_start + @batch_start,
+		 *      @zc->folio_start + @batch_start + @nr_batch_pages).
+		 *
+		 * The source folio pages in the batch are directly submitted to
+		 * crypto_acomp via acomp_request_set_src_folio().
+		 */
+		acomp_request_set_src_folio(zc->comp_ctx->areq.req, zc->folio,
+				(zc->folio_start + batch_start) * PAGE_SIZE,
+				slen);
+
+		dst_sg = &zc->comp_ctx->sgl[batch_start];
+		for (comp_batch_iter = 0; comp_batch_iter < nr_batch_pages; ++comp_batch_iter)
+			dst_sg[comp_batch_iter].length = PAGE_SIZE;
+
+		last_sg = (batch_start + nr_batch_pages == ZSWAP_MAX_BATCH_SIZE);
+		sg_mark_end(dst_sg + nr_batch_pages - 1);
+
+		/*
+		 * The per-CPU @zc->comp_ctx->sgl scatterlists are statically
+		 * mapped to the per-CPU dst @buffers at pool creation time.
+		 * There are ZSWAP_MAX_BATCH_SIZE per-CPU SG lists and dst
+		 * buffers allocated for all compressors.
+		 */
+		acomp_request_set_dst_sg(zc->comp_ctx->areq.req, dst_sg, slen);
+
+		err = crypto_wait_req(crypto_acomp_compress(zc->comp_ctx->areq.req),
+				      &zc->comp_ctx->areq.wait);
+
+		if (!last_sg)
+			sg_unmark_end(dst_sg + nr_batch_pages - 1);
+
+		dlen_err = false;
+		/*
+		 * For each output SG list in @zc->comp_ctx->sgl, the
+		 * @sg->length should be set to either the page's compressed
+		 * length (success), or its negative value compression error.
+		 */
+		for (comp_batch_iter = 0; comp_batch_iter < nr_batch_pages; ++comp_batch_iter) {
+			sg = &dst_sg[comp_batch_iter];
+			dlen = (int)sg->length;
+
+			if (likely(!err && dlen > 0 && dlen < (int)PAGE_SIZE))
+				continue;
+
+			if (dlen == (int)PAGE_SIZE)
+				dlen = -ENOSPC;
+			else if (WARN_ON_ONCE(!dlen || dlen > (int)PAGE_SIZE))
+				dlen = -EINVAL;
+
+			/*
+			 * If a page cannot be compressed into a size smaller
+			 * than PAGE_SIZE, save the content as is without a
+			 * compression, to keep the LRU order of writebacks.  If
+			 * writeback is disabled, reject the page since it only
+			 * adds metadata overhead. swap_writeout() will put the
+			 * page back to the active LRU list in the case.
+			 */
+			if (dlen < 0) {
+				if (!zc->wb_enabled) {
+					zc->wb_enabled = folio_memcg_zswap_writeback_enabled(zc->folio);
+					if (!zc->wb_enabled) {
+						if (!err)
+							sg->length = dlen;
+						goto compress_error;
+					}
+				}
+
+				dlen_err = true;
+				sg->length = PAGE_SIZE;
+			}
+		}
+
+		if (unlikely(err && !dlen_err))
+			goto compress_error;
 	}
 
-	gfp = GFP_NOWAIT | __GFP_NORETRY | __GFP_HIGHMEM | __GFP_MOVABLE;
-	alloc_ret = zs_store(pool->zs_pool, &entry->handle, dst, dlen, gfp,
-			     folio_nid(folio));
-	if (alloc_ret)
-		goto unlock;
+	return zswap_update_entries(zc);
 
-	entry->length = dlen;
+compress_error:
+	/*
+	 * When zswap writeback is not enabled for @zc->folio, we count only the
+	 * first occurrence of (!sg->length || sg->length > (int)PAGE_SIZE) in
+	 * the zswap rejection counters. All other cases of negative error codes
+	 * written by batching compressors into the sg->lengths for the batch
+	 * are counted in the rejection counters. This meets/exceeds the
+	 * existing accounting accuracy of compress errors for a folio before it
+	 * is rejected by zswap.
+	 */
+	dlen_err = false;
+	for (comp_batch_iter = 0; comp_batch_iter < nr_batch_pages; ++comp_batch_iter) {
+		sg = &dst_sg[comp_batch_iter];
+		dlen = (int)sg->length;
+
+		if (dlen < 0) {
+			dlen_err = true;
+			if (dlen == -ENOSPC)
+				zswap_reject_compress_poor++;
+			else
+				zswap_reject_compress_fail++;
+		}
+	}
 
-unlock:
-	if (mapped)
-		kunmap_local(dst);
-	if (comp_ret == -ENOSPC || alloc_ret == -ENOSPC)
-		zswap_reject_compress_poor++;
-	else if (comp_ret)
-		zswap_reject_compress_fail++;
-	else if (alloc_ret)
-		zswap_reject_alloc_fail++;
-
-	mutex_unlock(&comp_ctx->areq.mutex);
-	return comp_ret == 0 && alloc_ret == 0;
+	/*
+	 * For cases where crypto_acomp_compress() fails before setting
+	 * sg->lengths.
+	 */
+	if (!dlen_err) {
+		if (err == -ENOSPC)
+			zswap_reject_compress_poor++;
+		else
+			zswap_reject_compress_fail++;
+	}
+
+	return false;
 }
 
 static bool __zswap_decompress(struct zswap_entry *entry,
@@ -1717,11 +1904,19 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 
 	zswap_init_entries(zc, pool, objcg);
 
-	for (i = 0; i < zc->nr_pages; ++i) {
-		if (!zswap_compress(zc->folio, zc->folio_start + i,
-				    zc->entries[i], pool))
-			goto store_pages_failed;
-	}
+	/*
+	 * Locking the comp_ctx mutex once per store batch results in better
+	 * performance as compared to locking per compress batch.
+	 */
+	zc->comp_ctx = &raw_cpu_ptr(pool->acomp_ctx)->comp;
+	mutex_lock(&zc->comp_ctx->areq.mutex);
+
+	ret = zswap_compress(zc);
+
+	mutex_unlock(&zc->comp_ctx->areq.mutex);
+
+	if (unlikely(!ret))
+		goto store_pages_failed;
 
 	ret = zswap_tree_stores(zc, pool, objcg);
 
@@ -1787,10 +1982,14 @@ bool zswap_store(struct folio *folio)
 		mem_cgroup_put(memcg);
 	}
 
+	zc.zs_pool = pool->zs_pool;
+
 	/*
-	 * Store the folio in batches of ZSWAP_MAX_BATCH_SIZE. This gives better
-	 * performance than invoking zswap_store_pages() per-page, due to cache
-	 * locality of working set structures.
+	 * Store the folio in batches of ZSWAP_MAX_BATCH_SIZE, where the pages
+	 * in the batch are compressed in batches of the compressor's
+	 * batch_size. This gives better performance than invoking
+	 * zswap_store_pages() per-page, due to cache locality of working set
+	 * structures.
 	 */
 	for (start = 0; start < nr_pages; start += ZSWAP_MAX_BATCH_SIZE) {
 		end = min(start + ZSWAP_MAX_BATCH_SIZE, nr_pages);
-- 
2.39.5

