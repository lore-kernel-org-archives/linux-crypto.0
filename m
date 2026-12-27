Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370576;
	b=geBch4LUsdPYODasaw2DbbXD7uOykWNV5ykwvjgajtrA2hfK21oLpazeVeffdv1N6IKz
	 dUCmFsNiIl7XBaWRkphCaZJy5HZpm/i9fzfzcHyiF9NztxFsdiG076eG4dAM1NuTB3jPC
	 gPYWf6qwAWnnQCsp1u/36kEPKXWkRadRmZ7lW6fPIXsTpUyu07ubf/dDxdXNzmJ264E1R
	 Ny122PuE6ZweFsr6jaPsmqmny/8jYuS6g7znUcMXo6getjHeTgsIFVuXYNNv1hQRG4dmv
	 ZPxAdVWsOsFO3ON0sgcwXMOxgnekXo7DNdHPSWGXpopbnGHeQe7EA24WTCI0nqj17Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rFgdvjIM1Z0fmtR8tDFYWCu1sGt3uFBifevLkX/U5n0=;
	b=wAN3Vp0Ju2QIcRNkhTC78IT1QHi/dCXJmoTPrHgVmm809FRkDSi2evFRDnBZA/yxLNzC
	 B1+7JyabD2x2CNQY9YrZLCZgABSkTvaZe7Z9LrjTQpLStbJGmiuk5hRKLZCb4ur5h2c4W
	 o9Z3g7WqmnJMCcu8PX5VAHRc2wLjlW2d3Gcdnp0C515tqLk0FJFHEyVGLDJeMP/kEiDT/
	 aFvQM+0qHL4JFl6PccMt0QbUuMwc9QfwzyG+HAGjzB9nFuSQm+esVRaWIH4DjM5DofcmH
	 jUTE2lGMFt7eckceeRJVHDNI08+/lWIzVT0pY/EncQICYQimYNU4jxDoVg7w90o8w0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="I7W2Oj/8";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A003F606A336
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 11:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A003F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I7W2Oj/8
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a2a394335so5977181eec.1
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 03:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370575; x=1798975375; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rFgdvjIM1Z0fmtR8tDFYWCu1sGt3uFBifevLkX/U5n0=;
        b=I7W2Oj/8tkAnC3VTlfzn6yPOGNYay87o0tKTkTSKle/m+x+gUZXFuCRogmXvtr6tcG
         f6/bzIKywd3BQLn3WAoXuOD+6OeWXwtlkyumjUFwNsrMADaPvtG7aFNpFnjZc1XF2PSW
         N4FHavIygjC9SsvdLxUuiy7yecn5kctpoDLIXYuKR4IgDhwAJJGJ2yaIE/lu2jZuHlp6
         v+IPb8TDJk2qtUim2MnzE4b2UH6Q3cHGJHv8vzKBeWhIrzwhh9WgK7bcCFPDPKcYzdLn
         TOY3Hr+ymOE3ecg5P7bxBeWhL3tOrZh9wl8AEFxT1Yo4qU/4rhHzHNGsG533a801qhTd
         bBJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370575; x=1798975375;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rFgdvjIM1Z0fmtR8tDFYWCu1sGt3uFBifevLkX/U5n0=;
        b=RmNnQ1mwdLYNFUmxRW9fb7AjX8sIDOrXMWjsBgnkdpY+ODboNkmd18CS/rBWB14UNP
         SzBa2O1Z9AL3p0fP/cOWAQBa171bjUmwSYczhrZTd6ej/iMP7wJLfmY8adJlJhJRSsDj
         aknRrS7ng44CJBSvbVqJr6uIibOoxKFhlmon0piPsuvW7TJKDYP8K4miOaZyldAfTaJi
         rrylDGS6n/5daNXMIxPAisntBDH0BVaCKKl2cn8PGk9d44jlyY2OtFw0qqeqzwR1filB
         nHPuDLPyKlnBE4Xt2qDk0wM0mSEOwClzRLXwKbrjwfZaPnH0/qT2yKW7IIGDyf3SwtZ2
         FEBA==
X-Forwarded-Encrypted: i=1; AL+hErFlWNbImRnvHelPKVcVBM2B3iGqs7LBuTTgVDCGm4WaO+KjRQDh8GfJS39SFwexUd2LfOTjF/XWmLcHe54=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3j32XlSIvBXZb6Jsuj4yRzpIikzrJqSDUUNrg7B/RvBUXcnIa
	QnWY7FOfF2d/ULBWpOZnlZVL/I7jcqovq374Vk43O5qbGI5jZDnXFcb9
X-Gm-Gg: AZFdTZfaVZTb2GMFaT3rtjap3Yejcqw/UtViPV/ZwPtDEyKr3J8I9p/9fj3xziGGSjo
	ubpQzyKRcbw9k2mDlFmlIMmWIozqFn3qt3VVSJbI8GmoNOZv/yDHPdcmw/MPQsPgxRmfgaFvGqT
	q3ls3pnnNRDC7qm1hUUdQ0L7JrgRMgd80pszHXI8+kF1LcotZxtKGuMS5UrvGYudnV2KtAUOcaU
	N3VL/YHAmTeLtYQJdvDiENO9XDxap1T/9RI1XyIS1fAsy0XXA65HOWYeC/RNfgb0Uc4VRRo4h/C
	BWm7SXU6x/54EX6jFRQ4k2MpD7BKS0VE4bfgo09LdAH4nXB6l4O1UXSXtVVXLLyQZwQJtTZdRk6
	5yCZf88j6q/lh5OA6ZNP27AOVCEH5soFEJgNYoYb7Y+ybGh6lmxE/bBOgg1vssu2YdPMFXqC4Ls
	EKrOPo0Dnv6hSdPn4oT7PzvXlv/cPYLm86A3RSg0jI9FMPJBDr/4IalSMhAH51yy75YlrFBtPhR
	EXy3pTXwwTSY8l18PbtqqVNNSLtlUkhO/qVQ+O+tCo2Nn2QEaNBSAA8t9sxEw2uo4nFwP1dV7l6
	NSih919F38cNQNlOxGnkGVK6vXvxt7lDEwCtCxW/YpP0dvZ4ZgbK8TyFRm3PDyo=
X-Received: by 2002:a05:7301:d813:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38b2554105bmr16156968eec.28.1798370574555;
        Sun, 27 Dec 2026 03:22:54 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:53 -0800 (PST)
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
Subject: [PATCH v9 10/10] mm: zswap: Batched zswap_compress() for storing large folios in batches
Date: Sun, 27 Dec 2026 03:22:25 -0800
Message-Id: <20261227112225.32140-11-kanchanapsridhar2026@gmail.com>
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

A new batching implementation of zswap_compress() is provided for
compressors that do and do not support batching. This completes the
transformation of zswap_store_pages() to function at the level of a
batch of pages, rather than at the level of a single page in a large
folio.

The vectorized implementation of calling the earlier zswap_compress()
sequentially, one page at a time in zswap_store_pages(), is replaced
with this new version of zswap_compress() that accepts multiple pages to
compress as a batch.

The "struct zswap_comp_ctx" is extended to support batching efficiency:

/*
 * The compression mutex also protects the output buffer(s).
 *
 * @compr_batch_size: The max batch size of the compression algorithm,
 *                    bounded by ZSWAP_MAX_BATCH_SIZE.
 *
 * @sgl: Array of ZSWAP_MAX_BATCH_SIZE scatterlists for batch
 *       compression. As part of the zswap_pool's per-CPU "struct
 *       crypto_acomp_ctx", each scatterlist in @sgl is statically
 *       mapped to the dst @buffers at pool creation time for fast
 *       per-CPU processing of batch compressed data.
 */
struct zswap_comp_ctx {
	struct zswap_acomp_req areq;
	u8 compr_batch_size;
	struct scatterlist sgl[ZSWAP_MAX_BATCH_SIZE];
	u8 *buffers[ZSWAP_MAX_BATCH_SIZE];
};

During CPU onlining, this patch adds a BUILD_BUG_ON() that expects
ZSWAP_MAX_BATCH_SIZE to be a power of 2.
When the crypto_acomp is used to set up the per-CPU acomp_ctx, the
compressor's batch_size is obtained by calling:

  crypto_acomp_batch_size(acomp_ctx->acomp)

This is bounded by ZSWAP_MAX_BATCH_SIZE to limit the memory
overhead and to reflect the store batch constraint of max # of pages in
a batch. The clamped batch_size is then rounded down to the nearest
smaller (or equal) power of 2 and stored in the per-CPU
acomp_ctx->comp.compr_batch_size.

The CPU onlining code then allocates ZSWAP_MAX_BATCH_SIZE per-CPU
compression buffers for sequential and batching compression
algorithms. The individual scatterlists in acomp_ctx->comp.sgl[] are
statically mapped to the acomp_ctx->comp.buffers[] for fast traverals
during batch compression and pool storage.

Regardless of compression batching, large folios are always processed in
batches of ZSWAP_MAX_BATCH_SIZE.

If the compressor does not support batching, each page in the batch is
compressed sequentially. For batching compressors, up to
acomp_ctx->comp.compr_batch_size pages in the batch are compressed per
call to crypto_acomp_compress().

The compress batching implementation is broken into two phases. The
first phase is zswap_compress(), that calls crypto_acomp_compress()
until all pages in the batch have been compressed. If there is a
compression error, the folio's memcg's zswap writeback enabled status is
queried and cached in a function parameter for subsequent batch
compressions of the folio, which avoids costly memcg hierarchy
traversals in case of compression errors in subsequent batches, if the
folio is indeed writeback enabled. All existing error handling
functionality is preserved when processing a compress batch's errors.

When the first phase finishes, the compressed buffers and compressed
lengths for the batch are available in the acomp_ctx->comp.sgl
scatterlists.

In the second phase of batch compression, zswap_store_pages() calls a
new zswap_update_entries(), that iterates through the (up to)
ZSWAP_MAX_BATCH_SIZE SG lists in acomp_ctx->comp.sgl, allocates zsmalloc
memory and copies all compressed buffers to the compressed pool.

A significant zswap architectural change is that the batched
zswap_compress() incorporates Herbert's suggestion for SG lists to
represent the batch's inputs/outputs to interface with the crypto API
[1].

The introduction of zswap_update_entries() presents an opportunity to
optimize the task of storing a batch of compressed buffers.

Important notes about zswap's interface to crypto_acomp for compression
batching:

1) When req->unit_size != 0, every destination SG entry covering
   req->slen must back a buffer of at least req->unit_size bytes.

2) crypto_acomp_compress() owns sg->length (initializing it to
   req->unit_size on entry and writing per-unit output lengths or
   negative errnos on completion).

There are no in-tree crypto_acomp batching compressors currently.
Batching compressors must do the following:

1) Register a struct acomp_alg "batch_size" that's greater than 1 and is
   a power of 2.
2) Add segmentation support by setting CRYPTO_ALG_REQ_SEG in the
   __crt_alg->cra_flags.
3) Return a per destination SG list with sg->length set to either the
   compressed per-unit segment length or a negative compression error
   code, in the driver's batch compress implementation.

The batching framework introduced in this series improves zswap_store()
latency considerably, under stringent memory over-commit at scale, using
the real-world representative Kernel Build benchmark, as the performance
testing data below demonstrates.

Performance validation methodology:
===================================
Validation was done with LZ4 as the zswap compressor, with mm-unstable as of
12-20-2026 (Baseline: commit 0e0e2f5d1232) and with incremental patches in v9.

GRUB settings to restrict CPU power-saving C-states:

     GRUB_CMDLINE_LINUX_DEFAULT="intel_idle.max_cstate=1 processor.max_cstate=1"

After booting into each kernel:

  1) Enable the "performance" frequency scaling governor.

  2) Enable 32kB, 64kB, 128kB and 2048kB mTHP sizes.

  3) Constrain the cgroup's memory.high, run Kernel Build with LZ4 and 94
     compiler threads.

 All experiments were run without the zswap shrinker enabled, and with default
 vm.swappiness of 60. An LLM was used to help generate the benchmarking and data
 processing scripts, as well as to review some of the code changes made for v9.

 Validation platform:
 --------------------
 Intel Xeon Sapphire Rapids bare-metal instance with:
 - 48 physical cores
 - 190G RAM
 - 200G SWAP disk partition

Performance validation with LZ4 on Intel Sapphire Rapids (96 cores):
====================================================================

 ------------------------------------------------------------------
        Kernel Build, allmodconfig, -j 94, LZ4 zswap compressor
                   mTHP enabled: 32k/64k/128k/2048k
 ------------------------------------------------------------------
                                  before           after
 ------------------------------------------------------------------
 real (s)                         989.23          942.64
 sys  (s)                       49508.66        45360.85
 user (s)                       35467.50        35310.49
 zswpout                       893035806       863475741
 zswpin                        562451978       537116041
 pgmajfault                    559643849       534381414
 zswpwb                                0               0
 high_events                     6089240         5806235
 mTHP_zswpout:
  32k                            1316773         1268196
  64k                            1016701          976914
  128k                           1026630          983088
  2048k                           439133          448476
 2048kB-swpout-fallback           132809          115713
 32k/64k/128k-swpout-fallback          0               0
 mTHP-zswpout-%                   31.86%          33.22%
 ------------------------------------------------------------------

 ------------------------------------------------------------------------
          Kernel Build, allmodconfig, -j 94, LZ4 zswap compressor
                   mTHP enabled: 32k/64k/128k/2048k

     Latency Improvement with zswap store batching vs. compress batching
 ------------------------------------------------------------------------
              mm-unstable         p5/v9     Gain         p10/v9      Gain
                                  zswap    p5/v9          zswap    p10/v9
                                  store                compress
                               batching                batching
 ------------------------------------------------------------------------
 real (s)        1,013.80        989.23   -2.42%         942.64    -7.02%
 sys  (s)       51,722.24     49,508.66   -4.28%      45,360.85   -12.30%
 user (s)       35,555.92     35,467.50   -0.25%      35,310.49    -0.69%
 zswpout      910,144,700   893,035,806   -1.88%    863,475,741    -5.13%
 zswpin       577,815,406   562,451,978   -2.66%    537,116,041    -7.04%
 pgmajfault   575,080,511   559,643,849   -2.68%    534,381,414    -7.08%
 zswpwb                 0             0                       0
 high_events    6,277,957     6,089,240   -3.01%      5,806,235    -7.51%
 mTHP_zswpout:
  32k           1,295,329     1,316,773   +1.66%      1,268,196    -2.09%
  64k           1,001,303     1,016,701   +1.54%        976,914    -2.44%
  128k          1,007,093     1,026,630   +1.94%        983,088    -2.38%
  2048k           438,279       439,133   +0.19%        448,476    +2.33%
 2048kB-fb*       138,506       132,809   -4.11%        115,713   -16.46%
 mTHP-zswpout-%    31.09%        31.86%   +2.48%         33.22%    +6.85%
 ------------------------------------------------------------------------

 * vmstat 2048kB-swpout-fallback. All other mTHP-swpout-fallback are 0.

 LZ4 gives a much clearer picture of the latency improvements with store
 batching vs. compress batching. Compress batching gives > 2X the latency
 improvements than store batching alone.

Conclusions:
============
 v9's performance validation done with a faster zswap compressor, LZ4, more
 clearly elucidates the incremental store framework latency improvements that
 batching enables in each phase of zswap_store():

 - objcg zswap charging, objcg and pool reference counting, zswap atomic stats
   counter updates.
 - zswap entries allocation.
 - zswap entries initialization.
 - zswap tree (xarray) stores.
 - Compression batching.
 - Storing successful batches in zs_pool, with prefetchw caching optimization on
   the zswap entry, with latency hiding behind zs_store() until the entry's
   handle is written.

 Compress batching gives > 2X the latency improvements than store batching
 alone. As demonstrated by Kernel Build run at scale, v9 reduces Sys time by
 12.3%, the kernel build is 7.02% faster, there are 5.13% fewer zswpouts and 7%
 fewer zswpins/pgmajfaults, and 7.5% fewer memory.high breaches. All the metrics
 represent improved memory tiering efficiency.

 Further, there is a 6.85% increase in mTHP proportion of zswpouts, along with
 an impressive 16.5% reduction in PMD THP swpout fallbacks, which indicate a
 less fragmented swap space.

 Previous versions of this patch-series demonstrated these zswap_store() latency
 improvements under stringent memory over-commit at scale, using ZSTD as the
 zswap compressor:

 - With v8, usemem30, i.e., 30 concurrent usemem processes reading the
   Silesia [2] compression dataset, 100% over-commit: Sys time reduced by 2.51%,
   throughput improved by 1.35% wrt mm-unstable.

 - The v7 performance benchmarking data co-related the low-level zswap_store()
   bptrace latency savings to performance improvements at the system level and
   workload level.

 Although there is a slight impact on zswap_store() latency of order-0
 folios with batch compression, the overall zswap_store() latency for
 both, PMD and order-0 folios improves wrt mm-unstable, as shown in v7. The
 minor order-0 folio latency impact of zswap_compress() can be more than
 recovered when the batch compression infrastructure developed here, is reused
 for developing other optimizations such as reclaiming a batch of folios from
 shrink_folio_list(); expected to deliver double-digit latency
 improvements.

 The batching framework improves zswap_store() latency considerably, for
 mTHP/PMD folios and order-0 folios, under stringent memory over-commit at
 scale, as per the data posted in previous versions:

 Micro-level: Usemem30 with the Silesia compression dataset, and
 Macro-level: Kernel Build running on 94 logical cores on a 96 cores system,
              representative of real-world workloads.

 Besides workload level performance improvements, one of the immediate benefits
 of zswap compress batching is saving CPU compute cycles, that can imply lower
 power consumption and existing kernel optimizations with reduced CPU compute
 cycles spent in critical paths.

 As other kernel components related to mTHP become more efficient, the net
 realized performance benefit can only be better with this patch-series than
 without, given the significant Sys time reduction with zswap store and compress
 batching.

 The batching framework established in this series allows us to make locking and
 bulk-processing improvements in each stage of zswap_store().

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

Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 416 ++++++++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 332 insertions(+), 84 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 430fb201c46b..4afcab48bd28 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -38,6 +38,8 @@
 #include <linux/xarray.h>
 #include <linux/list_lru.h>
 #include <linux/zsmalloc.h>
+#include <linux/prefetch.h>
+#include <linux/log2.h>
 
 #include "swap.h"
 #include "internal.h"
@@ -149,10 +151,22 @@ struct zswap_acomp_req {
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
@@ -288,6 +302,8 @@ static void __zswap_pool_empty(struct percpu_ref *ref);
 
 static void acomp_ctx_free(struct crypto_acomp_ctx *acomp_ctx)
 {
+	u8 i;
+
 	if (!acomp_ctx)
 		return;
 
@@ -306,8 +322,12 @@ static void acomp_ctx_free(struct crypto_acomp_ctx *acomp_ctx)
 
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
@@ -867,7 +887,11 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
 {
 	struct zswap_pool *pool = hlist_entry(node, struct zswap_pool, node);
 	struct crypto_acomp_ctx *acomp_ctx = per_cpu_ptr(pool->acomp_ctx, cpu);
+	int nid = cpu_to_node(cpu);
 	int ret = -ENOMEM;
+	u8 i, batch_size;
+
+	BUILD_BUG_ON(!is_power_of_2(ZSWAP_MAX_BATCH_SIZE));
 
 	/*
 	 * To handle cases where the CPU goes through online-offline-online
@@ -878,15 +902,11 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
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
@@ -894,10 +914,47 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
 		goto fail;
 	}
 
+	/*
+	 * Constrain the crypto algorithm's batch size by ZSWAP_MAX_BATCH_SIZE,
+	 * store this in the per-CPU zswap_comp_ctx's @compr_batch_size.
+	 */
+	batch_size = min(ZSWAP_MAX_BATCH_SIZE,
+			 crypto_acomp_batch_size(acomp_ctx->acomp));
+
+	/*
+	 * Only support power-of-2 compression batch sizes. Fall back to the
+	 * nearest smaller power-of-2 if the crypto algorithm's batch size does
+	 * not meet this criterion.
+	 */
+	batch_size = batch_size ? rounddown_pow_of_two(batch_size) : 1;
+	acomp_ctx->comp.compr_batch_size = batch_size;
+
 	ret = zswap_acomp_req_init(&acomp_ctx->comp.areq, acomp_ctx->acomp, true);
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
+	/* Set up scatterlist END markers for batch compression. */
+	for (i = 0; i < ZSWAP_MAX_BATCH_SIZE; i += batch_size)
+		sg_init_table(acomp_ctx->comp.sgl + i, batch_size);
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
 		ret = zswap_acomp_req_init(&acomp_ctx->decomp, acomp_ctx->acomp, false);
@@ -914,88 +971,265 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
 	return ret;
 }
 
-static bool zswap_compress(struct folio *folio, long index,
-			   struct zswap_entry *entry, struct zswap_pool *pool)
+static noinline void zswap_compress_fail_account(struct scatterlist *dst_sg,
+						 u8 nr_batch_pages,
+						 int err)
 {
-	struct zswap_comp_ctx *comp_ctx;
-	struct scatterlist input, output;
-	int comp_ret = 0, alloc_ret = 0;
-	unsigned int dlen = PAGE_SIZE;
-	gfp_t gfp;
-	u8 *dst;
-	bool mapped = false;
+	bool dlen_err = false;
+	u8 i;
 
-	comp_ctx = &raw_cpu_ptr(pool->acomp_ctx)->comp;
-	mutex_lock(&comp_ctx->areq.mutex);
+	/*
+	 * When zswap writeback is not enabled for @folio, we count only the
+	 * first occurrence of (!sg->length || sg->length > (int)PAGE_SIZE) in
+	 * the zswap rejection counters. All other cases of negative error codes
+	 * written by batching compressors into the sg->lengths for the batch
+	 * are counted in the rejection counters. This meets/exceeds the
+	 * existing accounting accuracy of compress errors for a folio before it
+	 * is rejected by zswap.
+	 */
+	for (i = 0; i < nr_batch_pages; ++i) {
+		int dlen = (int)dst_sg[i].length;
+
+		if (dlen < 0) {
+			dlen_err = true;
+			if (dlen == -ENOSPC)
+				zswap_reject_compress_poor++;
+			else
+				zswap_reject_compress_fail++;
+		}
+	}
 
-	dst = comp_ctx->buffer;
-	sg_init_table(&input, 1);
-	sg_set_folio(&input, folio, PAGE_SIZE, index * PAGE_SIZE);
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
+}
 
-	sg_init_one(&output, dst, PAGE_SIZE);
-	acomp_request_set_params(comp_ctx->areq.req, &input, &output,
-				 PAGE_SIZE, dlen);
+/*
+ * zswap_compress() batching implementation for sequential and batching
+ * compressors.
+ *
+ * Description:
+ * ============
+ * Compress multiple @nr_pages in @folio starting from the
+ * @folio_start index in batches of @nr_batch_pages; the latter
+ * representing the lesser of the @nr_pages to be batch compressed and the
+ * compressor's batch size.
+ *
+ * @nr_pages can be in (1, ZSWAP_MAX_BATCH_SIZE] even if the compressor does
+ * not support batching. For order-0 folio stores, @nr_pages is 1.
+ *
+ * If @nr_batch_pages is 1, each page is compressed sequentially.
+ *
+ * If @nr_batch_pages is > 1, the compressor may use batching to optimize
+ * compression.
+ *
+ * Error handling is minimal, mostly to update zswap statistics, with catch-all
+ * cleanup for the batch occurring in the @store_pages_failed label in
+ * zswap_store_pages().
+ *
+ * If batch compression is successful, the store processing that needs to happen
+ * post-compression will occur in batches of @nr_pages.
+ */
+static bool zswap_compress(struct folio *folio,
+			   unsigned long folio_start,
+			   u8 nr_pages,
+			   bool *wb_enabled,
+			   struct zswap_comp_ctx *comp_ctx)
+{
+	struct scatterlist *dst_sg, *mod_sg_end = NULL;
+	u8 nr_batch_pages, batch_start, i;
+	bool dlen_err;
+	int err;
 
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
+	 * Need to handle the per-CPU comp_ctx's compressor batch size being
+	 * larger than a non-0 (@nr_pages modulo @comp_ctx->compr_batch_size).
+	 * Locally mark the end of the last @comp_ctx->sgl[] that this store
+	 * batch will use, and unmark it before returning.
 	 */
-	comp_ret = crypto_wait_req(crypto_acomp_compress(comp_ctx->areq.req),
-				   &comp_ctx->areq.wait);
-	dlen = comp_ctx->areq.req->dlen;
-	if (!comp_ret) {
-		if (dlen == PAGE_SIZE)
-			comp_ret = -ENOSPC;
-		else if (WARN_ON_ONCE(!dlen || dlen > PAGE_SIZE))
-			comp_ret = -EINVAL;
+	if (unlikely(comp_ctx->compr_batch_size > 1)) {
+		struct scatterlist *last_sg = &comp_ctx->sgl[nr_pages - 1];
+
+		if (!sg_is_last(last_sg)) {
+			sg_mark_end(last_sg);
+			mod_sg_end = last_sg;
+		}
 	}
 
 	/*
-	 * If a page cannot be compressed into a size smaller than PAGE_SIZE,
-	 * save the content as is without a compression, to keep the LRU order
-	 * of writebacks.  If writeback is disabled, reject the page since it
-	 * only adds metadata overhead.  swap_writeout() will put the page back
-	 * to the active LRU list in the case.
+	 * @nr_batch_pages is constrained by the compressor's batch size
+	 * and the @nr_pages in this store batch.
 	 */
-	if (comp_ret) {
-		if (!folio_memcg_zswap_writeback_enabled(folio))
-			goto unlock;
+	nr_batch_pages = min(comp_ctx->compr_batch_size, nr_pages);
 
-		comp_ret = 0;
-		dlen = PAGE_SIZE;
-		dst = kmap_local_folio(folio, index * PAGE_SIZE);
-		mapped = true;
+	/*
+	 * Compress the @nr_pages in @folio starting at index @folio_start
+	 * in batches of @nr_batch_pages.
+	 */
+	for (batch_start = 0; batch_start < nr_pages;
+	     batch_start += nr_batch_pages) {
+		struct acomp_req *req = comp_ctx->areq.req;
+		unsigned int slen;
+
+		/*
+		 * Clamp the last iteration's batch size if the compressor's
+		 * batch_size does not evenly divide @nr_pages.
+		 */
+		nr_batch_pages = min_t(u8, nr_batch_pages, nr_pages - batch_start);
+		slen = nr_batch_pages * PAGE_SIZE;
+
+		/*
+		 * Send @nr_batch_pages to crypto_acomp for compression:
+		 *
+		 * These pages are in @folio's range of indices in the interval:
+		 *     [@folio_start + @batch_start,
+		 *      @folio_start + @batch_start + @nr_batch_pages).
+		 */
+		acomp_request_set_src_folio(req, folio,
+					    (folio_start + batch_start) * PAGE_SIZE,
+					    slen);
+
+		/*
+		 * The per-CPU @comp_ctx->sgl scatterlists are statically
+		 * mapped to the per-CPU dst @buffers at pool creation time.
+		 * There are ZSWAP_MAX_BATCH_SIZE per-CPU SG lists and dst
+		 * buffers allocated for all compressors.
+		 */
+		dst_sg = &comp_ctx->sgl[batch_start];
+		acomp_request_set_dst_sg(req, dst_sg, slen);
+
+		err = crypto_wait_req(crypto_acomp_compress(req),
+				      &comp_ctx->areq.wait);
+
+		dlen_err = false;
+		/*
+		 * For each output SG list in @comp_ctx->sgl, the @sg->length
+		 * should be set to either the page's compressed length
+		 * (success), or its negative value compression error.
+		 */
+		for (i = 0; i < nr_batch_pages; ++i) {
+			struct scatterlist *sg = &dst_sg[i];
+			int dlen = (int)sg->length;
+
+			if (dlen > 0 && dlen < (int)PAGE_SIZE)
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
+			 * compression, to keep the LRU order of writebacks.
+			 * If writeback is disabled, reject the page since it
+			 * only adds metadata overhead. swap_writeout() will put
+			 * the page back to the active LRU list in the case.
+			 */
+			if (!(*wb_enabled)) {
+				*wb_enabled = folio_memcg_zswap_writeback_enabled(folio);
+				if (!(*wb_enabled)) {
+					/*
+					 * Only write the translated error (dlen)
+					 * into sg->length when err == 0 (e.g., a
+					 * page compressed to PAGE_SIZE). If
+					 * crypto_acomp_compress() failed early
+					 * with a non-zero err without updating
+					 * sg->length (leaving it at PAGE_SIZE),
+					 * preserve it so fail accounting uses
+					 * the actual err instead of -ENOSPC.
+					 */
+					if (!err)
+						sg->length = dlen;
+					goto compress_error;
+				}
+			}
+
+			dlen_err = true;
+			sg->length = PAGE_SIZE;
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
+	/*
+	 * Undo local @comp_ctx->sgl[] sg END marker modifications, if any.
+	 * Restore the default sg END markers on this per-CPU @comp_ctx->sgl[] to
+	 * be as set up in zswap_cpu_comp_prepare().
+	 */
+	if (unlikely(mod_sg_end))
+		sg_unmark_end(mod_sg_end);
 
-	entry->length = dlen;
+	return true;
 
-unlock:
-	if (mapped)
-		kunmap_local(dst);
-	if (comp_ret == -ENOSPC || alloc_ret == -ENOSPC)
-		zswap_reject_compress_poor++;
-	else if (comp_ret)
-		zswap_reject_compress_fail++;
-	else if (alloc_ret)
-		zswap_reject_alloc_fail++;
+compress_error:
+	if (unlikely(mod_sg_end))
+		sg_unmark_end(mod_sg_end);
 
-	mutex_unlock(&comp_ctx->areq.mutex);
-	return comp_ret == 0 && alloc_ret == 0;
+	zswap_compress_fail_account(dst_sg, nr_batch_pages, err);
+	return false;
+}
+
+/*
+ * zswap_update_entries() is called only when all pages in a store batch have
+ * been successfully compressed (subsumes the writeback_enabled fallback in case
+ * of compress errors). The only error that can occur in this phase is zs_store()
+ * allocation failure, upon which an error status is returned to
+ * zswap_store_pages().
+ */
+static inline bool zswap_update_entries(struct folio *folio,
+					unsigned long folio_start,
+					struct zswap_entry *entries[],
+					u8 nr_pages,
+					struct zswap_comp_ctx *comp_ctx,
+					struct zs_pool *zs_pool)
+{
+	const gfp_t gfp = GFP_NOWAIT | __GFP_NORETRY | __GFP_HIGHMEM | __GFP_MOVABLE;
+	struct scatterlist *sgl = comp_ctx->sgl;
+	u8 **buffers = comp_ctx->buffers;
+	int nid = folio_nid(folio);
+	u8 batch_iter;
+
+	/* Caller should ensure that each dst sg->length is > 0. */
+	for (batch_iter = 0; batch_iter < nr_pages; ++batch_iter) {
+		struct zswap_entry *entry = entries[batch_iter];
+		unsigned int dlen = sgl[batch_iter].length;
+		int err;
+
+		prefetchw(entry);
+
+		if (dlen == PAGE_SIZE) {
+			u8 *buf = kmap_local_folio(folio,
+					(folio_start + batch_iter) * PAGE_SIZE);
+			err = zs_store(zs_pool, &entry->handle, buf, dlen, gfp, nid);
+			kunmap_local(buf);
+		} else {
+			err = zs_store(zs_pool, &entry->handle, buffers[batch_iter],
+				       dlen, gfp, nid);
+		}
+
+		if (unlikely(err)) {
+			if (err == -ENOSPC)
+				zswap_reject_compress_poor++;
+			else
+				zswap_reject_alloc_fail++;
+
+			return false;
+		}
+
+		entry->length = dlen;
+	}
+
+	return true;
 }
 
 static bool __zswap_decompress(struct zswap_entry *entry,
@@ -1611,8 +1845,7 @@ static inline void zswap_init_entries(struct folio *folio,
  * xarray. Remaining batch cleanup occurs in zswap_store_pages(), and folio
  * cleanup in zswap_store().
  */
-static bool zswap_tree_stores(struct folio *folio,
-			      struct zswap_entry *entries[],
+static bool zswap_tree_stores(struct zswap_entry *entries[],
 			      u8 nr_pages,
 			      struct zswap_pool *pool,
 			      struct obj_cgroup *objcg)
@@ -1714,13 +1947,15 @@ static bool zswap_tree_stores(struct folio *folio,
 static bool zswap_store_pages(struct folio *folio,
 			      unsigned long start,
 			      unsigned long end,
+			      bool *wb_enabled,
 			      int nid,
 			      struct zswap_pool *pool,
 			      struct obj_cgroup *objcg)
 {
 	struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
-	bool ret;
+	struct zswap_comp_ctx *comp_ctx;
 	u8 i, nr_pages;
+	bool ret;
 
 	VM_WARN_ON_ONCE(start >= end || (end - start) > ZSWAP_MAX_BATCH_SIZE);
 
@@ -1732,12 +1967,25 @@ static bool zswap_store_pages(struct folio *folio,
 
 	zswap_init_entries(folio, start, entries, nr_pages, nid, pool, objcg);
 
-	for (i = 0; i < nr_pages; ++i) {
-		if (!zswap_compress(folio, start + i, entries[i], pool))
-			goto store_pages_failed;
-	}
+	/*
+	 * Locking the comp_ctx mutex once per store batch results in better
+	 * performance as compared to locking per compress batch.
+	 */
+	comp_ctx = &raw_cpu_ptr(pool->acomp_ctx)->comp;
+	mutex_lock(&comp_ctx->areq.mutex);
+
+	ret = zswap_compress(folio, start, nr_pages, wb_enabled, comp_ctx);
+
+	if (likely(ret))
+		ret = zswap_update_entries(folio, start, entries, nr_pages,
+					   comp_ctx, pool->zs_pool);
+
+	mutex_unlock(&comp_ctx->areq.mutex);
+
+	if (unlikely(!ret))
+		goto store_pages_failed;
 
-	ret = zswap_tree_stores(folio, entries, nr_pages, pool, objcg);
+	ret = zswap_tree_stores(entries, nr_pages, pool, objcg);
 	if (unlikely(!ret))
 		goto store_pages_failed;
 
@@ -1756,13 +2004,13 @@ static bool zswap_store_pages(struct folio *folio,
 bool zswap_store(struct folio *folio)
 {
 	unsigned long nr_pages = folio_nr_pages(folio);
+	bool ret = false, wb_enabled = false;
 	swp_entry_t swp = folio->swap;
 	struct obj_cgroup *objcg = NULL;
 	struct mem_cgroup *memcg = NULL;
 	int nid = folio_nid(folio);
 	unsigned long start, end;
 	struct zswap_pool *pool;
-	bool ret = false;
 
 	VM_WARN_ON_ONCE(!folio_test_locked(folio));
 	VM_WARN_ON_ONCE(!folio_test_swapcache(folio));
@@ -1804,7 +2052,7 @@ bool zswap_store(struct folio *folio)
 	for (start = 0; start < nr_pages; start += ZSWAP_MAX_BATCH_SIZE) {
 		end = min(start + ZSWAP_MAX_BATCH_SIZE, nr_pages);
 
-		ret = zswap_store_pages(folio, start, end, nid, pool, objcg);
+		ret = zswap_store_pages(folio, start, end, &wb_enabled, nid, pool, objcg);
 
 		if (unlikely(!ret))
 			goto put_pool;
-- 
2.39.5

