Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797835268;
	b=SP36O0/dAsMJjsHPZDKSOKpHMKz6N1z/y/idC8Zb9n92dDhEr9mcr7jXQ4VseDKzwG3R
	 c15M0sryhNCu5QYA2eIK0YQ4ROckqAdiD1yjAAwJzYN2dwmmtP6nxkzGzKVfIRayc7glZ
	 wY2IlDc7lKgD2DgSJvYk8GF+x86X4gitU90FdXg+EuhtQEoToRNGXKhPW/MS0ISF2hpxF
	 asXcEbbMJ8M5ZgEhRyQwSGep14ORR4A+MKDorp+v160/R94sQ83sxjDUnTQHPRENVx8+e
	 kjMK+geZom0Matqk5WHtFYiU2T0kt3uiox2xLzwUHr4ZKJeM8ZFNwU4jt5USePkQy+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Imll3eFhmzCXD76l8f+bn6/v1630phuhy+sCipv6KcM=;
	b=M9t3q+Nzjjy1KmwcFqKlSt/eus+5yzY9X7uEWKSfvcXIPjxXRBMmfUWuuvO8UeT8qfvP
	 oWXbtYFCyGS0pNSMF3I3t2Ys8DDt9ecMmjc4po/ltYZ8lRW/6Ym8ekDPe36NZwbjtUrvV
	 jhMZiyGVwArwq71aqUY8bDcWR9G+mjeGJ7YPSfZk62E9m7c1UJtnmAnYxwp3oyLkM8jBC
	 I5yMoLBcWB9ZJXvO+kPYi7E+V5hixcYHZDFluyz6ADKmGDrZBFK4S4FB/PE7lmh5W+TvR
	 2+/I0tijq4MoufKYc17NSdGjil+mLpCbRRNAq7MRLvp42HroJNeULSTENiUY4BLxDEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cPLdVazD;
	arc=fail smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE64A606A31A
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 06:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE64A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cPLdVazD
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3afe9073bc3so31524551fa.0
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 22:41:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797835266; cv=none;
        d=google.com; s=arc-20260327;
        b=SEfhLscT3RGKuNckFbsHqZgMIYSGx8+u14ClBJV2nTpoiKLZw7yCxgEBvn0DVXbRAc
         tl16tM/KOLttINbjlithix6518qf7WiO9veFexKnQEdOa3wdN3XrGCth3LRMcZarv20U
         TKnysx4hW7dt6kZQDkTRhy8qbVZ/rkfjuZgGSNo46ZPS47WQFwAH9dFEHegMurRJJpL7
         uujqxAwvjk00VD1v5qOCyjkQgUNH8+iz86etGMsImh56tm7SyaonPYxQO7iHWL9aieMw
         rIMI48r1rR0zfp3wv2Q3LCKs3zSpn2j8YhBJc36Juful4FTYHLMIZkv6AoQHzVlN8IGJ
         orwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Imll3eFhmzCXD76l8f+bn6/v1630phuhy+sCipv6KcM=;
        fh=hRXQIsGxwszEto/8Y0B3O/ZYPZFwmgG0lyLJOV1EKPQ=;
        b=EuQxVDeY4q2Nt7jirES3XaHqxjCnxwK9ZEqbE9Q1e5Owv0KLmSKY284AR5yMu7Ydeb
         v+4Pt3cpi8duh010j++bavbMkyy+jUlNYVDjEgh01tZ2YiuSKAjk0OTaDHCkV5hqkG7r
         8Kw+Xb4mUw/SYPpvHiZsfm9MDK3j1oGDwR0FpaqVmAZoSSIqZJgGYvvxh6tBSGk7TVXw
         ndsPdgZcccnA8aQnscE9jX1s9L2pUyTy5KLOxsNkPIdlq44HcGgdeu8ABfK6OZvKI/ip
         xs81e/hcdGN0WqMJH9oyxcSqHBvdMODP4RXFZIIbdTr437dKJ4nqraDWGCkYTK4RgStm
         +bjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835266; x=1798440066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Imll3eFhmzCXD76l8f+bn6/v1630phuhy+sCipv6KcM=;
        b=cPLdVazDjRWMIk9wZ4qA3zLXhYknM4SP+fWNmLZIzGTBq5EjHaABtXf5+teKJ7qkQt
         qRvetjU0nHbIBLXCweI5M+1IgirvKZFoS+dVvRPoatiVYbYosGTjyG21WO0yuu4VPpM0
         mlOYJmuETaz9JZY+A5Rf5ns5aQ0Nk2fAGs7ySO9gbApsWTIvQwvuDSVayES7/u3GY9D2
         HhXNhwPEg6l7SI1yfuLGmxSfkMbOu7L22GzHAE/HO9Lmah89+W1q0ulFS48MK6WURv3f
         7VbKwK50UIJy6h3b/m4e9DJs9rFvZD7x0bOOP2uXWfy8ytb4iF4vpBgMnQsXU9XNCh+r
         vPIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835266; x=1798440066;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Imll3eFhmzCXD76l8f+bn6/v1630phuhy+sCipv6KcM=;
        b=Szjc1qBO+BktFR1VAau6GVBPiiM3ntl1Z8kJF4d/X0enixFQ9LN66XyzcXIoHEOCEs
         9QKRE16L2JApJbImNiGpkB4YysG0enTejTB2GSmK7UeMbGiTSa91bF1HQezxU6YnPta5
         vxFsWg+BUrSgfqTBujnqpgNjW50SweqwAgO8tUocOKD53mOops6qYRLP1SVGlwf7aPuK
         7OFhcmtnkISvomdEXZjmisLHMaynL+abdAaLufD+5SJL27b2SlbJuS46cMEPeWIDVIch
         1g8YHdTcGyntLervJ+LgyKXkqHoXWJZ1m+08tTBls/2iGk/QiPmFfxmfCo8m8k/y1lf1
         B/bg==
X-Forwarded-Encrypted: i=1; AL+hErG4nvkUcOW9J8+a/t08wYzXgcq38F+7F0RB10FRRgUGVi49fYNpQeKh5jfll1IOFzPLuzPMtSbFO0FcQ3M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhYOUeDoJUdgo3QsjXSDNztLzUqFb8K4UUYyEXrpKlRJ70iutO
	aDrBwRnq6MqZyy0trxB+0XaxsitA8VKIReCPV+68nTOLVWVTpuWcFxPfiUEpnjdfTzXBsjiB6JM
	kYolrq4Ase+sm6hgAu6Mkvck0MkQost8=
X-Gm-Gg: AZFdTZdA5ULZ8Y3VxkhYA/siY0OvZSzvnZhB3o/b3vMR1aO2GeXAJ684eXCFesM78X4
	XbvTiGl5Nr186E9mVdc24YELEddvxPDO3hcUdnbTb8HsxEDBOPdqagGUUTtFyZE6luRaIROCvls
	Nn5U9lsiZS9yoSwOfh466A8DAmqvjbZIj9vijy3FwYcrwr7fj0W7LnfAlD4FRhGYwF+VExGOKDq
	WXuUbwfi6mh9ecZzgdDIhC9aQfu3OtwJ8sY+BJ3PqdxQ4gVN2SCHV1vhCiMkZB07OPXWWYGSAXB
	oydS1wlTv4g9swue435xGmlnuhe48sOXKZuGwp9E29Vb7BA6ILe81JpzvA1GGE3nxmWJf9eQd8o
	AtbtGYC40FROVDIYAVVfMIgAyTrF7q7FrVydIVvqh8OcVslI9pBam8T1kxQ==
X-Received: by 2002:a05:6512:31d0:b0:5c5:1094:9149 with SMTP id
 2adb3069b0e04-5c5808bafc2mr1120864e87.9.1797835265511; Sun, 20 Dec 2026
 22:41:05 -0800 (PST)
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
 <20261215084216.426-5-kanchanapsridhar2026@gmail.com> <sashiko-outbox-272549@kernel.org>
In-Reply-To: <sashiko-outbox-272549@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 20 Dec 2026 22:40:51 -0800
X-Gm-Features: Aa3M54pVyEtJkImVa2yk7QnRnS-YGTvPdIo0IPRpnEarcziuLR_tO8rM11JiJ0o
Message-ID: <CACpmpodEwcUKcnHTxhgCd1KTec9MY1-GisuogQUGNtPKL3Q__A@mail.gmail.com>
Subject: Re: [PATCH v7 04/10] mm: zswap: Batched objcg charging/referencing
 and pool referencing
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
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] mm: zswap: partial-batch xa_store() failure skips refcounting
>   and accounting
> - [Medium] mm: zswap: batched obj_cgroup_charge() defeats obj_stock on
>   64KiB pages
> - [Low] mm: zswap: split objcg and pool ref batching into separate
>   patches
> --
>
> commit 98d5a2edab47c9a9c3aa9b95f5814a7284a24132
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> mm: zswap: Batched objcg charging/referencing and pool referencing
>
> This commit adds obj_cgroup_charge_zswap_many() and moves zswap pool
> referencing, objcg referencing/charging, and zswap page counter updates
> in zswap_store_pages() out of the per-page loop to run once per batch.
>
> > diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> > index f077e59a339fb..cfc888ba912fb 100644
> > --- a/mm/memcontrol.c
> > +++ b/mm/memcontrol.c
> > @@ -6348,14 +6348,18 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *ob=
jcg)
> >  }
> >
> >  /**
> > - * obj_cgroup_charge_zswap - charge compression backend memory
> > + * obj_cgroup_charge_zswap_many - bulk charge compression backend memo=
ry
> > + *                                from compressing a batch of pages.
> >   * @objcg: the object cgroup
> > - * @size: size of compressed object
> > + * @size: total compressed length of a batch of compressed objects
> > + * @nr_pages: # of pages that were compressed to store in zswap
> > + * @nr_incomp_pages: # of incompressible pages to store in zswap
> >   *
> >   * This forces the charge after obj_cgroup_may_zswap() allowed
> >   * compression and storage in zswap for this cgroup to go ahead.
> >   */
> > -void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
> > +void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t siz=
e,
> > +                               u8 nr_pages, u8 nr_incomp_pages)
> >  {
> >       struct mem_cgroup *memcg;
>
> [Severity: Medium]
> Does passing the full batched byte size to obj_cgroup_charge() defeat the
> per-CPU obj_stock fast path on 64KiB base-page kernels?
>
> When PAGE_SHIFT =3D=3D 16, struct obj_stock_pcp's nr_bytes[] is uint16_t =
(max
> 65535), so any 4-page batch averaging at least 16KiB per compressed page
> has size >=3D 65536 and always misses in __consume_obj_stock().
>
> Each miss then calls obj_cgroup_charge_pages() followed by
> refill_obj_stock(), where stock_nr_bytes > U16_MAX overrides
> allow_uncharge =3D=3D false and immediately triggers
> obj_cgroup_uncharge_pages(objcg, 1), causing charge/uncharge thrashing on
> consecutive batches.
>
> Charging whole pages via obj_cgroup_charge_pages() and passing only
> size & (PAGE_SIZE - 1) to obj_cgroup_charge() would preserve the obj_stoc=
k
> fast path across all page sizes.

Thanks Sashiko, for the suggestion, which I have incorporated in v8.

>
> [ ... ]
>
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index 8343d0505b47c..66c6a1ae42bda 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
>
> [ ... ]
>
> > @@ -1668,6 +1657,25 @@ static bool zswap_store_pages(struct zswap_store=
_context *zc,
> >               zswap_lru_add(entry);
> >       }
> >
> > +     /*
> > +      * Each batch entry is successfully compressed and stored in the =
tree,
> > +      * and further failures will be cleaned up in zswap_store().
> > +      * Next, we do bulk accounting for the batch: grab refs to the po=
ol and
> > +      * objcg, charge zswap memory, increment zswap_stored_pages and
> > +      * zswap_stored_incompressible_pages. The opposite actions will b=
e
> > +      * performed by zswap_entry_free() when the entry is removed from=
 the
> > +      * tree.
> > +      */
> > +     zswap_pool_get_many(pool, zc->nr_pages);
> > +     if (objcg) {
> > +             obj_cgroup_get_many(objcg, zc->nr_pages);
> > +             obj_cgroup_charge_zswap_many(objcg, total_batch_comp_leng=
th,
> > +                                          zc->nr_pages, nr_incomp);
> > +     }
> > +     atomic_long_add(zc->nr_pages, &zswap_stored_pages);
> > +     if (unlikely(nr_incomp))
> > +             atomic_long_add(nr_incomp, &zswap_stored_incompressible_p=
ages);
> > +
> >       return true;
> >
> >  store_pages_failed:
>
> [Severity: High]
> Can a mid-batch xa_store() failure underflow pool and objcg refcounts and
> zswap accounting?
>
> When xa_store() returns -ENOMEM at batch index i > 0, zswap_store_pages()
> sets store_fail_idx =3D i and jumps to store_pages_failed, skipping this
> post-loop block while leaving entries [0, i) published in the xarray and
> LRU without pool refs, objcg refs, memcg charges, or counter increments.
>
> zswap_store() then drops its own pool and objcg references and calls
> zswap_invalidate() -> zswap_entry_free() on those i entries.  That can
> drop pool->ref or objcg->refcnt to zero early (leading to premature
> teardown and use-after-free) and permanently underflows the refcounts,
> memcg zswap stats, and zswap_stored_pages counters.
>
> Later commit "mm: zswap: Batched entry initialization and xarray stores" =
in
> this series unwinds those entries locally, but this commit breaks
> bisectability on its own.  Unwinding entries [0, store_fail_idx) in
> store_pages_failed or accounting for them before returning false would ke=
ep
> this patch self-contained.

Good catch. Resolved.

>
> [Severity: Low]
> As reported by Yosry Ahmed on v5 [1], should objcg charging/referencing
> (obj_cgroup_get_many() and obj_cgroup_charge_zswap_many()) and pool
> reference batching (zswap_pool_get_many()) be split into separate patches
> with separate incremental benchmark numbers?  Bundling them together with
> the atomic counter batching prevents independent review and separate
> performance attribution for each change.

My understanding is that all of these were to be in a single patch:
batching objcg
charging/referencing, and pool references.

>
> [1] https://lore.kernel.org/r/axcHGVsHU-iawF6f@google.com
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084216.42=
6-1-kanchanapsridhar2026@gmail.com?part=3D4
