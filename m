Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797835280;
	b=uQcNCqJrbKivWuei6IzWnSc5OOciZqNO6FF97dSShM4yQxHWSX0i3jzbti9m6SQuqO3D
	 +p6Mh/s+OwALBHuktYYgxgmXXF9qEi77EU3ETWfO3oWGtQWFYQQyWBjR98eqWsJTwEfiG
	 q//za3LwyetmTWj+iwR8Nr7BdvZqMIgmJHJFzQPkIM8AIl3JN0FFswK/TDpteqyjEqyTJ
	 oypklUzCa1Q/yhCBjhAGmEq/0WigCNblsuGaonzqFgjDjRSr6LoKpni5OaoK54SojC3Ja
	 h5laVWwuFcSG4Df8+gw1uhavsUSTybnoSGtYAcLLI9pyJ7iqwvG2DrPt8A22kVPhl/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hcvTaHSrPwMn4V299RsaaOApmOK2JzH+mcChmscsqME=;
	b=VtpG/8AFS4WFA8F5zJEjJAd7OJpcrDNb1KstDyL98i6Ylgvc6wh3sUfc52/5Frj1qsJr
	 v+s3eBKwIBzcimMvCdG2+sQ/NeLkBlo0b/lLa0UBk/sjN5/W1USHoPfklR/L1zJQhEzFN
	 hq48fuM9BDgUxBtDx5TDe/CZEXxVkpxKjJWleKqFi2S3lwGr01TPP/gbpp4splVnDe6Ig
	 yGqlPrYsuhhz3LerMlBjaNqKCGwXb+G6Kpa8K9Jrd9RvelT+nW5efns/Wlg7L/px/tOf3
	 NTPZZLx9Oi/y9tfNGCfr1H0s7nvrHVgDBTF7K1uL8xcOHbpk+aCX9nEM+5/9F6BbQVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nKSRfwxN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62282606A333
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 06:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62282606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nKSRfwxN
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c568849c81so2484957e87.0
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 22:41:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797835278; cv=none;
        d=google.com; s=arc-20260327;
        b=iE2NZNxLaUHmtAbq5ah/bLH9HHE8okCP6vNXVDQ27GkDjGqG4sUzwGa+RAsLYCA0SN
         PycTnmpUABxDY19Qbwu+Q6J8kFLr65WtfQ1I3E7QiRDLCsuULtRlhphrYLzHca7+ubmt
         snTLVnjFWHdpjuMJy8eX8LLUQVSuyLEkWEteCpV6qZslru1+YpHARzMdSdW63kLDp+eh
         7CjSiAlG+z06gAkqg6hrjXYMrJ0Yx4wy+Ps/PkF6tTNFHYfBCSaEnQ2ieNA6a52hYhgY
         SEtzijeXqXtfCXWbEzFF37J4wFL6xQ+hoMmZVF27Cdk00KKfOJ1XQq6BDXhT6t9vRuFI
         ks+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hcvTaHSrPwMn4V299RsaaOApmOK2JzH+mcChmscsqME=;
        fh=ZFfKfYfZFR87YTTNY4t4pmv8DDv6++I39ZYSmf8PfCA=;
        b=nYpMmSI/C7KP7ApZhz0aSgekwHqOJ2/WHoa9GRr5wMFCV7SEx25idBbZIOIxR8i+YP
         OewpgZfHEtRfBOUbGT8vPv0azRq1oOvLpsUQtD8wJh9hqQ/ODhTPjgRQILK0GbbmiMJ0
         NRxEmu4TpymqfrHSi80+LxYGjv4CEhQ/NtqQPnpNq7+NzDvw9UANxt4KgklQDVpA9pI+
         2dz4s4OEkLR9gfEjS8Yla9lBndlEVuEMB4+YYqb3tOx6WYADKmkCBdTuhxGW/2F2HhvZ
         x6bNsuP0pUFy9Zhguoo3Yc1Hm31IfhKf00IHr4iB34jtPGbdgxbkoQnpEJGrJ/DHdASC
         juuA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835278; x=1798440078; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hcvTaHSrPwMn4V299RsaaOApmOK2JzH+mcChmscsqME=;
        b=nKSRfwxNpHsE0aluyRX25XlEADthaq6el5+tglm0OrcX7wZYGAqX0+OpNUF+kygAIP
         RJBJTqhgIXxX+ZGruYdjFJRRAsms5O9ppAIsT2+N/KdudGbcB8CA2JnP9NORm1ZBz93c
         o4WbJ6EhqZ5fF2j/4MPV1UzGDqF9mQNAFYi7MnDUIPn6XwsUFqP9FIKssUGJRLB5iKpm
         ASs+Y5jnob9Fqo74RTPaDkCjDihDSAGUjbQC3/SrvQHSYIzlswvTp2u5dEi3+hB/VjYf
         WyulpF8fUuqjX5V/ztA5fruMS7Xmb19YGjEWBbLH8bZuIHXjAmAvboy8yWDBwWUn9eFL
         7rdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835278; x=1798440078;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hcvTaHSrPwMn4V299RsaaOApmOK2JzH+mcChmscsqME=;
        b=Gux7LonRwd/FR2fWpbMaGbffIebXe82qKVl70YvXRyOhuDH7T6qJmOFeoCZvERjwcl
         D/AmV4RzgxKeZf7YTtGjbJjr0VJ0enuv7pkFcGFOsgGciWKsGSvN+eiweDkFXDx0qtcE
         Yav4LX2Jx4w5V9z7qcbg41uskcd+C3ALa5hw9plt2S2gqM775AtCMoB97ytn0rJo6Ldo
         GI+kyMS2NIkzpXSU5C1DTFgH5c9aajGvPfW9kWhckthrWIxfuCxNxwMdSRhFsx3dWPdH
         Q9Pz3lIXz5brV64gdHY0NNc0oAW0aEhDti74TLLJbMU+Zet9ExK3q9LgWo9q21B4Z4zN
         f+qw==
X-Forwarded-Encrypted: i=1; AL+hErGN0JC2q6FnHyFp2FLvekXh+b5o8tASq3xBsa+K0GpgYyq54gQk7wEDHAPQk5dWJbeyXl1dLxaGvXap0rM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9G28y/e76YofNaahetEs0lZhltF1XBxbsSdfAPRWVuQ4bnXTF
	ozLfedwLRuHJxtDNRNa1rwQoRrO24sTh0ZgnAMU5uLExzFpFKT3b4+AunSLV34IAAAvnLcNjS2U
	XGsG7fT0kh61oW+gHkDRhxfAvTEsDrII=
X-Gm-Gg: AZFdTZfV96MyUKH3kSv+hGDKjFJp+/jQt7jN83d4F9mNpy7gdOVztQMRcHQ0mgB0T43
	8NayyTfhg7Pj5UC9Ph1gGW3AE1cN4VdFruwUhfx8OE3G+XFUDN+exXCCIlDSsq/Vy1duVz7Y6R5
	mHF0OgCwLM5gd1bAFHSRQXZ4EipCfWQYMdgBWdWGhBpZUVJb2cXyrdK/k8VqtLX74Q4DAulI4cx
	Y+VwJwIPK6X03OLyJUbZ277prxG+tdi10CAg81pfEhfGZJGgw7bWHVAeiOMgfQLgcR4a5L6E0RE
	+NkLFObjtYeZMWveTqV+DBPZXp9vVnf9j/fJW3gbpRgBQEkix5/5xJx/VuRoYGEv6E75EcWzZvH
	E1Rrj+3IZYmIe00qV3K4+UJk8QMZdoLv3c/HAR5DfF/T8Kj7Fo8ON5Ijx2Q==
X-Received: by 2002:a05:6512:3c8c:b0:5c0:c5e:3d7 with SMTP id
 2adb3069b0e04-5c580a62711mr1504943e87.52.1797835278347; Sun, 20 Dec 2026
 22:41:18 -0800 (PST)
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
 <20261215084216.426-11-kanchanapsridhar2026@gmail.com> <sashiko-outbox-272555@kernel.org>
In-Reply-To: <sashiko-outbox-272555@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 20 Dec 2026 22:41:05 -0800
X-Gm-Features: Aa3M54pSc-E4D52CjlCs5WUQFZqOrYRgVehHAcz8lf1rlsOOkFx8ws7zTER6nSg
Message-ID: <CACpmpoe63+pA4cO+55SJ4YP3qtNanuK6Y4XKssieZRAchJbAoQ@mail.gmail.com>
Subject: Re: [PATCH v7 10/10] mm: zswap: Batched zswap_compress() for storing
 large folios in batches
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:43=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] mm: zswap: unconditional 4x per-CPU buffer alloc in
>   zswap_cpu_comp_prepare()
> - [Medium] mm: zswap: holding comp_ctx mutex across 4-page batch in
>   zswap_store_pages()
> - [Medium] mm: zswap: unresolved maintainer Nacked-by on batched
>   zswap_compress()
> - [Low] mm: zswap: commit message contradicts struct zswap_comp_ctx and
>   prior commits
> --
>
> commit 00e8ad75811c7554f6a00feab8113f3824291c73
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> mm: zswap: Batched zswap_compress() for storing large folios in batches
>
> This commit replaces per-page compression in zswap_store_pages() with a
> two-phase batched zswap_compress() that compresses pages into per-CPU
> scatterlists and destination buffers before storing them into zsmalloc vi=
a
> zswap_update_entries().
>
> > As noted in previous commits in this series, ZSWAP_MAX_BATCH_SIZE
> > per-CPU compression buffers are available for sequential and batching
> > compression algorithms.
>
> [ ... ]
>
> > When the first phase finishes, the compressed buffers and compressed
> > lengths for the batch are available in the acomp_ctx->comp.sg_table->sg=
l
> > scatterlists.
> >
> > In the second phase of zswap_compress(), a new zswap_update_entries()
> > iterates through the (up to) ZSWAP_MAX_BATCH_SIZE SG lists in
> > acomp_ctx->comp.sg_table->sgl, allocates zsmalloc memory and copies all
> > compressed buffers to the compressed pool.
>
> [Severity: Low]
> Do these commit message descriptions match the code and earlier patches i=
n
> the series?
>
> struct zswap_comp_ctx has no sg_table field; it embeds
> sgl[ZSWAP_MAX_BATCH_SIZE] and buffers[ZSWAP_MAX_BATCH_SIZE] directly, and
> zswap_update_entries() indexes comp_ctx->sgl and comp_ctx->buffers.
>
> Also, no earlier patch in this series allocated multiple per-CPU buffers;
> this commit replaces u8 *buffer with u8 *buffers[ZSWAP_MAX_BATCH_SIZE], a=
nd
> commit "crypto: acomp - Add API to get a compression algorithm's batch-si=
ze"
> states that zswap uses the minimum of zswap limits and the compressor's m=
ax
> batch_size to allocate batching resources.

Thanks for the catch! I have updated the commit log to be accurate.

>
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index b456ff12cecf4..c0073a3569c0f 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
>
> [ ... ]
>
> > @@ -898,10 +918,37 @@ static int zswap_cpu_comp_prepare(unsigned int cp=
u, struct hlist_node *node)
> >               goto fail;
> >       }
> >
> > +     /*
> > +      * Constrain the crypto algorithm's batch size by ZSWAP_MAX_BATCH=
_SIZE,
> > +      * store this in the per-CPU zswap_comp_ctx's @compr_batch_size.
> > +      */
> > +     acomp_ctx->comp.compr_batch_size =3D min(ZSWAP_MAX_BATCH_SIZE,
> > +                                            crypto_acomp_batch_size(ac=
omp_ctx->acomp));
> > +
> >       ret =3D zswap_acomp_req_init(&acomp_ctx->comp.areq, acomp_ctx->ac=
omp);
> >       if (ret)
> >               goto req_fail;
> >
> > +     /*
> > +      * Allocate ZSWAP_MAX_BATCH_SIZE dst buffers for all compressors.
> > +      */
> > +     for (i =3D 0; i < ZSWAP_MAX_BATCH_SIZE; ++i) {
> > +             acomp_ctx->comp.buffers[i] =3D kmalloc_node(PAGE_SIZE, GF=
P_KERNEL, nid);
> > +             if (!acomp_ctx->comp.buffers[i]) {
> > +                     ret =3D -ENOMEM;
> > +                     goto fail;
> > +             }
> > +     }
>
> [Severity: Medium]
> Should zswap_cpu_comp_prepare() allocate destination buffers according to
> compr_batch_size rather than unconditionally allocating ZSWAP_MAX_BATCH_S=
IZE
> buffers for every compressor?
>
> No in-tree crypto compressor currently sets alg->batch_size > 1, so
> crypto_acomp_batch_size() returns 1 for all in-tree configurations.
> Allocating four PAGE_SIZE buffers per online CPU per pool quadruples
> permanent per-CPU buffer memory (+12 KiB/CPU on 4K pages, +192 KiB/CPU on
> 64K pages, kept for the lifetime of the pool) and expands
> struct crypto_acomp_ctx per possible CPU.

The idea behind processing ZSWAP_MAX_BATCH_SIZE pages in large folios
as a batch is to save latency, as the data shows.

>
> For order-0 folios, the two-phase loop and per-call
> sg_mark_end()/sg_unmark_end() also add overhead without batching benefit,
> regressing 4K zswap_store() latency across all percentiles in the benchma=
rk
> above (29.203 to 29.345 us average).

Although there is a slight impact on zswap_store() latency of order-0
folio with batch compression, the overall zswap_store() latency for
both, PMD and order-0 folios improves wrt mm-unstable. The minor
order-0 folio latency impact of zswap_compress() can be more than
recovered when this batch compression framework is used for reclaiming
a batch of folios from shrink_folio_list().

>
> [ ... ]
>
> > @@ -918,88 +965,228 @@ static int zswap_cpu_comp_prepare(unsigned int c=
pu, struct hlist_node *node)
>
> [ ... ]
>
> > +static bool zswap_compress(struct zswap_store_context *zc)
> > +{
> > +     u8 nr_batch_pages, batch_start, comp_batch_iter;
> > +     struct scatterlist *sg, *dst_sg;
> > +     bool dlen_err, last_sg;
> > +     unsigned int slen;
> > +     int err, dlen;
>
> [Severity: Medium]
> As reported by Yosry Ahmed on v6 [1], there is an unresolved Nacked-by fr=
om
> a zswap maintainer on this batched zswap_compress() architecture.
>
> This version keeps the same two-phase batched compression path and
> unconditional per-CPU buffer allocation even though no in-tree compressor
> sets alg->batch_size > 1, while the ZSTD sys time and throughput deltas
> remain within the reported CoV alongside a 4K folio latency regression.  =
Has
> this objection been resolved before proceeding?

I don't believe the ZSTD Sys time and Throughput improvements are
noise/variance. Please note that these improvements are seen
consistently across 10 runs of usemem30 reading the Silesia
compression dataset under 100% memory over-commit, hence represent a
lower-bound on improvements that can be expected with real-world
workloads.

>
> [ ... ]
>
> > @@ -1728,11 +1915,19 @@ static bool zswap_store_pages(struct zswap_stor=
e_context *zc,
> >
> >       zswap_init_entries(zc, pool, objcg);
> >
> > -     for (i =3D 0; i < zc->nr_pages; ++i) {
> > -             if (!zswap_compress(zc->folio, zc->folio_start + i,
> > -                                 zc->entries[i], pool))
> > -                     goto store_pages_failed;
> > -     }
> > +     /*
> > +      * Locking the comp_ctx mutex once per store batch results in bet=
ter
> > +      * performance as compared to locking per compress batch.
> > +      */
> > +     zc->comp_ctx =3D &raw_cpu_ptr(pool->acomp_ctx)->comp;
> > +     mutex_lock(&zc->comp_ctx->areq.mutex);
> > +
> > +     ret =3D zswap_compress(zc);
> > +
> > +     mutex_unlock(&zc->comp_ctx->areq.mutex);
>
> [Severity: Medium]
> Does holding comp_ctx->areq.mutex across the entire store batch regress
> contention and reclaim tail latency for large folios?

I have not seen any regression with usemem30 reading the Silesia
compression dataset, only an improvement.

>
> Previously, each page re-sampled raw_cpu_ptr(pool->acomp_ctx) and held th=
e
> mutex for a single compression and zs_store().  Now, for sequential
> compressors (compr_batch_size =3D=3D 1), one mutex hold spans up to four
> crypto_acomp_compress() calls plus four zs_store() calls in
> zswap_update_entries().

Please also note that zswap_compress() latency improves due to the
compact crypto API for batching, which minimizes per-page SG list
setup. This makes the mutex lock optimization viable, as demonstrated
by the usemem30 Silesia experiments run at scale under stringent
memory over-commit constraints.

>
> As noted in commit eb2cb0491cb0 ("mm: zswap: use separate compression and
> decompression requests"), stores serialize on this mutex, so high-priorit=
y
> reclaiming tasks (direct reclaim or MADV_PAGEOUT) can stall up to 4x long=
er
> behind a running or preempted store, and a task that sleeps and migrates
> stays pinned to the remote CPU's comp_ctx for the rest of the batch.
>
> [1] https://lore.kernel.org/r/CAO9r8zMbdO7_U_dBYCtYzP7W=3D+46cQEtT_31MKco=
5VqD=3DYSTDw@mail.gmail.com
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084216.42=
6-1-kanchanapsridhar2026@gmail.com?part=3D10
