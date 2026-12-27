Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798370425;
	b=WMfToNE88eqD1lBSlQgoSDtimSWM18d9Fqj4cr0R2v/3SOhc+UO/U/HQRFUsZW3MPp25
	 db0Am7E5XfiCK1oU+8CeRtuVFRV6/PSCumTgZofqHtkgKmRDW2Y5JlK+aHpr/su2UCz9k
	 JIVKPQxHxBhpyizMwZJuMBcCF4MzpektAmGAv0C6G7S45ZJcy21QFt6cxp8g9dDaag2PN
	 BV+2/RTAZd0CmcIqsit8I+oCC2c61yxO7I25Jy2bSoc4mzytQ1O4m9gCZRBh69O3/s4Cm
	 51u/GIkjPX5XydDKNWXFVCB/E/uIVL7lLhbX/fzlHRB8CRc4jnulQx95sJ0a+/8vfIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dW+wbLeE19z1LKDN1k+hM/RogxHPbI4vAxDxlJN8uFA=;
	b=VfnC202bNOW49samOeEvjgsXe5rHrJHhbyxjfqjpOL8ckihhT9F9GDMrxz3faOu2Qxo7
	 jNj6ZTbA2+GjY9fzAPI4rzcX0fmG6Qkud3mUckDJzaFlg9sLVUsKb8zlU/I/wed02YIWW
	 c/uFADtdOzS1dtj51G5FvzHf5KiFpTElcAZ7qlBgiQMJjFbPYcDAjP30atsGbVkPZaU2C
	 h1TpuFNrpl+h2Id2baRLD4qsLInf8mJq+P5ou2iKaRhtEOoTeoMa9RS1vCZ8vLNT2VsNU
	 XkCnLZnP/Zts+tkw/tNC2d+VbaWfLDDebsPU4slTDzR8PiAQWdVfGmE7GPPnZ4v0CRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wS8yhLrn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94EC2606A31F
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 11:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94EC2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wS8yhLrn
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c5c43be287so2304183e87.2
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 03:20:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798370423; cv=none;
        d=google.com; s=arc-20260327;
        b=N9rIEk0p1t2yHGSn0SKhtMytOzfOLiot2RP2CmVNTwpTMUlg2mooeWeDXPO5DN1JLu
         ayOs4+ASC1gY/ooNVVefEpmbWquCzdNTOOeO36v++uvXkxCDimvNpzWpNT33F3hAM5OT
         l65WL/S+qbjqKDzAJ1avJ0BV5QLe1+P7Q1ZX33DCCU7yVneAdcHMSb32Wgi9InRUuqzY
         4a+SoHo4osfiZTgmQ6/4Bmq6qr5vgywej23j75DBwatElvWTUkEJQaFVeRmlLsCY7VfR
         mbvXKlCTbkeXrgOA0J80hToOIMYbuk1LoPDOXSix9PZTzXXM3xFWaBDhvMbJkfHDCaD1
         eHNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dW+wbLeE19z1LKDN1k+hM/RogxHPbI4vAxDxlJN8uFA=;
        fh=GVUKD12hWVaXmVAv1k+0ArUqnPuI2uhorPAYARjnTE0=;
        b=l5x9d1z5XnDFLgQoqg/FLScccbnRReTy6jCGMD/dR1ICHaQmA4PQopCiys/fy6bZLW
         3EfeSZkFp8Wq2k1jHGIlI9EmMYxtZgywRpbltTsYKCaoULcoNWdlSeBhCwTjSFZrISwa
         seFFoGVtGq3LBBHO3WOb5XfqU399WSaIO16belLA21U3GLAa2DzWlBEv95hIeCAqj3zU
         fDLsiaMbHzbt2zJPMe9gGIiTKucX5sxe0xrKfYDgAKwJDD87UtR2CM9hk0vJdCEAHYLA
         HVz2LpYbmRX8ZetqJnpa0Hu07oIjEM4HTyvDmUFmXlJzQcohKl1F8BiuyVeFa6+jFCKz
         PXxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370423; x=1798975223; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dW+wbLeE19z1LKDN1k+hM/RogxHPbI4vAxDxlJN8uFA=;
        b=wS8yhLrnWl4qkLe1Oil5PAjAkjufMZXgEs1/bF+CSyIjg3mepBJzIcF4fZtD7UrUUJ
         E/0KxzGBQUHxiv30yxDnh6+axQhVA1/LnQw+rON5l9oqPkXiK8Ov9Hl/B/jLG+ATs3xc
         c9fm+fxvp2fQ8vuEo2MGSkislZ+//mz/WOGobUnFFvJ7X/dT2svR60Mo45SUIYfJi7zf
         9TvvQ32hgWOKtq4SF4gtVkhf3ngVJU1m3gBt2pEWHG0EOnBUFCWod7vUw6iVu0TwWTkl
         Vg8E3+7U/hydBIDaHckT50sexkAhggE3mElN65ZV8pU2f9iYUPH/MHSVZAjBS5lRNLtn
         ImlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370423; x=1798975223;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dW+wbLeE19z1LKDN1k+hM/RogxHPbI4vAxDxlJN8uFA=;
        b=m99EEsZYrfZco8v6X/Bktew9mi/8TJGGwG5bxjvVgCfBaLf5X0lVmVMk6EqXLzBgXs
         Y99qh/01g6dWwSh66IhbwX0GqE9vrZWXDIMbELT7Zv1XM8M2UW1XhnR9khMp7+PcLeEe
         m7Uwspvm7ZS/IvYjRKZ36U51ZjqA1iS9BmnzOrrQyaV8Vb6LnVDjWgjrMTAGUGddybTr
         dk4ZNXW41SwNY7LZ8YUuUGhVpU/JyBVVUmj22eIuKNENVrYMQmu0Up5zom8Xvor/dsRh
         A7hSoEMIu5ls2q4aJymS4809c/ZU7/AT30jKf2WfEILwCoEfK6FyxuJCruMpnRiJgMzH
         BlpQ==
X-Forwarded-Encrypted: i=1; AL+hErGLGhSRcSqRcJeRrttt2sCq+s7Nlt18OYapl4Hr/ZgJkzMY6JBEJGOtHGQKzm65EBQcttaY02p0c6IO6Sg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVZZthce9lxEmOrsGk8A7YdjK8rxmmgkvNbSAsAc6loG6ALztq
	6ZD4veVkl9f8OslXI3U6SXwjg5u5Tzw2OfztG+X8gylT5dvJ0BVjenBrcA8fzKu0b0eHi2mPaoM
	2Eakg1M4SuMNw6NepBL8Rj/q+1TbLiL0=
X-Gm-Gg: AZFdTZc9YaS5cyQDv62qMKZ9xFLldetCrHNwvn+7vNw63BITtBHIOY5muMDVePA3ON/
	lmZ0RuKwOQKY+C08CpZ1Hrx4CYSyt7+Hy1zR3mjBvaipXK7E0ljXlNi2zuIW+9Ytv9UCYQWiAd2
	/Cg+D3Ffn4eBG6H7W9gch+zWdYpgiF3RHxloMEzf4ax6DMtxyFcfy1LUF8nK893ogPn+XfL8Bn5
	C+oO9Dg1uek/ud3yny7sz+WKJnwGJzUzf/b0GKWDh3hLy1csC+0rnFVnXY9vYNlTGwnkgGrBvZa
	WkI4TtM2WFCglZB3r/sS7fz82artgw/p7rs1OecE2Ttu8xDh0+WsNg9pKy4nk9XKlHT7zJ0LveD
	O0xBvDL60tP2LZ1LP0xBeDTJ3jUV10TUjekjl/8WeE8MN6zmZSp9Jk+3QrcCaNTQ+HJWhpuAJUD
	OLG1U=
X-Received: by 2002:a05:6512:3d0a:b0:5c1:5cee:632d with SMTP id
 2adb3069b0e04-5c5a3d09ef7mr3413686e87.32.1798370422590; Sun, 27 Dec 2026
 03:20:22 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <20261221064238.7333-11-kanchanapsridhar2026@gmail.com> <sashiko-outbox-283882@kernel.org>
In-Reply-To: <sashiko-outbox-283882@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 27 Dec 2026 03:20:10 -0800
X-Gm-Features: Aa3M54pnsLteyxdmkJANo7fvCiP2zJ6O8SiYrOoK7TEFXe6QDteAr0NEUEJJyPk
Message-ID: <CACpmpoe+sM5a_UjFtkBFp0oi99is7BY8SsXGZ=BuCbSn562qag@mail.gmail.com>
Subject: Re: [PATCH v8 10/10] mm: zswap: Batched zswap_compress() for storing
 large folios in batches
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 10:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] mm: zswap: missing SG_END and stale sg->length on partial
>   compress batches
> - [Medium] mm: zswap: zswap_acomp_req_init() sets unit_size on async
>   decompress req
> - [Medium] mm: zswap: holding comp_ctx mutex across 4-page batch in
>   zswap_store_pages()
> - [Medium] mm: zswap: unconditional 4x buffer alloc and deferred
>   zs_store() for batch 1
> - [Medium] mm: zswap: unresolved maintainer Nacked-by on batched
>   zswap_compress()
> --
>
> commit b6e414165320a6731088dc0d923d0100c67adb10
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> mm: zswap: Batched zswap_compress() for storing large folios in batches
>
> This commit replaces per-page compression in zswap_store_pages() with a
> batched zswap_compress() that allocates ZSWAP_MAX_BATCH_SIZE per-CPU
> destination buffers and scatterlists, compresses pages in chunks of the
> compressor's batch size, and stores the compressed results in zsmalloc
> via zswap_update_entries().
>
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index e84ef2739502a..f67a371c051e4 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
>
> [ ... ]
>
> > @@ -149,10 +151,22 @@ struct zswap_acomp_req {
> >       struct mutex mutex;
> >  };
> >
> > -/* The compression mutex also protects the output buffer. */
> > +/*
> > + * The compression mutex also protects the output buffer(s).
> > + *
> > + * @compr_batch_size: The max batch size of the compression algorithm,
> > + *                    bounded by ZSWAP_MAX_BATCH_SIZE.
> > + *
> > + * @sgl: Array of ZSWAP_MAX_BATCH_SIZE scatterlists for batch compress=
ion.
> > + *       As part of the zswap_pool's per-CPU "struct crypto_acomp_ctx"=
, each
> > + *       scatterlist in @sgl is statically mapped to the dst @buffers =
at pool
> > + *       creation time for fast per-CPU processing of batch compressed=
 data.
> > + */
> >  struct zswap_comp_ctx {
> >       struct zswap_acomp_req areq;
> > -     u8 *buffer;
> > +     u8 compr_batch_size;
> > +     struct scatterlist sgl[ZSWAP_MAX_BATCH_SIZE];
> > +     u8 *buffers[ZSWAP_MAX_BATCH_SIZE];
> >  };
>
> [Severity: Medium]
> As reported by Yosry Ahmed on v6 [1], is the Nacked-by from a zswap
> maintainer on this batched zswap_compress() architecture still unresolved=
?
>
> v8 keeps the same two-phase batched design, per-CPU scatterlists, and
> unconditional ZSWAP_MAX_BATCH_SIZE buffer allocations even though no
> in-tree compressor advertises batch_size > 1, while still acknowledging a
> slight order-0 folio zswap_store() latency impact.
>
> [ ... ]
>
> > @@ -898,10 +921,47 @@ static int zswap_cpu_comp_prepare(unsigned int cp=
u, struct hlist_node *node)
> >               goto fail;
> >       }
> >
> > +     /*
> > +      * Constrain the crypto algorithm's batch size by ZSWAP_MAX_BATCH=
_SIZE,
> > +      * store this in the per-CPU zswap_comp_ctx's @compr_batch_size.
> > +      */
> > +     batch_size =3D min(ZSWAP_MAX_BATCH_SIZE,
> > +                      crypto_acomp_batch_size(acomp_ctx->acomp));
> > +
> > +     /*
> > +      * Only support power-of-2 compression batch sizes. Fall back to =
the
> > +      * nearest smaller power-of-2 if the crypto algorithm's batch siz=
e does
> > +      * not meet this criterion.
> > +      */
> > +     batch_size =3D batch_size ? rounddown_pow_of_two(batch_size) : 1;
> > +     acomp_ctx->comp.compr_batch_size =3D batch_size;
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
> Should zswap_cpu_comp_prepare() allocate compr_batch_size buffers instead
> of ZSWAP_MAX_BATCH_SIZE?
>
> For all current in-tree compressors, crypto_acomp_batch_size() returns 1,
> so this quadruples permanent non-reclaimable per-CPU buffer memory per
> pool (+12 KiB per online CPU with 4 KiB pages, +192 KiB with 64 KiB
> pages) since CPUHP_MM_ZSWP_POOL_PREPARE registers no teardown callback.
>
> Deferring zswap_update_entries() until all pages in the store batch are
> compressed also wastes compression of later pages if zs_store() fails on
> an earlier page under memory pressure, and evicts earlier buffers from
> L1d before they are copied to zsmalloc.  Storing each compr_batch_size
> chunk inside the compression loop would need only compr_batch_size
> buffers per CPU while preserving batching when compr_batch_size > 1.
>

I suppose we trade off the working set cache locality benefit in the
most common case, for "the wasted compression" penalty in the
infrequent zs_store() failure case.

> > +     /* Set up scatterlist END markers for batch compression. */
> > +     for (i =3D 0; i < ZSWAP_MAX_BATCH_SIZE; i +=3D batch_size)
> > +             sg_init_table(acomp_ctx->comp.sgl + i, batch_size);
> > +
> > +     /*
> > +      * Statically map the per-CPU destination buffers to the per-CPU
> > +      * SG lists; crucial for performance.
> > +      */
> > +     for (i =3D 0; i < ZSWAP_MAX_BATCH_SIZE; ++i)
> > +             sg_set_buf(&acomp_ctx->comp.sgl[i], acomp_ctx->comp.buffe=
rs[i], PAGE_SIZE);
> > +
> >       /* Skip the per-CPU request when decompression can use the stack.=
 */
> >       if (acomp_is_async(acomp_ctx->acomp)) {
> >               ret =3D zswap_acomp_req_init(&acomp_ctx->decomp, acomp_ct=
x->acomp);
>
> [Severity: Medium]
> Should acomp_ctx->decomp leave req->unit_size at 0 instead of PAGE_SIZE?
>
> zswap_acomp_req_init() unconditionally calls acomp_request_set_unit_size(=
)
> with PAGE_SIZE, whereas sync on-stack decompression leaves unit_size at
> 0.

I have modified this to set the async decomp req's unit_size to 0.

>
> __zswap_decompress() passes a 1-to-2-entry zsmalloc input scatterlist for
> a single compressed page to crypto_acomp_decompress().  An async
> CRYPTO_ALG_REQ_SEG driver that treats non-zero unit_size as independent
> per-SG segments can fail decompression on two-segment objects.
>
> Setting unit_size only on acomp_ctx->comp.areq.req avoids this until
> batch decompression is implemented.
>
> [ ... ]
>
> > +             dst_sg =3D &zc->comp_ctx->sgl[batch_start];
> > +
> > +             /*
> > +              * The per-CPU @zc->comp_ctx->sgl scatterlists are static=
ally
> > +              * mapped to the per-CPU dst @buffers at pool creation ti=
me.
> > +              * There are ZSWAP_MAX_BATCH_SIZE per-CPU SG lists and ds=
t
> > +              * buffers allocated for all compressors.
> > +              */
> > +             acomp_request_set_dst_sg(zc->comp_ctx->areq.req, dst_sg, =
slen);
>
> [Severity: High]
> Can a partial compress batch expose trailing scatterlist entries with
> stale negative-errno lengths to a batching compressor?
>
> zswap_cpu_comp_prepare() places SG_END markers only at compr_batch_size
> boundaries.  When nr_batch_pages < compr_batch_size (such as any order-0
> folio with compr_batch_size >=3D 2), dst_sg[nr_batch_pages - 1] is not
> marked SG_END.
>
> If an earlier batch on the same CPU fails via compress_error, negative
> errnos such as (unsigned int)-ENOSPC (0xffffffe4) remain in
> comp_ctx->sgl[].length.  On the next partial batch,
> crypto_acomp_init_dst_lengths() only resets the entries covered by
> req->slen:
>
> crypto/acompress.c:crypto_acomp_init_dst_lengths() {
>         struct scatterlist *sg =3D req->dst;
>         unsigned int rem =3D req->slen;
>
>         while (sg && rem) {
>                 sg->length =3D req->unit_size;
>                 rem -=3D min(rem, req->unit_size);
>                 sg =3D sg_next(sg);
>         }
> ...
> }
>
> The trailing entries remain chained onto req->dst with ~4 GiB lengths
> backed only by PAGE_SIZE kmalloc buffers.  A batching DMA driver that
> walks sg_nents(req->dst) will attempt out-of-bounds DMA mappings, causing
> IOMMU faults or memory corruption, and sg_last(req->dst, nr_batch_pages)
> will hit BUG_ON(!sg_is_last(ret)).
>
> Marking SG_END on dst_sg[nr_batch_pages - 1] for partial batches and
> unmarking it after completion, or resetting stale lengths on error exit,
> would keep req->dst terminated at nr_batch_pages.

Thanks for catching this. I have fixed this in v9.

>
> [ ... ]
>
> > @@ -1730,11 +1931,19 @@ static bool zswap_store_pages(struct zswap_stor=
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
> Does holding comp_ctx->areq.mutex across the entire 4-page batch hurt
> reclaim tail latency under CPU oversubscription?
>
> For all current in-tree compressors (compr_batch_size =3D=3D 1), this sin=
gle
> mutex hold now spans up to four sequential crypto_acomp_compress() calls
> and four zs_store() calls in zswap_update_entries(), quadrupling the lock
> hold time compared to locking per page.
>
> Because zswap stores serialize on comp.areq.mutex, as noted in commit
> eb2cb0491cb0 ("mm: zswap: use separate compression and decompression
> requests"), higher-priority direct reclaim or MADV_PAGEOUT can wait up
> to four times longer behind a running or preempted store.
>
> If the task sleeps on mutex_lock() or crypto_wait_req() and migrates, it
> also stays pinned to the remote CPU's comp_ctx for the rest of the batch.

This is a good point, however, please note that per-page
zswap_compress() latency is lower with batching (due to elimination of
SG tables setup overhead, working set/cache locality benefits of
breaking down batch compression vs. batch zs_stores). As a result of
the cost amortization, the per-page batch compress latency gain
mitigates holding the lock across a batch of 4, thus propagating the
latency savings to zswap_store() from not having to acquire/release
the mutex 3 times, as compared to the baseline.


>
> [1] https://lore.kernel.org/r/CAO9r8zMbdO7_U_dBYCtYzP7W=3D+46cQEtT_31MKco=
5VqD=3DYSTDw@mail.gmail.com
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221064238.73=
33-1-kanchanapsridhar2026@gmail.com?part=3D10
