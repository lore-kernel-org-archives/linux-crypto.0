Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796709757;
	b=Mhw580AzTTzX+aNtRTzm6r9guTOHZw4HYDmM+yMh5vJMxZIiOKjnFQUPa55veJSrjQqH
	 Y9FxX/JmsVDNH/gHdkp6ypCy+SDwzaqkw3FUH3SKCpdinwlZ/CGTdyvbuFbAHqPvBRDdY
	 2CzByvoUlYj8xGz2yViuApVpgSDHSLFQVDdDxQy/8nBeB7jS7MPbgPBBOWPSCndQFNOaE
	 v2TcLw7uzYBGXPhVvTuwlhbVelPZH5WItqd3/bP60uTZhdK6jd4k4n72W5OHoQX0XRCqX
	 BdrQmT9EXDk7HGMAbCIc26iUWTzvDDeWS6pVwikaWWKsKFyDo8q0qbCSV6bYYXJpQVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=viQrAzv/wiUZFFJ0nB4XdVXhBKLn2leYIQZuHfbkNE4=;
	b=CEPtm1dbAlGUkCkmPhhMnFzDppR86IQhVMZHwexn3U+dFVkanHndurca0vn3IvMsfWGp
	 PY2fqu/qU7jln3qsNZE85tE9zTacIb0+NZPyHfQXkoJZbTPFiM6nWp8W27txbhFW7nLdt
	 M52E8UmdPCnom4G5N1H9jyPI0bAFB41JbLW3gfE8GzQW+rxed1TCPQUX7MNTohMJjYweM
	 cslSt7exnin+INBMvc1jbqqTtqtm6NLrflwgtZPu+cq11EJtzUQpgzqymUBaqSzWT5A0p
	 1tO+V2XqvcdvlN4M03hEwshtf+RnQkV6ITBglO9MzqiuHslTgrGQPeIGTsI4nPR0LcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RCs9AofH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD75606A32F
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 06:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD75606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RCs9AofH
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so1269363e87.3
        for <linux-crypto@vger.kernel.org>; Mon, 07 Dec 2026 22:02:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796709755; cv=none;
        d=google.com; s=arc-20260327;
        b=ToWqkORI2L8d0Ss6hXXkYfPv6LtJ+DVg0P/DEpNJ+ae4HjBNuwB4AojKq+cZHINvHZ
         2qRcfNGstk5Zp8uOoYZmwZ+09iVVDkTaPeW846jUupfT64QMR1a+tFfeCdifaqnatN8G
         30q/krUkcEu720ruqN74mHOtMNiFDWGWIhLQxMRRbpCVtYMGiZo3OphjDfy/TVUZ+Rzc
         okM2VQjpw7qDRP61OvfnaKPuwHM0GMr623T45zMviPMO7/1l0dNUNRLcE98wf0SlKjbB
         yvV6s6+L+FO8GGtU6jYlPG9qNiXgVhFVFUTtM6KQf+kkvCFYpjPJQEi/vm4bJoVdkzbt
         UtfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=viQrAzv/wiUZFFJ0nB4XdVXhBKLn2leYIQZuHfbkNE4=;
        fh=rdxgbBV1+eZYI4+9ktoOcARWH8iKNRvUx7/47a9ZjHk=;
        b=J67iByXAm1Dx6Xr/zKCsyIcjWYHW+8siwMtti4yNWronQQLYKmgaHs8o1wkfkonI8L
         2MUm+I3gxj+EVi2DhXr+jHmxH9OuJ0Grflx+cKQwYMtQ8Bvjq4y6dygNbeEMLJ1qjdnk
         wRedILu8vRc1Imk+xDdzO5pdIJntkI/7E1haSGujNENmnlD2QeA5UAwDxh/Tz1UGgcAr
         wIKieRIkNL6MvbH17j7EgP7GJA049V0aVnXrcdt1ztRV9FvrMPPlYXfjyAbxsP3ggzOS
         +pbBcXkitBgm+Xh3E/Zr5jtdcL7Mm/KquQh149dXW/bpUbftWwBHI6Mgvu0ZOTxOVe/w
         vQdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796709755; x=1797314555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=viQrAzv/wiUZFFJ0nB4XdVXhBKLn2leYIQZuHfbkNE4=;
        b=RCs9AofHPck1XFmN9Pv3jDGiWnXzmzjHLX4f4aGM/NzttaMcCxYu0Rk3120Jrcg3aI
         6IaNHqeTrUS+xVy7fKk+mOHc3N+ZpKRD2u3Inmc2hvviEbOUsWYNncXZqrC8uW4/BcgT
         JcUj40MMu4tComwLIBHqiLRthQVIplJEmWeLhgu/g3QfUqhb2PZNNFqEelpNhQ/uz4d6
         GASo1k5CKO03btk9G3mHpUnmVoq6y5NV6d8CaPaKpPh/dCEVBR/r9CR2fID44OngHpnh
         +GP2Yq31Al28ALA1oP/ukSNBnqtyO6QY3h85RsZNt3/juqcTAet7WlbLAQPIFExk9vdP
         cjIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796709755; x=1797314555;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=viQrAzv/wiUZFFJ0nB4XdVXhBKLn2leYIQZuHfbkNE4=;
        b=OmJWDKgVUR/UVA73LfpLVg6UJkpOu8LYYIS03RAt5xZjCZ2jXLlDeTj6h0UoHKdDeV
         cn1ZGLMcICTFcBZTDzLOkVBa6L/Cm6wxW6BQTwDJELDZPfkc1lx9IkPI4ZhSsz3h5jbU
         OEHNzcqf+ffCzxKHvZLt/quMV7O7J83yahFaZJeH0Kd549+w0rumEDW30AI1VXBZ8gi/
         KOh3wWLI9bIrbj5dnslIzehMwaIVM5EV7JaLZT6mcqQM/LUZ34evzmGdHaJQiPDCBmF+
         h7X92mq9rGn1Nr7y9DzdPzg3kPwJI1c3HxUMEZoWU4QFZcVfHSNRSgYRm7n6Hp71Meu0
         w9Aw==
X-Forwarded-Encrypted: i=1; AL+hErGLPTWadFRwXlSvMycpO6cal0TV5ErDXP/DiLL1pEWmtnz9keGnNxKEEagOeTQuUfFeV9CrsgZScDG8oUY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvnIOH9kThGeTrqClHM39+jFyt33r6d7DwpTdoG8u+/o8nd00O
	cuIz+DpGQH05h+X/8UKUo1tF5GOdshA4huaX1qU1Z4n92lFjEfUeaKjfb0xMvRg4z/ZcfmigQVr
	JqvISZ2REovpWO4C9Pd6fcjvl32g5K5w=
X-Gm-Gg: AZFdTZe1op7YdY5ed135tUotmUdIIaGtqKaHZknLTab8OilGyBxodop8zx2bCopPGT1
	tD2/h5QsmVDMT4JFPNaNGWMIrPNHGQagngCTzhyG9u/1jjah40CmeHEHiV8gqE58FYxXNLZdfqB
	wx/ne1xBgofkbzY1aXDyzLUqxzmQqMd2dEpRxjSvRFKNVL83HFrLC4wbS8LFPd9WftnWVfKzOsp
	wJ8nqdWTYQRkyKiLSp6F4vLEC5xCCSSbMWFS62x+NKTPgVLq0ZjalYoztlDkK/PPNupPEU7j0xF
	5kc0B8dUdTGfaMPDBQEsabPpMYJ5FSfqafxboL4y5sCvEaInjFJ+YaunW/7r6Vlme0AOK5y2bd5
	R9YJ7Q5AIrLLLkLVx+KUdCSw7gl3c8pBcql5QTdEXp4XDRoL04tp5AFpCPA==
X-Received: by 2002:a05:6512:2241:b0:5c1:57dd:513e with SMTP id
 2adb3069b0e04-5c3861b513emr3478719e87.42.1796709754637; Mon, 07 Dec 2026
 22:02:34 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-10-kanchanapsridhar2026@gmail.com> <sashiko-outbox-244917@kernel.org>
In-Reply-To: <sashiko-outbox-244917@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:02:22 -0800
X-Gm-Features: Aa3M54o92ao5N-_bgYZCcd6ZDZytCI0Ya75S8Q-mzhamiBeLNcDAyZX-0OVocxA
Message-ID: <CACpmpoeaVadKG4KvoUHdjGp8PpkFmhZDSwm_inGgXRuAORyrAA@mail.gmail.com>
Subject: Re: [PATCH v5 9/9] mm: zswap: Batched zswap_compress() for storing
 large folios in batches.
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:38=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] mm: zswap: invalid and unreset dst scatterlist lengths in
>   zswap_compress()
> - [High] mm: zswap: unterminated dst scatterlist slice passed in
>   zswap_compress()
> - [Medium] mm: zswap: unhandled request-level error from
>   crypto_acomp_compress()
> - [Medium] mm: zswap: signed int dlen promoted to unsigned long in
>   zswap_compress()
> --
>
> commit a77c5e5885be01b07e755de49f91856a93af9170
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> mm: zswap: Batched zswap_compress() for storing large folios in batches.
>
> This commit replaces single-page compression in zswap_store_pages() with =
a
> batched zswap_compress() using per-CPU destination scatterlists and adds
> zswap_update_entries() to store the compressed batch in zsmalloc.
>
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index 8a80b6e8e2359..f391edb380160 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
> [ ... ]
> > @@ -947,6 +969,26 @@ static int zswap_cpu_comp_prepare(unsigned int cpu=
, struct hlist_node *node)
> >               }
> >       }
> >
> > +     acomp_ctx->comp.sg_table =3D kmalloc(sizeof(*acomp_ctx->comp.sg_t=
able),
> > +                                        GFP_KERNEL);
> > +     if (!acomp_ctx->comp.sg_table) {
> > +             ret =3D -ENOMEM;
> > +             goto req_fail;
> > +     }
> > +
> > +     if (sg_alloc_table(acomp_ctx->comp.sg_table, ZSWAP_MAX_BATCH_SIZE=
,
> > +                        GFP_KERNEL)) {
> > +             ret =3D -ENOMEM;
> > +             goto req_fail;
> > +     }
> > +
> > +     /*
> > +      * Statically map the per-CPU destination buffers to the per-CPU
> > +      * SG lists; crucial for performance.
> > +      */
> > +     for_each_sg(acomp_ctx->comp.sg_table->sgl, sg, ZSWAP_MAX_BATCH_SI=
ZE, i)
> > +             sg_set_buf(sg, acomp_ctx->comp.buffers[i], PAGE_SIZE);
> [ ... ]
> > +static bool zswap_compress(struct zswap_store_context *zc)
> > +{
> > +     u8 nr_batch_pages, batch_start, comp_batch_iter;
> > +     struct scatterlist *sg, *dst_sg;
> > +     unsigned int slen;
> > +     int err;
> >
> >       /*
> > -      * it maybe looks a little bit silly that we send an asynchronous=
 request,
> > -      * then wait for its completion synchronously. This makes the pro=
cess look
> > -      * synchronous in fact.
> > -      * Theoretically, acomp supports users send multiple acomp reques=
ts in one
> > -      * acomp instance, then get those requests done simultaneously. b=
ut in this
> > -      * case, zswap actually does store and load page by page, there i=
s no
> > -      * existing method to send the second page before the first page =
is done
> > -      * in one thread doing zswap.
> > -      * but in different threads running on different cpu, we have dif=
ferent
> > -      * acomp instance, and compression and decompression use separate
> > -      * requests, so multiple threads can do (de)compression in parall=
el.
> > +      * @nr_batch_pages is constrained by the per-CPU comp_ctx's compr=
essor
> > +      * batch size and the @zc->nr_pages in this store batch. @slen in=
dicates
> > +      * the total source length bytes for @nr_batch_pages.
> >        */
> > -     comp_ret =3D crypto_wait_req(crypto_acomp_compress(comp_ctx->areq=
.req),
> > -                                &comp_ctx->areq.wait);
> > -     dlen =3D comp_ctx->areq.req->dlen;
> > -     if (!comp_ret) {
> > -             if (dlen =3D=3D PAGE_SIZE)
> > -                     comp_ret =3D -ENOSPC;
> > -             else if (WARN_ON_ONCE(!dlen || dlen > PAGE_SIZE))
> > -                     comp_ret =3D -EINVAL;
> > -     }
> > +     nr_batch_pages =3D min(zc->comp_ctx->compr_batch_size, zc->nr_pag=
es);
> >
> >       /*
> > -      * If a page cannot be compressed into a size smaller than PAGE_S=
IZE,
> > -      * save the content as is without a compression, to keep the LRU =
order
> > -      * of writebacks.  If writeback is disabled, reject the page sinc=
e it
> > -      * only adds metadata overhead.  swap_writeout() will put the pag=
e back
> > -      * to the active LRU list in the case.
> > +      * Compress the @nr_pages in @folio starting at index @folio_star=
t
> > +      * in batches of @nr_batch_pages.
> >        */
> > -     if (comp_ret) {
> > -             if (!wb_enabled)
> > -                     goto unlock;
> > -             comp_ret =3D 0;
> > -             dlen =3D PAGE_SIZE;
> > -             dst =3D kmap_local_folio(folio, index * PAGE_SIZE);
> > -             mapped =3D true;
> > +     for (batch_start =3D 0; batch_start < zc->nr_pages;
> > +          batch_start +=3D nr_batch_pages) {
> > +             /*
> > +              * Clamp the last iteration's batch size if the compresso=
r's
> > +              * batch_size does not evenly divide @zc->nr_pages.
> > +              */
> > +             nr_batch_pages =3D min(nr_batch_pages, zc->nr_pages - bat=
ch_start);
> > +             slen =3D nr_batch_pages * PAGE_SIZE;
> > +
> > +             /*
> > +              * Send @nr_batch_pages to crypto_acomp for compression:
> > +              *
> > +              * These pages are in @zc->folio's range of indices in th=
e
> > +              * interval:
> > +              *     [@zc->folio_start + @batch_start,
> > +              *      @zc->folio_start + @batch_start + @nr_batch_pages=
).
> > +              *
> > +              * The source folio pages in the batch are directly submi=
tted to
> > +              * crypto_acomp via acomp_request_set_src_folio().
> > +              */
> > +             acomp_request_set_src_folio(zc->comp_ctx->areq.req, zc->f=
olio,
> > +                             (zc->folio_start + batch_start) * PAGE_SI=
ZE,
> > +                             slen);
> > +
> > +             dst_sg =3D zc->comp_ctx->sg_table->sgl + batch_start;
> > +             dst_sg->length =3D slen;
>
> [Severity: High]
> When nr_batch_pages > 1, doesn't setting dst_sg->length =3D slen assign
> nr_batch_pages * PAGE_SIZE to dst_sg[0].length while leaving
> dst_sg[1 .. nr_batch_pages - 1].length unreset?
>
> Each entry in acomp_ctx->comp.sg_table->sgl is backed by a single
> PAGE_SIZE slab buffer in acomp_ctx->comp.buffers[i], and its sg->length
> is overwritten in place by each compression call.  On a multi-page batch,
> dst_sg[0].length advertises up to ZSWAP_MAX_BATCH_SIZE * PAGE_SIZE bytes
> for a PAGE_SIZE buffer, while dst_sg[1 .. nr_batch_pages - 1].length
> retain stale compressed lengths or negative error codes from previous
> calls on that CPU.  In addition, if compression fails while
> zc->wb_enabled is true without updating every dst_sg[i].length, any entry
> holding a stale positive length (< PAGE_SIZE) bypasses the PAGE_SIZE
> fallback and causes zswap_update_entries() to store stale compressed data
> from an earlier folio.
>
> Should each entry in dst_sg[0 .. nr_batch_pages - 1] have its sg->length
> reset to PAGE_SIZE before calling acomp_request_set_dst_sg()?

Addressed this in v6.

>
> > +
> > +             /*
> > +              * The per-CPU @zc->comp_ctx->sg_table scatterlists are s=
tatically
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
> Does passing dst_sg from the 4-entry sg_table without terminating
> dst_sg[nr_batch_pages - 1] with SG_END break hardware acomp drivers when
> batch_start + nr_batch_pages < ZSWAP_MAX_BATCH_SIZE?
>
> Because sg_alloc_table() only sets SG_END on sgl[ZSWAP_MAX_BATCH_SIZE - 1=
],
> sg_nents(req->dst) is ZSWAP_MAX_BATCH_SIZE - batch_start (4, 3, or 2)
> instead of nr_batch_pages whenever the batch does not reach the end of
> sgl.  In iaa_comp_acompress(), sg_nents(req->dst) > 1 forces a fallback t=
o
> software deflate_generic_compress() for all order-0 folios and the first
> three pages of every 4-page batch:
>
> drivers/crypto/intel/iaa/iaa_crypto_main.c:iaa_comp_acompress() {
>         /* Fall back to software if src or dst has multiple sg entries */
>         if (sg_nents(req->src) > 1 || sg_nents(req->dst) > 1)
>                 return deflate_generic_compress(req);
> }
>
> In QAT (__qat_bl_sgl_to_bufl()) and HiSilicon ZIP
> (hisi_acc_sg_buf_map_to_hw_sgl()), the driver walks and DMA-maps all
> sg_nents(req->dst) entries up to SG_END using each entry's sg->length.
> If an earlier call failed at batch_start >=3D 1 and left sgl[batch_start]=
.length
> set to a negative error code such as (unsigned int)-ENOSPC (~4 GiB), the
> next call starting at batch_start =3D=3D 0 only resets sgl[0].length and
> leaves the trailing entries chained to req->dst, causing those drivers to
> attempt a ~4 GiB DMA mapping on a PAGE_SIZE buffer.

Addressed this in v6.

>
> > +
> > +             err =3D crypto_wait_req(crypto_acomp_compress(zc->comp_ct=
x->areq.req),
> > +                                   &zc->comp_ctx->areq.wait);
> > +
> > +             /*
> > +              * If a page cannot be compressed into a size smaller tha=
n
> > +              * PAGE_SIZE, save the content as is without a compressio=
n, to
> > +              * keep the LRU order of writebacks.  If writeback is dis=
abled,
> > +              * reject the page since it only adds metadata overhead.
> > +              * swap_writeout() will put the page back to the active L=
RU list
> > +              * in the case.
> > +              */
> > +             if (err && !zc->wb_enabled)
> > +                     goto compress_error;
> > +
> > +             /*
> > +              * For each output SG list in @acomp_ctx->req->sg_table->=
sgl,
> > +              * the @sg->length should be set to either the page's com=
pressed
> > +              * length (success), or it's negative value compression e=
rror.
> > +              */
> > +             for_each_sg(dst_sg, sg, nr_batch_pages, comp_batch_iter) =
{
> > +                     int dlen =3D (int)sg->length;
> > +
> > +                     if ((dlen <=3D 0) || (dlen >=3D PAGE_SIZE)) {
> > +                             if (!zc->wb_enabled) {
> > +                                     if (dlen =3D=3D PAGE_SIZE)
> > +                                             sg->length =3D -ENOSPC;
> > +                                     else if (WARN_ON_ONCE(!dlen || dl=
en > PAGE_SIZE))
> > +                                             sg->length =3D -EINVAL;
> > +                                     goto compress_error;
> > +                             }
> > +
> > +                             sg->length =3D PAGE_SIZE;
> > +                     }
> > +             }
>
> [Severity: Medium]
> In WARN_ON_ONCE(!dlen || dlen > PAGE_SIZE), doesn't comparing signed int
> dlen against unsigned long PAGE_SIZE promote negative error values to
> unsigned long?
>
> When dlen < 0 (such as -ENOSPC from a failed page in the batch) and
> !zc->wb_enabled, dlen > PAGE_SIZE evaluates to true after integer
> promotion, firing a spurious WARN_ON_ONCE() and overwriting sg->length
> with -EINVAL so that compress_error counts the failure as
> zswap_reject_compress_fail instead of zswap_reject_compress_poor.  Placin=
g
> the WARN_ON_ONCE() inside if (!zc->wb_enabled) also skips the warning
> when zc->wb_enabled is true and a compressor returns dlen =3D=3D 0 or
> dlen > PAGE_SIZE.

Both issues have been resolved in v6.

>
> > +     }
> >
> > -     gfp =3D GFP_NOWAIT | __GFP_NORETRY | __GFP_HIGHMEM | __GFP_MOVABL=
E;
> > -     alloc_ret =3D zs_store(pool->zs_pool, &entry->handle, dst, dlen, =
gfp,
> > -                          folio_nid(folio));
> > -     if (alloc_ret)
> > -             goto unlock;
> > +     return zswap_update_entries(zc);
> >
> > -     entry->length =3D dlen;
> > +compress_error:
> > +     for_each_sg(dst_sg, sg, nr_batch_pages, comp_batch_iter) {
> > +             if ((int)sg->length < 0) {
> > +                     if ((int)sg->length =3D=3D -ENOSPC)
> > +                             zswap_reject_compress_poor++;
> > +                     else
> > +                             zswap_reject_compress_fail++;
> > +             }
> > +     }
> >
> > -unlock:
> > -     if (mapped)
> > -             kunmap_local(dst);
> > -     if (comp_ret =3D=3D -ENOSPC || alloc_ret =3D=3D -ENOSPC)
> > -             zswap_reject_compress_poor++;
> > -     else if (comp_ret)
> > -             zswap_reject_compress_fail++;
> > -     else if (alloc_ret)
> > -             zswap_reject_alloc_fail++;
> > -
> > -     mutex_unlock(&comp_ctx->areq.mutex);
> > -     return comp_ret =3D=3D 0 && alloc_ret =3D=3D 0;
> > +     return false;
> >  }
>
> [Severity: Medium]
> What happens when crypto_acomp_compress() returns a request-level error
> without writing negative error codes into dst_sg[i].length?
>
> crypto_acomp_compress() can return early request-level errors (such as
> -EINVAL, -EAGAIN, or -ENOSYS when req->slen > req->unit_size without
> CRYPTO_ALG_REQ_SEG) or fail inside a segmented driver's tfm->compress(req=
)
> without setting negative error values in each dst_sg[i].length.  When
> !zc->wb_enabled, jumping to compress_error only checks if
> (int)sg->length < 0, so the rejection counters are not incremented if
> sg->length is still positive.  When zc->wb_enabled is true, err is ignore=
d
> and the post-compression loop inspects each sg->length, treating any entr=
y
> whose sg->length happens to be in (0, PAGE_SIZE) as a valid compressed
> page instead of falling back to uncompressed PAGE_SIZE storage for the
> failed request.

This issue has been addressed in v6. Thanks again for the helpful code
review comments!


>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201053711.80=
90-1-kanchanapsridhar2026@gmail.com?part=3D9
