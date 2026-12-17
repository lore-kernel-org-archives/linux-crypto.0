Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797476418;
	b=S6cTMybQhfylpxrHLtVpm2+xLMzlZq+XTYzdeBViRPvKfnuwGaWgG60uuSHiDPAywQs1
	 lQZwx0bH4IKR4HxduuiFnh7ssDOUYEGNu13pTIdxLUcS7495YM0YJaMB52ssHF2QcY1hL
	 i+ZRkkFKMYpiwcYiLFxDt3X8ElE1XXN7FMLKd0omKf1G/KreObUiHczBjrC016Agr0Rsy
	 OBMoKczHKoVxuu1xda6KamkYGyVeF/AIPWzuToJFrU5bAJoCxY7sOKlgm3DFUm7yjm3in
	 ZYRKQ7LrQlfA8K7bJ9SxKC8Xo20lMQfB/e82jh+4+GhtOwH419G1zSA7KP8u8jAiBGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fTU9svmsfQNFJN3/rx4x4oleGlhKqP+LJGIDqJ0i7rU=;
	b=37XSKWPozMILlLXkwewNjEuVMkkF7zTU7DP6c/u+W7szpyCICLadaCXJurZxdi/gmSFn
	 3F8dwVDF/25GGJsM3t1HRbxPZ8fL/pajxU9UBLCgGFzO7+qjRJPhLJ7oPahMYVoN5r37o
	 asAU13ar9CtQMBFh0xuYDYyHmL538fbxsqesbzNU2c4rxIIeXXlQwTWepizPgCn63nQNJ
	 jfHPOxKA65qkKrNIF8KHOHPcq4rSTWIgTnRtjGzUVOl/j9N13DNzF4fEa9LxuaY7FoGUK
	 7ApiK/4/BNXPQ5fNGWmWBjQclCqS6ivgUHWvyjxI1gl8BNcNMuVt39sGWTXjYPnH36A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1+2D9xD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216C1606A324
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 03:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 216C1606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1+2D9xD
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so2921675e9.1
        for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 19:00:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797476416; cv=none;
        d=google.com; s=arc-20260327;
        b=YhOoZ8UPy1GbcLQ5pv72jvSD+8X2vaeNmg2+uB9kg3o/2uWLZhk8RajDOds2kDmY28
         gzz6N3uNQAujk9Nkxb/vSZoiRKh1zD+DzXeVg0CXpyoFAbm2lKIdEnLeUdvsLormE0zM
         W+amtW4DZaok7g6vAvDvQ6oraumr+tJ0HAezLKMtqlu6SPJnCxXj9XctYJG4aOuIyUB8
         n+lV6YfLZ41MK8hXOoZYYxmWqS3jGACcUtu83fhSnzqZIlKXArXUWmVd+jXHwsC8hnGu
         alH0czppViV9wD5QeHi9UWXVkA7Glt7n6B32ub9+XnV9StuyV2x3eGc2p8kfrLtqQ88l
         QaNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fTU9svmsfQNFJN3/rx4x4oleGlhKqP+LJGIDqJ0i7rU=;
        fh=hOWBV4VSunQhcy7XFiCUcQxtHTmfHPR80PxnJIh73FQ=;
        b=nIUzhnk3e5sBCV51M6tFJs4fTySUSTQ/Kr9+mLVp0OMCRCwt/yECOJkQdnKlCmSdZo
         bsHP9dU+as5Ffuj1HPHk/ZoJraYfSz1YhqRufHcq+Lx3k6tmpznYd/6QuqjN6Xkddf9r
         XPs2BwvxifNtCMoalSWBgL1OkZABg/TLMVN51Bo9372W1fQTiUHYf3MHnii4qc8cXOTv
         F1XsiQ8q0H8LkIWm0rPP5SI/4/xmMgMXNc7lXuiQMDMPvbZ8woOnD95Phb++KFK7i6+m
         pn6vg1xKwFXHG//wLH8YDAVNAxnaAJnPqb6L2CrrX07glfZ80Fp1RVz+SgfwNGsxiQtN
         poeg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797476416; x=1798081216; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fTU9svmsfQNFJN3/rx4x4oleGlhKqP+LJGIDqJ0i7rU=;
        b=g1+2D9xD330ObFR6S9WHa8ouJ1Q5SmKm5fTHYBRDXzuJCqmF0I9EdnoPvt55PDfQfy
         iM/IvsYRZ0a/a4NjZH6snsCD+fJ9Afc3Mm/7xCUux9IfusfEN3yRRsZ6hvRnHkkFqk5q
         mIjSu9ua3ynk2dyoE1nITsYgPjIbWuaal3YygD4KvtNg2vvxBU/tw1CcuT7rqM1NAAUU
         ljT8V3QwTZ/rlEW+qKa8aXx2SkLL0db4N+1xFOIuef1G4hs+S+Zz0vdX42HtQwxjp3sl
         3U4VpU6vx28bbXNw6bdqtbl98pxpYc+QZ3SRvqheJdaRZ3ku+Yg3svqhdExGs9bjxNlq
         O78A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476416; x=1798081216;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fTU9svmsfQNFJN3/rx4x4oleGlhKqP+LJGIDqJ0i7rU=;
        b=V4E4f5hK1RdclIBhpC9JHflIsrmEsV1jZ4ohljKo6hOmo06DGuqTSzyLycNKdki52c
         Y99bx32TPasdBp6xv2tmeVHDUwPWP8o8DPFz5f/pydQ786WQJbsZO9EN+4j3sCB5P5Cw
         QHYdtYeotI2JHh0qrWEKekiwKORwO1abBqEBs7To3Ybf9nZJRanBAa1dfd/zxNK7k0Ae
         KUZyOEApcKyKZFk15WGnzyZcLdWdja4ljUWBfCRlcUPFFERHcm975HrUFMCh4j1IqI9d
         KYHXVAzTHTQjsKX0Hbffb4N6Tnq3RAI5ZhBIj4s3XrloU8WeoHRMSGRmkne6BteKY5sv
         gOuw==
X-Forwarded-Encrypted: i=1; AL+hErGXc9+0DllLKquDFkoW5XXP3fQo4ZAhlROHw6rBmgsEro6OV/bXlw5qAA9MEJi2MvuMHwXqB0fwwkb9piA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4UBK4NoAzNcMc9pQgMBt6bHxdtBFyAfgNkraWhBwfFuxD6XW5
	ThPG4yf46b/c0wk51yCXa3lY8ohdS2qwh4Rl1L3Z67w9w9gee0/IGO/ClJY7++fo31krRcb7ASz
	LAnzoio899FoE5+N93YST8p7Lx/E+XvAEEtKr9P8=
X-Gm-Gg: AZFdTZfinfrndi/A08COsRuDT4zSSbs3Z9I45ucEvor64kTEfo3ZIyg4DFRc/FnYutQ
	qGsMa8GpqzRklfLr5PD4Zw0zLGHjcmtyZa8dRRttuKGN64IRv0ioCmQG3/8nyEcHsXB8f4jkM2q
	u4EOr52w2c2vv2O6iQz5dVwwfbceGgp46X7ZqKXI7hCfCttyNL73AXT6mM+luVTw7lq6w/UlFII
	Hl91V88VENN6tlE6YQubwpm/NrOEdNt0ZQhQSjYwcKHronvNzFkCNPtbCQMF5kKmzjhhy0r+im5
	ZvK/6UV3F1/NDjG8MEnHoAuCi4p1sQvzfh4r2EShTz22beHQcKuLHJwhWgGwFvr8qYWqEeCPaTm
	+cvKL6byzT7JsLTERw5d7oWC1qQrS0VVUrLAgcKN2BxyXDo4r3mkqlaty6vwjDnQKeIaLodlYt+
	L0wCRc2pV6QEDRLHX6Ovx8o49cz8lntApj9cGx9MthTDZ/sxTo7XmZDh282ytCSQgn5o2VACGyY
	0ufdlDvvZmvO8+3lAufuU/o
X-Received: by 2002:a05:600c:6209:b0:4bb:6a2d:b438 with SMTP id
 5b1f17b1804b1-4bd9dee265fmr8559355e9.0.1797476416366; Wed, 16 Dec 2026
 19:00:16 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 17 Dec 2026 10:00:05 +0700
X-Gm-Features: Aa3M54rnWhrsqh01bT7bmTDDSskSUr2hVWvBySL0oizbUfo_two2j1Z7SZwq1o8
Message-ID: <CAKEwX=NFxOfv8Z73h6YKNg-RRjAr9OejDO1r2g6J87FUUnoCBg@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, yosry@kernel.org, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:42=E2=80=AFPM Kanchana P. Sridhar
<kanchanapsridhar2026@gmail.com> wrote:
>
>
> v7: Batched zswap_store() framework with compression batching
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> This series is a spin-off of "v14: zswap compression batching with optimi=
zed
> iaa_crypto driver" [1], and focuses on the generic crypto_acomp and zswap
> compression batching enablers. Resuming work on this series following a g=
ap
> since v14 (January 2026). Please note that my email address and affiliati=
on have
> changed from kanchana.p.sridhar@intel.com to kanchanapsridhar2026@gmail.c=
om. I
> have retained the original Intel sign-offs on prior patches for historica=
l
> attribution while signing off v7 of this series with my current address.
>
> Prior versions of this series unambiguously demonstrated the latency gain=
s with
> the new batched zswap_store(), that includes both, store batching and com=
press
> batching, through accurate zswap_store() bpftrace measurements and co-rel=
ating
> this with the higher usemem30 workload level metrics such as Sys time and
> Throughput. The bpftrace data also established clearly that store batchin=
g alone
> was not sufficient for the latency gains: compress batching improves late=
ncy due
> to various optimizations such as reduced locking, compact set up of SG li=
sts for
> crypto_acomp_compress() batching API, consolidated/localized error handli=
ng with
> minimal state unwinding, caching of folio's writeback enabled status obta=
ined
> once, upon the first compression error on a large folio, for reuse in sub=
sequent
> batches of the same folio.
>
> The main focus of v7 was to address Sashiko's and Yosry's comments, and s=
tress
> testing to quantify the performance improvements in workload level metric=
s and
> zswap_store() bpftrace latency incrementally, using usemem30 with the Sil=
esia
> dataset [2].
>
> This was done using an Intel Sapphire Rapids bare-metal instance with 48
> physical cores and by running "usemem30", i.e., 30 concurrent usemem proc=
esses,
> each of which allocates 10G for 10 iterations at scale under stringent 2x=
 memory
> over-commit constraints applied via cgroup memory.high.
>
> The environment was set up to minimize performance jitter so we can under=
stand
> the system-level/workload-level advantages of zswap compression batching =
when
> running workloads at scale.
>
> To summarize the main contribution of this patch series: Batching is intr=
oduced
> in zswap_store() of large folios: we carve out a large folio into batches=
 of
> ZSWAP_MAX_BATCH_SIZE (4 pages) for software compressors, and store each
> batch. Moving the fundamental operations that need to be happen to store =
a page
> to now work at the granularity of a batch offers opportunities to optimiz=
e them
> from these perspectives:
>
> 1) Allocate all zswap entries for a batch upfront; do objcg and pool refe=
rence
>    count increments and objcg zswap charging in bulk, for a batch. Compre=
ss 4
>    pages at a time, store 4 pages at a time in the compressed pool.
>
> 2) Hence, we keep the working set for each of these core store functional=
ities
>    to be focused on a batch, thereby minimizing cache evictions and benef=
iting
>    from cache locality.
>
> 3) Along the lines of (1), we obtain the comp_ctx mutex lock once per bat=
ch,
>    compress the batch, store all pages in that batch, and release the loc=
k
>    once.
>
> 4) Any zswap store functionality that works on a batch can potentially be
>    optimized via bulk-processing/parallelized as a next step, to further =
improve
>    performance.
>
> Performance validation methodology:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> Validation was done with ZSTD as the zswap compressor, with mm-unstable a=
s of
> 12-12-2026 (Baseline: commit 596355856fa1) and with this patch series.
>
> These settings were used to minimize variation:
>
>  - All cores were fixed to run at 2.4GHz with "performance" scaling gover=
nor.
>  - Turbo boost was disabled.
>  - CPU power-saving C-states restricted with:
>
>      GRUB_CMDLINE_LINUX_DEFAULT=3D"intel_idle.max_cstate=3D1 processor.ma=
x_cstate=3D1"
>
>  After booting into each kernel:
>
>   1) Enable PMD mTHP (only).
>
>   2) Constrain the cgroup's memory.high.
>
>   3) Run 2 warm-up iterations of usemem30. Don't use this data for benchm=
arking
>      since sys time typically skews higher for initial runs.
>
>   4) Next, run 10 benchmarking iterations of usemem30:
>      - Log these high-level metrics: Sys time and individual usemem throu=
ghput.
>
>   5) Benchmark summary data includes Sys time and Throughput components f=
rom the
>      10 iterations of usemem30:
>
>      - Total Samples
>      - Mean Value
>      - Std Deviation
>      - CoV (Variance): Coefficient of variation (relative standard
>        deviation) measures spread relative to the mean rather than
>        statistical variance.
>
>   6) zswap_store() bpftrace latency runs were done separately, so as to n=
ot
>      allow bpftrace overhead to skew workload level metrics
>      (Sys time/Throughput).
>
>      a) bpftrace script aggegrates nsec spent in zswap_store() calls.
>      b) bpftrace script uses lhist windows: Much better accuracy than log=
2 hist:
>
>         PMD folios lhist:
>         /* 10000 us - 25000 us in 15 us steps (1000 buckets) */
>         @zswap_higher_order_folio_store_ns =3D lhist($lat, 10000000, 2500=
0000, 15000);
>
>         Order-0 folios lhist:
>         /* 0 - 500 us in 500 ns steps (1000 buckets) */
>         @zswap_order0_folio_store_ns      =3D lhist($lat, 0, 500000, 500)=
;
>
>  All experiments were run without the zswap shrinker enabled, and with de=
fault
>  vm.swappiness of 60. An LLM was used to help generate the benchmarking a=
nd data
>  processing scripts.
>
>  Validation platform:
>  --------------------
>  Intel Xeon Sapphire Rapids bare-metal instance with:
>  - 48 physical cores
>  - 190G RAM
>  - 200G SWAP disk partition
>
> Performance validation with ZSTD on Intel Sapphire Rapids:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D
>  100% memory over-commit, 2048kB mTHP enabled.
>  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>  Workload: 30 concurrent usemem processes, each allocates 6G, and copies =
the
>  Silesia dataset into the allocated memory:
>
>  The original usemem creates synthetic data, which compresses to one size
>  uniformly, which is not representative of real world workloads. To study=
 how
>  zswap compress batching works in realistic scenarios, benchmarking was d=
one
>  with a locally modified version of usemem that does the following if a
>  --read-silesia option is set: it reads the combined Silesia compression
>  dataset [2], which is ~202.12 MiB. After each of the 30 usemem processes
>  allocates 6G, it fills the allocated bytes with copies of the Silesia da=
taset.
>  Hence, we get realistic data being compressed/swapped out and swapped in=
.
>  This helps to quantify the realistic performance benefit of zswap compre=
ss
>  batching at scale.


Or, can we try something else that's not usemem.

Usemem's access pattern is also highly synthetic and simplistic, not
just its data. It can show worst-case overhead - I use it a fair bit
in my vswap testing - but for optimization I think it's not very
relevant... Sure it improves per-zswap-store operation by 1%. How much
does that matter?

Hmmm maybe some sysbench, kernel build, or sth a bit more realistic?

(I thought I saw kernel build, but I can't seem to find it in this version)=
.
