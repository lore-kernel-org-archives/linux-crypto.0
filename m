Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711841;
	b=1ps36/I3AQwBYoKshE3B1KV8iIQ2kRW7QhysMAlsAB6STSJcVTP89mN+trJuPA/i5fg9
	 ZqIhQG9ghQygHQfYtitE9pux6EsWjJmX3AduoRyKZ/o0VXHWDgIux4Sa/WXkeojOrkNGU
	 fTtovEvWHjlKZ5AhzKMc3Elc92umFNJefTPIKVZQH2G4Hsr4PBDlQH0JfL/3a32iudhGd
	 dCjaOPUkxKwjDU7BrEb7u7p6ObNO64vv1LSgLwrQkQ+WbHP5D23PRy/qHZpqFbBlsN0aQ
	 GuNv07Q3XdC2l9tJKeJ1pHKREPU/B+3J4Xgly8jDqMOtv1OkIDFVYhH00PRZGz/5iKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tsmEkWVsSVKWFx50tHEj38UWLPCORpbStZDjhOSwkGA=;
	b=L5a1BjzcqOyOkOYpiwoPt5LgMV2TDPOWEY7OyXlK7kKRL1F95u52LlTwhOnAcNGXNG8q
	 bJxqkXtpKKXEPneX8W59mLk1EWlYiLFQidEZJrdgN4Bq3VnB6bN39t3UaqCDrrFSALp1p
	 hJtWVOwQHowMOjHO//fXYvuHQCcQ16tgj9u0pZkAZ5gEgZpW70wToutiOHd/ab+qA1pwG
	 Vx82K2xxeprWrldqJSsI7nLzatHKV17dR+jHYb5969yr3Yf1oCMWDXANQUhiZ6/XMes1Q
	 HnphI2T2Y+cRr5qZW/Oe3CcG+qL+sYZYPNwXKEfoK0keNbwmrxIg9Xt06hHK7srLqDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KNLJQoyQ;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92916606A31D
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 06:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92916606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KNLJQoyQ
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d60183f9so451837c88.1
        for <linux-crypto@vger.kernel.org>; Mon, 07 Dec 2026 22:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711840; x=1797316640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tsmEkWVsSVKWFx50tHEj38UWLPCORpbStZDjhOSwkGA=;
        b=KNLJQoyQV0m6H4ZKfd2gexQx/5Cd/1/Nxgqn4x+Tx3hUaEdmcbCf9+s87safLjmpQX
         Mq7kAN0ip4dkIDvV0PCk6bJifpgrloKjA5Loyiji7l0uKlxHrcsZHEDq6GFzrf4NLKZN
         8XBqQ8GoGDVD/8H//YgcJnisYdUMqyf8HsoTABx87es85uczXdeWhXdGa6A1cMhfesPD
         mlescdWp1aBk3Ek4PduBwrR/E6k9CCDwmog9HAVYugVhbd6oSyQVaNjGBLEBNUQH+9La
         iW7+izurcTlsKTHGZzpLJX1wef959WHNBl0BbMHbVI5i2aDkDKXayYFlTHx8AztbnKzs
         AqrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711840; x=1797316640;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tsmEkWVsSVKWFx50tHEj38UWLPCORpbStZDjhOSwkGA=;
        b=u2zdGrCWnKIgzeM3giCTN4nvJZyNXzBSFOsSBaNB8ikOMtOZp3nOmgrgRwbRMe5r91
         zGixV5UBhrb5Oo9RuIvoXmZ8RYLEMGRMG1m7wVJZpytPofdU6f+XVaPP4HPT0XCgzN7Q
         Z7b2B+Dhq/kWSWspDECAGGyb+gCJjSMrPBKJqVAPxYkcqVcQ8vZcn8IbhgeENaAyW6s+
         mOxsxrcRGVxBxQxhKUVCWjE+xPlv1DYP60h3M6yoous8ZVV9ArOSnHhQcW0Nrtccq71g
         sr+FuGiyHf1qYihxhOh9iXXxz2nmOs0hncXFlywxXiVQNi2O2zLdx5Dw20twYu28eCbp
         47DA==
X-Forwarded-Encrypted: i=1; AL+hErFl8uZg7nuB+p43J+m1d16SQVAyi6pPv3JNUayRlcAYaU66LTu3UAK1ltmjTfGrSndCJWO978+P6j/PYkQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXTkmTWxC0f8zuxjCeKBkQwYRBoF31WTbH8XbNaWPoRvNAQO4k
	fsLRdLYpA6NdaBY79XRHfUNf6L5E5gijTw+/Kc9v7ja5HcPQmsd3Aju2
X-Gm-Gg: AZFdTZelHYyT8Kbesx7HgwTRk5ZFgLKRI1Gmse0otfRrGhH9xbUlZo3oOJy3yh879EE
	H0dxkHjWnKdLdVh+62ILo+qK0Wy4rfsxU6M1QX710Cu6+WKSFeJ/iFPa9HhyHPQcMqytSQheT6h
	4MdJf47tycXXmjfzG2eYoHSX93caDtDoZwFFR0HffohmxbWm++ETwWOXwbf1/7VjRLBgP8SMUQw
	tugYs8IAMkQx3ghwsrmZ/cSPNIPwSVR5RLREvDQtupRb40C1+ZWFFZZY2dvxm8l4NiIJIVy+Phf
	T7BDm4zbB0HNBGE7UXCZx9dMt4xk20HS8yVsUDkw2VYLSWr0MEyI8Kl0msiDEUwpRSSADBIxnAw
	e5+JISCrWFu2O9cObNyuD0u51obf923rm+fj25ox3nffaARNITftjwUQYfdiQfd3otNDcQM0AxD
	04xbIUHolYBlyQl+1Lelgb1Op93GMvAMxBEV3z2tVRnEDA6PB3RxWzJAELKm2JOzJih7DOhGSqc
	+v+R79qP+6Ktzr1xrT7McTkBHCkIWlIuyO5sF2hZ1oxz2VBzmuLQ0WgXOdk+NgNTjrfI8WNClXW
	d87pklCPGTFS4eoI27hpRUaV7l9nogoHY4VmCOqHbg==
X-Received: by 2002:a05:7300:cf0f:b0:387:4e5c:397d with SMTP id 5a478bee46e88-387520afa0emr12422253eec.11.1796711839516;
        Mon, 07 Dec 2026 22:37:19 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm5068867eec.10.2026.12.07.22.37.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:37:18 -0800 (PST)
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
Subject: [PATCH v6 0/8] Batched zswap_store() framework with compression batching
Date: Mon,  7 Dec 2026 22:37:06 -0800
Message-Id: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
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


v6: Batched zswap_store() framework with compression batching
=============================================================

This series is a spin-off of "v14: zswap compression batching with optimized
iaa_crypto driver" [1], and focuses on the generic crypto_acomp and zswap
compression batching enablers. Resuming work on this series following a gap
since v14 (January 2026). Please note that my email address and affiliation have
changed from kanchana.p.sridhar@intel.com to kanchanapsridhar2026@gmail.com. I
have retained the original Intel sign-offs on prior patches for historical
attribution while signing off v6 of this series with my current address.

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

The main focus of v6 was to carry forward Nhat's Acked-by in v4 for patch 5,
incorporate Sashiko's and Yosry's v5 code review comments and validate the
workload level performance improvements with two versions of usemem:

1) Unmodified usemem.
2) Usemem that reads the Silesia dataset [2].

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

1) Utilize existing kernel API that minimize obtaining locks for bulk
   operations, e.g. kmem_cache_alloc_bulk()/kmem_cache_free_bulk().

2) We keep the working set for each of the core store functionalities
   (alloc/initialize zswap entries, compress pages, store pages in zsmalloc,
   pool/objcg reference increments, objcg charging) to be focused on a
   batch, thereby minimizing cache evictions and benefiting from cache
   locality.

3) Along the lines of (1), the main zswap_compress() batching routine obtains
   the comp_ctx mutex lock once per batch, and releases it after it has
   processed all pages in that batch.

4) Any zswap store functionality that works on a batch can potentially be
   optimized via bulk-processing/parallelized as a next step, to further improve
   performance.

Performance validation methodology:
===================================
Validation was done with ZSTD as the zswap compressor, with mm-unstable as of
12-4-2026 (Baseline: commit d94a8e56e35d) and with this patch series.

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

 All experiments were run without the zswap shrinker enabled, and with default
 vm.swappiness of 60. An LLM was used to help generate the benchmarking and data
 processing scripts.

 Validation platform:
 --------------------
 Intel Xeon Sapphire Rapids bare-metal instance with:
 - 48 physical cores
 - 190G RAM
 - 200G SWAP disk partition

usemem30 ZSTD Benchmarking Summary:
===================================

 ===============================================================================
          Improvement over mm-unstable with v6 zswap compress batching
                (Average of 10 iterations of 30 usemem processes)
                               2048kB mTHP
                         100% memory over-commit
 ===============================================================================
                       Unmodified usemem30       Usemem30 with Silesia
 ===============================================================================
           Cgroup      150 GiB                      90 GiB
      memory.high
      
            zswap          20%                         50%
 max_pool_percent
 
      Per-process       10 GiB                       6 GiB
           memory
        allocated
 ===============================================================================
                   Unmodified usemem30        |       Usemem30 with Silesia
                                              |
             mm-unstable         v6   Change  |  mm-unstable         v6   Change
 ===============================================================================
   Sys time     2,114.72   1,970.95   -6.80%  |     3,714.78   3,701.73   -0.35%
      (sec)                                   |                                
                                              |                          
 Throughput      248,367    252,420   +1.63%  |       63,297     63,829   +0.84%
     (KB/s)                                   |
 ===============================================================================


Details are as follows.


========================================================================
PERFORMANCE TESTING PHASE 1 (ZSTD): Unmodified usemem30 with 100%
memory over-commit:
========================================================================

 Workload: 30 concurrent usemem processes, each allocates 10G:
 -------------------------------------------------------------
 The vm-scalability "usemem" test (unmodified version) was run in a
 cgroup with memory.high fixed at 150G. There is no swap limit set for the
 cgroup. 

 To quantify the performance benefit of zswap compress batching at scale,
 30 usemem processes were run ("usemem30"), each allocating and writing 10G of
 memory, and sleeping for 10 sec before exiting.

 Phase 1 uses the default zswap max_pool_percent of 20%.

  usemem -w -O -b 5 -s 10 -n 30 10g

Unmodified usemem30 ZSTD benchmarking data (2048kB mTHP):
=========================================================

 -----------------------------------------------------------------------
 2048kB mTHP usemem30 benchmark suite: 10 runs (Limit: 150G).
 -----------------------------------------------------------------------
               Baseline mm-unstable      zswap compress
                              (sec)      batching (sec)
 -----------------------------------------------------------------------
 [Run  1/10] Sys Time:    2115.517s           1976.557s
 [Run  2/10] Sys Time:    2116.837s           1979.689s
 [Run  3/10] Sys Time:    2127.673s           1974.225s
 [Run  4/10] Sys Time:    2095.290s           1979.045s
 [Run  5/10] Sys Time:    2091.001s           1950.481s
 [Run  6/10] Sys Time:    2092.960s           1967.414s
 [Run  7/10] Sys Time:    2120.231s           1976.259s
 [Run  8/10] Sys Time:    2128.142s           2000.837s
 [Run  9/10] Sys Time:    2119.838s           1959.840s
 [Run 10/10] Sys Time:    2139.734s           1945.131s
 -----------------------------------------------------------------------

 -----------------------------------------------------------------------
 METRIC: System CPU Time (Sys Time) : 2048kB mTHP
 -----------------------------------------------------------------------
               Baseline mm-unstable      zswap compress
                              (sec)      batching (sec)
 -----------------------------------------------------------------------
 Total Samples    :              10                 10   
 Mean Value       :      2,114.7223         1,970.9478   
 Std Deviation    :         16.4955            16.0797   
 CoV (Variance)   :           0.78%              0.82%          
 -----------------------------------------------------------------------
 METRIC: Per-Process Throughput : 2048kB mTHP
 -----------------------------------------------------------------------
               Baseline mm-unstable      zswap compress
                             (KB/s)      batching (KB/s)
 -----------------------------------------------------------------------
 Total Samples    :             300                  300  
 Mean Value       :         248,367              252,420
 Std Deviation    :           4,369                5,388
 CoV (Variance)   :           1.76%                2.13%
 -----------------------------------------------------------------------


 -----------------------------------------------------------------------
 vmstats & zswap stats (includes 2 warm-up iterations)
 
               Baseline mm-unstable     zswap compress batching
 -----------------------------------------------------------------------
 pswpin                           0                           0
 pswpout                          0                           0
 zswpin                       4,336                       4,377
 zswpout                549,557,404                 549,558,984
 pgmajfault                   6,032                       5,845
 2048kB-alloc             1,843,200                   1,843,200
 2048kB-zswpout           1,073,345                   1,073,348
 2048kB-swpout                    0                           0
 2048kB-swpout-fallback           0                           0
 zswap_pool_total_size            0                           0
 zswap_pool_limit_hit             0                           0
 zswap_written_back_pages         0                           0
 memory.current           9,551,872                   9,932,800
 memory.swap.current              0                           0
 -----------------------------------------------------------------------


========================================================================
PERFORMANCE TESTING PHASE 2 (ZSTD): Usemem30 with Silesia dataset,
with 100% memory over-commit:
========================================================================

 Workload: 30 concurrent usemem processes, each allocates 6G, and copies the
 Silesia dataset into the allocated memory:
 -------------------------------------------------------------------------------
 The original usemem creates synthetic data, which compresses to one size
 uniformly, which is not representative of real world workloads. To study how
 zswap compress batching works in realistic scenarios, I used a locally modified
 version of usemem that does the following:

 If a --read-silesia option is set, it reads the combined Silesia compression
 dataset [2], which is ~202.12 MiB. After each of the 30 usemem processes
 allocates 6G, it fills the allocated bytes with copies of the Silesia dataset.
 Hence, we get realistic data being compressed/swapped out and swapped in.
 This helps to quantify the realistic performance benefit of zswap compress
 batching at scale.

 Phase 2 uses zswap max_pool_percent of 50%. The cgroup memory.high is set at 90G.

  usemem -w --read-silesia -O -b 5 -s 10 -n 30 6g

Usemem30 Silesia ZSTD benchmarking data (2048kB mTHP):
======================================================

 -----------------------------------------------------------------------
 2048kB mTHP usemem30 Silesia benchmark suite: 10 runs (Limit: 90G).
 -----------------------------------------------------------------------
               Baseline mm-unstable      zswap compress
                              (sec)      batching (sec)
 -----------------------------------------------------------------------
 [Run  1/10] Sys Time:    3688.172s           3684.837s
 [Run  2/10] Sys Time:    3714.288s           3712.722s
 [Run  3/10] Sys Time:    3774.881s           3677.113s
 [Run  4/10] Sys Time:    3713.349s           3712.813s
 [Run  5/10] Sys Time:    3729.281s           3748.165s
 [Run  6/10] Sys Time:    3704.226s           3699.378s
 [Run  7/10] Sys Time:    3697.578s           3715.696s
 [Run  8/10] Sys Time:    3705.242s           3710.940s
 [Run  9/10] Sys Time:    3734.016s           3660.980s
 [Run 10/10] Sys Time:    3686.813s           3694.715s
 -----------------------------------------------------------------------

 -----------------------------------------------------------------------
 METRIC: System CPU Time (Sys Time) : 2048kB mTHP
 -----------------------------------------------------------------------
               Baseline mm-unstable      zswap compress
                              (sec)      batching (sec)
 -----------------------------------------------------------------------
 Total Samples    :              10                  10  
 Mean Value       :      3,714.7846          3,701.7359  
 Std Deviation    :         26.2110             24.2359  
 CoV (Variance)   :           0.71%               0.65%         
 -----------------------------------------------------------------------
 METRIC: Per-Process Throughput : 2048kB mTHP
 -----------------------------------------------------------------------
               Baseline mm-unstable      zswap compress
                             (KB/s)      batching (KB/s)
 -----------------------------------------------------------------------
 Total Samples    :             300                  300 
 Mean Value       :          63,297               63,829
 Std Deviation    :             506                  482
 CoV (Variance)   :           0.80%                0.75%
 -----------------------------------------------------------------------


 -----------------------------------------------------------------------
 vmstats & zswap stats (includes 2 warm-up iterations)
 
               Baseline mm-unstable     zswap compress batching
 -----------------------------------------------------------------------
 pswpin                           0                           0
 pswpout                          0                           0
 zswpin                 566,343,164                 566,308,777
 zswpout                897,048,573                 897,014,217
 pgmajfault             566,382,127                 566,339,872
 2048kB-alloc             1,107,120                   1,107,122
 2048kB-zswpout           1,107,249                   1,107,261
 2048kB-swpout                    0                           0
 2048kB-swpout-fallback           0                           0
 zswap_pool_total_size            0                           0
 zswap_pool_limit_hit             0                           0
 zswap_written_back_pages         0                           0
 memory.current           9,400,320                   8,622,080
 memory.swap.current              0                           0
 -----------------------------------------------------------------------

 
Analysis of performance improvements with zswap store batching and zswap
compress batching:
========================================================================

As v5 demonstrates, the batching of zswap_store() phases and compress batching
optimizations benefit zswap_store() latency overall. The benefits are
attributable firstly to the store batching framework added in patches 6-7, that
is fully utilized in patch 9 to improve zswap_compress() latency by giving it a
batch of pages to be compressed.

Gains seen from store batching alone (patches 6-7) are due to:

1) Bulk allocating the zswap entries for the batch,
2) Fewer function calls: zswap_store_pages() called once every 4 pages, rather
   than per-page.

Furthermore, the batch compression added in patch 8 improves latency for these
reasons:

a) Minimizes computes, especially conditionals. For e.g. crypto API that set
   things up for a batch, rather than for a page.
b) The working set is kept focused on batch-centric data pertaining to a handful
   of operations on the batch, to minimize cache evictions and benefit from
   cache locality.
c) Each block of compute in zswap_compress() is doing checks/state changes for a
   batch, which I believe simplifies the architecture and allows us to build
   further optimizations.

The mechanisms used by batch compression to improve latency, are:

1) Per-CPU sg_table with ZSWAP_MAX_BATCH_SIZE scatterlists that are statically
   mapped to compression dst buffers for that CPU, thereby minimizing local SG
   lists initialization, and using compact new crypto_acomp API introduced in
   patches 1-4 that set up an acomp_req's src/dst to be SG lists.

2) Patch 6 allocates ZSWAP_MAX_BATCH_SIZE destination buffers in the per-CPU
   acomp_ctx, for an added memory overhead of ~12 KB per-CPU. However, it allows
   us to not have to immediately call zs_store() with the compressed buffer, but
   instead continue to compress the next page. The hypothesis is that this
   minimizes cache evictions because we run a focused set of computes on a
   specific data set.

3) A one-shot zswap_update_entries() does all the zsmalloc handle allocation
   and copying for the batch. The key concept driving efficiency is that the
   working set is kept focused on batch-centric data pertaining to a handful
   of operations on the batch, to minimize cache evictions and benefit from
   cache locality.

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
 The v6 data demonstrates how the low-level zswap_store() bptrace latency
 savings posted in earlier versions translate to performance improvements at the
 system level and workload level. Performance validation is done at scale with
 30 concurrent usemem processes, with Sys time and Throughput being the
 key high-level metrics.

 The immediate benefit of zswap compress batching is saving CPU compute
 cycles, that can imply lower power consumption and existing kernel
 optimizations with reduced CPU compute cycles spent in critical
 paths. This patch-series delivers modest throughput improvements.

 As other kernel components related to mTHP become more efficient, the
 net realized performance benefit can only be better with this
 patch-series than without, given the significant Sys time reduction
 with zswap store and compress batching.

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
 fewer large folio splits during reclaim (as the v4 data with 1024kB mTHP
 demonstrates) and the cycle continues. This directly contributes to more memory
 over-commit opportunity.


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


Kanchana P. Sridhar (8):
  crypto: acomp - Define a unit_size in struct acomp_req to enable
    batching mm: zswap: Set the unit size for zswap to PAGE_SIZE
  crypto: acomp - Add bit to indicate segmentation support
  crypto: acomp - Add trivial segmentation wrapper
  crypto: acomp - Add API to get a compression algorithm's batch-size
  mm: zswap: Store the folio's node id in the zswap_entry
  mm: zswap: Store large folios in batches
  mm: zswap: Refactor and optimize zswap_store_pages() batch operations
  mm: zswap: Batched zswap_compress() for storing large folios in
    batches

 crypto/acompress.c                  |  60 ++-
 include/crypto/acompress.h          |  66 ++-
 include/crypto/algapi.h             |   5 +
 include/crypto/internal/acompress.h |  10 +-
 include/linux/crypto.h              |   5 +-
 include/linux/memcontrol.h          |  13 +-
 mm/memcontrol.c                     |  16 +-
 mm/zswap.c                          | 708 +++++++++++++++++++++-------
 8 files changed, 707 insertions(+), 176 deletions(-)

-- 
2.39.5

