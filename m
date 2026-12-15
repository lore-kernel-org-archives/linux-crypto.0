Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324144;
	b=byAhG2UPH03F5TI8cR3Zbp0VrqKHyS3YwE6lCeR1t6G3wWT0QRQ8SQvJm6g3olJjasq5
	 Ym2sjsvw+vO+sgtYSq51jhSSjfQqrbkBOSCnvINQhY91IMDtxcLZVFuALxuSbS8MiMMDE
	 afivH5GeqARRmhtNtiSJ4hFYYqvl4try6v4NOd9uppG1lTU9PJvRHqsRwNf8PYXcFa2qo
	 Vk8TMHzJQlwLTiT9ja4yZZ0QW/PVNjfAQYKTiEqJgrgmnCh0AVgUgyOEQe7EJcBwVcxam
	 nm0+k4oV0TpFpXr9vx2hSrd+3zCnVEH0sUA0slC1Mgn8+Z/J8SxT2TifV359QexSgWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wDEMVwgUlvqaoE97lppgCeYqqgUrz/hOX+1CiXl/2Nc=;
	b=VPAdBydgngkqVG6NG8sRPDTHkzMfkRctWBgMY2YfsKu5mfmu0LUVUnBBX7OmPMCoJre2
	 9ZddIQEr6JvyNllFgjM4CnsoVPnjftKOWaAdxVdlBKWq6v9LOd7DEVfgUDa5i2dPWjy0s
	 Bww/fc1OnAqkiMuquGekz2qMaQq1ru+A+JtdEAqE6pud3FI2DwXeVBTVAcXlIM6mWJeXR
	 0yFdc6OofkLgUdplWcitS2NcMRc9zg45wV1QqQ8PgsFReJpZNZNUSX8yYByXpAGmU/eHj
	 U+bPg6Jq3p5jxZkJWORU/xB+xJtz/qDzqugD+jm/6/ddWjnbEIJxs0qZek4ckuqR7og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lsfftxcv;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22365606A324
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 08:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22365606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lsfftxcv
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a456f1491so736528eec.1
        for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 00:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324143; x=1797928943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wDEMVwgUlvqaoE97lppgCeYqqgUrz/hOX+1CiXl/2Nc=;
        b=lsfftxcvLnHpIjetGQLs+4WwDVBbCWRTeBPtAGdTv3AbQ/EI6+ICGqzWlSURuXsfDp
         oFmITqisfeZChuOf9orv4vf6jqiqgE17i2Go/RM1oQUhO48h5DIgE7Ugd7xjOKyBhNdu
         pAqMzQqwGFsYtHMjHB3tITFvzf8t5N+hCmw3tGfp3fKIoFURa0YBdPNL15tnPPnI0s8I
         8cuLXg2oULQn8KEV0deyd6fd8STexuUDkeG22k1fAF9+LVcrSpnZt+xRpopH5CZOq2ZK
         pnJrheir+wHEWYTny8p2gLhj4jH5GkP5HnfYRCOwd+Kc5KWyHVVygmP49NwzrZUIcMeK
         K89g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324143; x=1797928943;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wDEMVwgUlvqaoE97lppgCeYqqgUrz/hOX+1CiXl/2Nc=;
        b=f4vVECRZdMjV6Lnj8MIcqsu3Ej61SkFcaN7mj7Ub3GFFimc/qXeWeIVzaEluEzqU61
         /lis+0wUqsY3Q4vBGFf8gL16MdHe29kY/05qYGOzqy3zLoFYA0ayoeNBqrMRGdnBTjPQ
         P+66aJQVEY36Qz/GRQ7te2wtCOvwc9YJ41oPPfBTst3xl6wROyspRwTw17ZDpEr5jNPC
         JFFgSfU++Ex7AuhzDzPXhnipru4CAjOfelw2N9HkEYKmoSf8OD+MXwlzO7cjADOI4G4C
         lY0b7y77hXtNoxtrbzdtMTUOpInDYqRX+IQ4AQo908W6tM/pwQWSl2msGobhMPR1V5jr
         ODPA==
X-Forwarded-Encrypted: i=1; AL+hErF2vWmK+xrvrPQX5jQnSbmU65dvBpZVXDglnxuBFR0jnkIeB3Qc8xHYew2+THvqaTQGS+VGHjdPsOCG3Ho=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtsqSSEwNMXJMmCoQxI6cAtxBqcRMUL0RFBv5yzYqsSKyB+4nX
	VkMk4/fk2IAQVGzVHgs3NgcflM5YOlOB+SabqfikBZdHkBqK/oq5YExdbgEtOg==
X-Gm-Gg: AZFdTZeI5KkuuWhBV1ctk7Qjal6PilystOMOTVroBsDmdhVJ9TRWFAwYbf3X5a+OUKY
	HlME8mECNo1JERxnr6VWFGIyb05HlaLL77wt12H8ZlRIfhvVzs+l5ZNkufZiXxujoSv4IRqT4ZF
	6pcJEWiaOrmaIsYpdGthyMMKOZUIjBNSvD6otDjpic893U2N1+xeBnW/dVvlJW5l7JW4KjSlBfG
	l0gzl/nhLg6iSUADelSmN8HRbMSDnE/TMwxMZfcfv92Gn9JN07Izfe0mJ7qtXAZqz/Y1/C1dklA
	2sMQAs/P4FThkxh5Otvh3J0o2s1ICYzt5uVYNF3DkAeU3duOdGVwxrvwr2ftRTaQ063sUBRRD9q
	1k+8wWuYgIynsB4q2JF+P33t99/OY8UA7HqCEiJUm9GpoHpz+34LElwYemiu9i+sHdTesAYcsIX
	/jfmR9ndm/oyvNyI9gXzcnxw3eh61d0JKFFXpIuxBnWJJxwRr5JFZ73sQDtu+DbT9/ZPP4GWCXx
	Th3BGLWPpMydHiEJZl9NpVyoJ8YC/k5jA0rr1mjgWjd66RzvDbMmVqTyA+xh1BK9N3JXBOsLtfa
	lgfGBRz5xU6KcHK3LJkQxae3r+ZO9rsrCACQv49tMw==
X-Received: by 2002:a05:7300:8ba9:b0:389:d22b:8c52 with SMTP id 5a478bee46e88-38a40a6c6e1mr1812261eec.13.1797324142798;
        Tue, 15 Dec 2026 00:42:22 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:22 -0800 (PST)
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
Subject: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
Date: Tue, 15 Dec 2026 00:42:06 -0800
Message-Id: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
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


v7: Batched zswap_store() framework with compression batching
=============================================================

This series is a spin-off of "v14: zswap compression batching with optimized
iaa_crypto driver" [1], and focuses on the generic crypto_acomp and zswap
compression batching enablers. Resuming work on this series following a gap
since v14 (January 2026). Please note that my email address and affiliation have
changed from kanchana.p.sridhar@intel.com to kanchanapsridhar2026@gmail.com. I
have retained the original Intel sign-offs on prior patches for historical
attribution while signing off v7 of this series with my current address.

Prior versions of this series unambiguously demonstrated the latency gains with
the new batched zswap_store(), that includes both, store batching and compress
batching, through accurate zswap_store() bpftrace measurements and co-relating
this with the higher usemem30 workload level metrics such as Sys time and
Throughput. The bpftrace data also established clearly that store batching alone
was not sufficient for the latency gains: compress batching improves latency due
to various optimizations such as reduced locking, compact set up of SG lists for
crypto_acomp_compress() batching API, consolidated/localized error handling with
minimal state unwinding, caching of folio's writeback enabled status obtained
once, upon the first compression error on a large folio, for reuse in subsequent
batches of the same folio.

The main focus of v7 was to address Sashiko's and Yosry's comments, and stress
testing to quantify the performance improvements in workload level metrics and
zswap_store() bpftrace latency incrementally, using usemem30 with the Silesia
dataset [2].

This was done using an Intel Sapphire Rapids bare-metal instance with 48
physical cores and by running "usemem30", i.e., 30 concurrent usemem processes,
each of which allocates 10G for 10 iterations at scale under stringent 2x memory
over-commit constraints applied via cgroup memory.high.

The environment was set up to minimize performance jitter so we can understand
the system-level/workload-level advantages of zswap compression batching when
running workloads at scale.

To summarize the main contribution of this patch series: Batching is introduced
in zswap_store() of large folios: we carve out a large folio into batches of
ZSWAP_MAX_BATCH_SIZE (4 pages) for software compressors, and store each
batch. Moving the fundamental operations that need to be happen to store a page
to now work at the granularity of a batch offers opportunities to optimize them
from these perspectives:

1) Allocate all zswap entries for a batch upfront; do objcg and pool reference
   count increments and objcg zswap charging in bulk, for a batch. Compress 4
   pages at a time, store 4 pages at a time in the compressed pool.

2) Hence, we keep the working set for each of these core store functionalities
   to be focused on a batch, thereby minimizing cache evictions and benefiting
   from cache locality.

3) Along the lines of (1), we obtain the comp_ctx mutex lock once per batch,
   compress the batch, store all pages in that batch, and release the lock
   once.

4) Any zswap store functionality that works on a batch can potentially be
   optimized via bulk-processing/parallelized as a next step, to further improve
   performance.

Performance validation methodology:
===================================
Validation was done with ZSTD as the zswap compressor, with mm-unstable as of
12-12-2026 (Baseline: commit 596355856fa1) and with this patch series.

These settings were used to minimize variation:

 - All cores were fixed to run at 2.4GHz with "performance" scaling governor.
 - Turbo boost was disabled.
 - CPU power-saving C-states restricted with:

     GRUB_CMDLINE_LINUX_DEFAULT="intel_idle.max_cstate=1 processor.max_cstate=1"

 After booting into each kernel:

  1) Enable PMD mTHP (only).

  2) Constrain the cgroup's memory.high.

  3) Run 2 warm-up iterations of usemem30. Don't use this data for benchmarking
     since sys time typically skews higher for initial runs.

  4) Next, run 10 benchmarking iterations of usemem30:
     - Log these high-level metrics: Sys time and individual usemem throughput.

  5) Benchmark summary data includes Sys time and Throughput components from the
     10 iterations of usemem30:

     - Total Samples
     - Mean Value
     - Std Deviation
     - CoV (Variance): Coefficient of variation (relative standard
       deviation) measures spread relative to the mean rather than
       statistical variance.

  6) zswap_store() bpftrace latency runs were done separately, so as to not
     allow bpftrace overhead to skew workload level metrics
     (Sys time/Throughput).

     a) bpftrace script aggegrates nsec spent in zswap_store() calls.
     b) bpftrace script uses lhist windows: Much better accuracy than log2 hist:

        PMD folios lhist:
        /* 10000 us - 25000 us in 15 us steps (1000 buckets) */
        @zswap_higher_order_folio_store_ns = lhist($lat, 10000000, 25000000, 15000);

        Order-0 folios lhist:
        /* 0 - 500 us in 500 ns steps (1000 buckets) */
        @zswap_order0_folio_store_ns      = lhist($lat, 0, 500000, 500);

 All experiments were run without the zswap shrinker enabled, and with default
 vm.swappiness of 60. An LLM was used to help generate the benchmarking and data
 processing scripts.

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
 Workload: 30 concurrent usemem processes, each allocates 6G, and copies the
 Silesia dataset into the allocated memory:

 The original usemem creates synthetic data, which compresses to one size
 uniformly, which is not representative of real world workloads. To study how
 zswap compress batching works in realistic scenarios, benchmarking was done
 with a locally modified version of usemem that does the following if a
 --read-silesia option is set: it reads the combined Silesia compression
 dataset [2], which is ~202.12 MiB. After each of the 30 usemem processes
 allocates 6G, it fills the allocated bytes with copies of the Silesia dataset.
 Hence, we get realistic data being compressed/swapped out and swapped in.
 This helps to quantify the realistic performance benefit of zswap compress
 batching at scale.

 ===========================================================================
 Benchmarking results: usemem30 with Silesia dataset at 100% over-commit:
 ===========================================================================
   usemem -w --read-silesia -O -b 5 -s 10 -n 30 6g
   Cgroup memory.high: 90G
   zswap max_pool_percent: 50%
   zswap compressor: ZSTD
   mTHP enabled: 2048kB
 ===========================================================================
                                  mm-unstable              v7     Gain with
                                   12-12-2026                            v7
 ===========================================================================
 Workload metrics (Average across 10 iterations):
 ------------------------------------------------
 Sys time (sec)                    3,737.9983      3,698.1512        -1.07%
 CoV Sys time                           0.85%           0.67%       
 Throughput (KB/s)                     63,311          63,815        +0.80%
 CoV Throughput                         0.99%           0.80%       
 zswap_store() aggregate           2,285.2471      2,262.5814        -0.99%
  latency (sec)                                                  
 CoV zswap_store() latency              0.04%           0.03%       
                                                                 
 
 zswap_store() bpftrace latency distribution - PMD folios:
 --------------------------------------------------------- 
 Average (us)                      16,006.664      15,772.051        -1.47%
 p50 (us)                          16,883.760      16,638.863        -1.45%
 p95 (us)                          20,323.428      20,106.987        -1.06%
 p99 (us)                          20,689.746      20,442.296        -1.20%
 Calls                                922,601         922,600   
                                                 
 zswap_store() bpftrace latency distribution - 4K folios:
 -------------------------------------------------------- 
 Average (us)                          29.383          29.345        -0.13%
 p50 (us)                              29.310          29.283        -0.09%
 p95 (us)                              31.924          31.817        -0.34%
 p99 (us)                              33.835          33.642        -0.57%
 Calls                            275,147,524     275,162,578      
 ===========================================================================


 ===========================================================================
 vmstats & zswap stats (includes 2 warm-up iterations)
 
                             mm-unstable      zswap compress batching
                              12-12-2026                     v7
 ===========================================================================
 pswpin                                0                      0
 pswpout                               0                      0
 zswpin                      566,298,638            566,347,288
 zswpout                     897,003,053            897,051,901
 pgmajfault                  566,379,905            566,631,607
 2048kB-alloc                  1,107,120              1,107,121
 2048kB-zswpout                1,107,269              1,107,243
 2048kB-swpout                         0                      0
 2048kB-swpout-fallback                0                      0
 zswap_pool_total_size                 0                      0
 zswap_pool_limit_hit                  0                      0
 zswap_written_back_pages              0                      0
 memory.current                7,487,488              8,302,592
 memory.swap.current                   0                      0
 ===========================================================================

 
Analysis of performance improvements with zswap store batching and zswap
compress batching:
========================================================================

As v7 demonstrates, the batching of zswap_store() phases and compress batching
optimizations benefit zswap_store() latency overall. The benefits are
attributable firstly to the store batching framework added in patches 3-5, that
is fully utilized in patch 10 to improve zswap_compress() latency by giving it a
batch of pages to be compressed.

Gains seen from store batching alone (patches 3-5) are due to:

1) Fewer function calls: zswap_store_pages() called once every 4 pages, rather
   than per-page.
2) Batch allocation of zswap entries,
3) Batch objcg charging/referencing, pool reference increments.

Furthermore, the batch compression added in patch 10 improves latency for these
reasons:

a) Minimizes computes, especially conditionals. For e.g. crypto API that set
   things up for a batch, rather than for a page.
b) The working set is kept focused on batch-centric data pertaining to a handful
   of operations on the batch, to minimize cache evictions and benefit from
   cache locality.
c) Each block of compute in zswap_compress() is doing checks/state changes for a
   batch, which simplifies the architecture and allows us to build further
   optimizations.

The mechanisms used by batch compression to improve latency, are:

1) Per-CPU array of ZSWAP_MAX_BATCH_SIZE scatterlists that are statically
   mapped to compression dst buffers for that CPU, thereby minimizing local SG
   lists initialization, and using compact new crypto_acomp API introduced in
   patches 6-9 that set up an acomp_req's src/dst to be SG lists.

2) Patch 10 allocates ZSWAP_MAX_BATCH_SIZE destination buffers in the per-CPU
   acomp_ctx, for an added memory overhead of ~12 KB per-CPU. However, it allows
   us to not have to immediately call zs_store() with the compressed buffer, but
   instead continue to compress the next page. The hypothesis is that this
   minimizes cache evictions because we run a focused set of computes on a
   specific data set.

3) A one-shot zswap_update_entries() does all the zsmalloc handle allocation
   and copying for the batch. Here again, the working set is kept focused on
   batch-centric data.

4) Bulk accounting for the batch instead of per-page.

5) Single point error-handling in zswap_store_pages() to avoid conditionals, so
   as to not wash away batching gains.

6) By making zswap_compress() more efficient, we are able to lock the comp mutex
   per batch of ZSWAP_MAX_BATCH_SIZE (4) pages instead of per-page.

7) Optimize most-likely-to-succeed fast paths, move conditionals and error
   processing to less-likely code (which is also consolidated to a single error
   handling label).

8) The batching code doesn't proceed to the next stage of batch processing until
   this stage is successful for its specific functionality scope. This minimizes
   computes by failing a batch at the earliest error at functionality scope,
   rather than completing the full store loop per-page, only to re-wind upon an
   error in an intermediate page of a large folio.


Conclusions:
============
 The batching framework introduced in this series improves zswap_store() latency
 considerably, for PMD folios and order-0 folios, under stringent memory
 over-commit at scale, using the Silesia compression dataset representative of
 real-world workloads. 

 The v7 performance benchmarking data co-relates the low-level zswap_store()
 bptrace latency savings to performance improvements at the system level and
 workload level. Performance validation is done at scale with 30 concurrent
 usemem processes, with Sys time and Throughput being the key high-level
 metrics.

 The immediate benefit of zswap compress batching is saving CPU compute cycles,
 that can imply lower power consumption and existing kernel optimizations with
 reduced CPU compute cycles spent in critical paths. This patch-series delivers
 modest, consistent throughput improvements.

 As other kernel components related to mTHP become more efficient, the net
 realized performance benefit can only be better with this patch-series than
 without, given the significant Sys time reduction with zswap store and compress
 batching.

 The batching framework established in this series allows us to make locking and
 bulk-processing improvements in each stage of zswap_store(). One of the ideas
 that has shown very promising results is to replace zsmalloc with SLUB
 compressed caches and an RFC will be submitted separately for this idea, that
 directly optimizes zswap_update_entries(), where compressed buffers can be
 binned based on size and bulk allocated from SLUB.

 The speedup with zswap store batching of large folios has a propelling effect
 on other parts of mm, especially, by enabling large folios to be swapped out
 without splitting, as the higher-order folio vmstat data shows. This enables
 other mm components that are optimized for large folios, such as munmap(),
 folio refcounts/mapcounts updates, PTE invalidation upon freeing memory,
 zswap_invalidate(); which benefit from xarray offsets/range continuity. As a
 result, subsequent large folio swapouts are more likely to find contiguous swap
 slots, there are fewer large folio splits during reclaim (as the v4 data with
 1024kB mTHP demonstrates) and the cycle continues. This directly contributes to
 more memory over-commit opportunity.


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

[1]: https://patchwork.kernel.org/project/linux-mm/cover/20260125033537.334628-1-kanchana.p.sridhar@intel.com/
[2]: https://wanos.co/assets/silesia.tar


Changes since v6:
=================
1) Addressed Sashiko's comments/suggestions:
   Patch 2:
   - No bitfield packing on zswap_entry length & referenced fields. Use 16-bit
     integer type to store nid.
   - Changed shrink_memcg() iteration to be on all NUMA nodes
     "for_each_node(nid)". Added a separate patch for this before the struct
     zswap_entry changes, as per Yosry.

   Patch 3:
   - Keep the # of dst buffers in struct zswap_comp_ctx unchanged until we
     introduce compress batching.
   - kmem_cache_alloc_bulk() in zswap bypasses SLUB sheaves and spikes locks:
     this causes a regression, hence v7 uses kmem_cache_alloc().

   Patch 4:
   - Separate out the objcg charging/referencing and pool reference updates into
     its own patch.

  Patch 5:
   - Separate patch for batch entry initialization and for zswap tree stores,
     so we can quantify incremental latency gains with this.

  Patch 8:
   - Reject acomp_request_isvirt(req) if req->unit_size is set.

  Patch 10:
   - zswap_cpu_comp_prepare() "buffer" allocation failure jumps to "fail" label
     instead of "req_fail".
   - u8 **buffers changed to u8 *buffers[ZSWAP_MAX_BATCH_SIZE] in struct
     zswap_comp_ctx.
   - Define a "struct scatterlist sgl[ZSWAP_MAX_BATCH_SIZE]" in struct
     zswap_comp_ctx so the dst SG lists are on the same node as the buffers.
   - Include linux/prefetch.h for prefetchw() to build without failures on
     architectures that do not define prefetchw() in asm/processor.h, such as
     s390.

Changes since v5:
=================
1) Rebased to mm-unstable as of 12-7-2026, commit f1248b784d33.

2) Carried forward Nhat's Acked-by in v4 for patch 5.

3) Addressed Sashiko's code review comments:
   - crypto_acomp_batch_size() checks for crypto_acomp_req_seg(tfm) instead of
     crypto_acomp_async(tfm). This more closely aligns with the vision for
     batching.
   - Only check for folio's zswap writeback enabled status in case of
     compression error, so as to not add computes that walk an entire memcg
     hierarchy, to the hot reclaim path. As a result, dropped v5's patch 6, and
     instead incorporated this in v6's patch 6 along with an additional
     optimization that caches the writeback enabled status in
     "struct zswap_store_context" so that the memcg hierarchy walk to the root
     memcg is avoided if there are multiple compression errors in different
     batches of a large folio store.
   - Fixed the 32-bit build issue with mixed signed min(start +
     ZSWAP_MAX_BATCH_SIZE, nr_pages) by using unsigned types for start, end,
     nr_pages in zswap_store().
   - dlen comparisons with (int)PAGE_SIZE to avoid negative error codes being
     promoted to unsigned int and flagging spurious WARN_ON_ONCE() and
     over-writing sg->length with -EINVAL.
   - Made the zswap_compress() error handling more resilient to cover different
     end-cases, with full backward compatibility with mainline: Thanks Sashiko
     for the amazing analysis here!
     - Early crypto_acomp_compress() error returns without updating sg->length.
     - What happens when crypto_acomp_compress() returns a request-level error
       without writing negative error codes into dst_sg[i].length.
     - Error accounting with batching meets/exceeds the existing code's
       accounting accuracy.
   - More resilient code in zswap_compress() so as to work with current hardware
     drivers: set dst sg->length to PAGE_SIZE, mark SG end to terminate the
     dst_sg.

5) Addressed Yosry's comments:
   - Changed ZSWAP_MAX_COMPR_LENGTH_SHIFT to
     ZSWAP_COMPRESSED_LENGTH_BITS. Dropped the BUILD_BUG_ON() associated with
     this.
   - Dropped the anonymous struct in struct zswap_entry.
   - Function definition stays on one line as long as we stay below 100:
     zswap_entries_cache_free_batch(struct zswap_entry **entries, u8 nr_entries)
   - Drop reference to "batching and non-batching compressors" in zswap_store()
     comment.


Changes since v4:
=================
1) Validated zswap_store() bpftrace latency gains, co-related to high level
   Sys time metrics without/with zswap shrinker, for unmodified usemem30 and for
   usemem30 reading the Silesia dataset. All experiments were done under 100%
   over-commit, except usemem30 Silesia with shrinker=Y, which was run at 50%
   over-commit.
2) Rebased to mm-unstable as of 11-30-2026, commit cee8d70a6bb5.
3) Addressed Nhat's code review comments:
   - Fixed "nid" description in struct zswap_entry comment header.
   - Separate patch to obtain folio's zswap writeback enabled status once, and
     pass it to zswap_store_page()/zswap_compress() to minimize compute overhead
     for large folios.
   - Drop "gfp" parameter to zswap_entries_cache_alloc_batch(), use GFP_KERNEL
     directly when calling kmem_cache_alloc_bulk().
   - Delete obj_cgroup_charge_zswap().
   - Added comment in zswap_tree_stores() error handling path, explaining local
     cleanup vs. batch-level cleanup happening in zswap_store().
4) Addressed Sashiko's comment on batch compression checks needing fix to cast
   sg->length to int before checking (int)sg->length >= PAGE_SIZE, to
   disambiguate between an error code and a real case of an invalid compress
   length in error stats.
5) Incorporated Herbert's suggestion to add the high-level API guards inside the
   crypto compression/decompression routines.


Changes since v3:
=================
1) Rebased to latest mm-unstable as of 11-17-2026, commit 866f761fd414.

2) Sashiko's v3 code review comments addressed in v4:

   - Patch 7:
     - Modified obj_cgroup_charge_zswap() to call obj_cgroup_charge_zswap_many()
       to avoid the charging code duplication.
     - memcontrol.c: Added a stub for obj_cgroup_get_many() in the #else section
       of the #ifdef CONFIG_MEMCG block.
     - We skip the incompressible page updates in zswap_tree_stores() and
       obj_cgroup_charge_zswap_many() if the nr_incomp_pages is 0.

  - Patch 8:
    - Clamp nr_batch_pages to zc->nr_pages - batch_start on each
      iteration over zc->nr_pages in zswap_compress(). Calculate slen
      accordingly, before proceeding to use slen for the subsequent crypto()
      API calls.
    - In the post-crypto_acomp_compress() !wb_enabled block that checks for
      negative errors codes in sg->length, cast sg->length to (int) before
      checking for sg->length <= 0.

3) Gathered high-level metrics (Sys time, throughput) as suggested by Yosry.


Changes since v2:
=================

Resolved v2 code review issues highlighted by Sashiko. Baseline mm-unstable as
of 10-25-2026, commit a2abad0d7f45.

1) Patch 3:
  - Re-wrote the fast path conditional to be !acomp_is_async(tfm) instead of
    !acomp_req_on_stack(req).
  - Moved the state-flag changes from acomp_save_req() back to
    acomp_virt_to_sg().

2) Patch 4:
  - Replaced the ambiguous use of "cra_flags & CRYPTO_ALG_TYPE_ACOMPRESS" with
    directly checkinf for "cra_type == &crypto_acomp_type" to detect an
    acomp_alg.

3) Patch 5:
  - Fixed the off-by-one bitfield width by modifying
    ZSWAP_MAX_COMPR_LENGTH_SHIFT to 19U and the build time assertion check for
    BUILD_BUG_ON(ZSWAP_MAX_COMPR_LENGTH_SHIFT <= PAGE_SHIFT)).

4) Patch 6:
  - Moved the "u8 compr_batch_size" to struct zswap_comp_ctx, which is
    per-CPU to address the "unsynchronized write to pool->compr_batch_size on
    CPU hotplug" issue Sashiko highlighted.

5) Patch 7:
  - The special casing for comp_ret=0 with dlen == PAGE_SIZE (among other
    end-cases) when writeback is disabled, is replicated in the batched
    version of zswap_compress() as well.

6) Patch 8:
  - Added obj_cgroup_charge_zswap_many() to correctly account for MEMCG_ZSWAP*
    counters with bulk-charging total compressed bytes to zswap.
  - Resolved zsmalloc() handles leak issue in case of compress batch failures
    in zswap_update_entries().
  - Deleted zswap_pool_get().


Changes since v1:
=================
1) Rebased to mm-unstable as of 10-25-2026, commit a2abad0d7f45.

2) Addressed Herbert's comments on checking for the req->unit_size being equal
   to the req->slen to identify singleton acomp_reqs and to quickly
   short-circuit with setting the dst SG list length instead of going through
   the request chaining flow. Further, the most common code path is the very
   first check, with the short-circuit, in crypto_acomp_compress().
   
3) Addressed Yosry's comments wrt:
   - struct zswap_entry "length" field build-time assertion to have sufficient
     bit-fields for the architecture's PAGE_SIZE.
   - Use kmem_cache_alloc() instead of kmem_cache_alloc_node() in
     zswap_entry_cache_alloc().

4) Established a reliable and accurate performance validation methodology, based
   on Yosry's comments.

5) Refactored the sub-components of zswap_store_pages() where each routine
   processes a batch. The new zswap_account_stores() gets refs, updates
   statistics and charges cgroup for the batch, rather than for a page at a
   time. zswap_store_pages() is more readable and maintainable. This batching
   framework can be immediately useful for implementing more ideas such as SLUB
   bulk allocation of compressed data, reclaiming a batch of folios from
   shrink_folio_list(), etc.


Changes since [1]:
==================
1) Better cacheline placement of struct zswap_pool and struct zswap_entry
   members for temporal memory access efficiency in zswap store/load hot paths,
   while minimizing holes.

2) Refactored the core compression batching functionality to a separate
   __zswap_compress() function, which is called by zswap_compress(), as per
   Nhat's and Yosry's comments. Hopefully this helps explain the outer "store
   batching" zswap_compress() vis-a-vis the inner "compress batching"
   __zswap_compress() distinction.

3) The acomp_ctx is locked once and is passed to the routine that compresses a
   batch, per the algorithm's batch-size. Similarly, the folio's node id and
   writeback_enabled status are computed once and passed to the routines that
   implement the different store functionalities, to save latency by avoid
   localized recomputes of information that doesn't change.

4) Moved the folio node id being stored in zswap_entry to a separate patch, per
   Yosry's comment.

5) Addressed the kunmap_local() issue flagged by Jixin He in the
   IS_ERR_VALUE(handle) error path
   (https://patchwork.kernel.org/comment/27095925) - thanks!

6) Moved comments inline, per Yosry's suggestions.


Thanks,
Kanchana



Kanchana P. Sridhar (10):
  mm: zswap: Iterate over all NUMA nodes in shrink_memcg()
  mm: zswap: Store the folio's node id in the zswap_entry
  mm: zswap: Store large folios in batches
  mm: zswap: Batched objcg charging/referencing and pool referencing
  mm: zswap: Batched entry initialization and xarray stores
  crypto: acomp - Define a unit_size in struct acomp_req to enable
    batching mm: zswap: Set the unit size for zswap to PAGE_SIZE
  crypto: acomp - Add bit to indicate segmentation support
  crypto: acomp - Add trivial segmentation wrapper
  crypto: acomp - Add API to get a compression algorithm's batch-size
  mm: zswap: Batched zswap_compress() for storing large folios in
    batches

 crypto/acompress.c                  |  60 ++-
 include/crypto/acompress.h          |  66 ++-
 include/crypto/algapi.h             |   5 +
 include/crypto/internal/acompress.h |  10 +-
 include/linux/crypto.h              |   5 +-
 include/linux/memcontrol.h          |  13 +-
 mm/memcontrol.c                     |  16 +-
 mm/zswap.c                          | 689 +++++++++++++++++++++-------
 8 files changed, 677 insertions(+), 187 deletions(-)

-- 
2.39.5

