Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796710393;
	b=5VDFaxBv3rgcHj273hVMS4Hqjc8FLkDR+BiN/x8LOf0Tu1R+OT46IotJwtKgxLUhBkOK
	 5nukHe76akzTY60CQi6WrhELGSAeEQWBpFx5watiFBi4rpZFOWFiwqQZt5AZ0XJ31qolW
	 dy61TQP8TpDFRU2YdjcMBSuRDQ/qbkpifFazbibFkj/TyxwoMKJZgX/V0sTtr3zJ0i3oW
	 xUR/7pd7dMT2xR8IPqyROejsCmGVudfNWux4jbP8wwUWPm5klAhM40uBZHyVM+xoEJFeP
	 Cw9QOQN9OC+050UUg9nsvInC68RSgMJNnR/kQ9ci2wkQf5mzwaavGpTvWUPf59QpavQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1xhzWh3GLW30CxvQlbmQNgiKt1Genub1knuyjDzfSHU=;
	b=P36yRQI/MCHGmvA9skbwNDUewb6t2qj6EHW4gB8EbLKDslPww2sjzoya6EadrQS2pb0w
	 yyhiNj8BdFZ9zmErqqALwauGg79fRv9aYQBWsq2fXq9Yr7MgiJlhO8WUI/3IV2JGCPCOz
	 J733M1hBhJXKRjeyKCO36ZIW8XNN8BPhOay/tfz6c320uhqfI3yqa7MactBBhbgrQ18Mt
	 42ROJ/GppWLXo5TdEXA8tXNcBGn3hzFWyqBqdtePiItTjKCaeJumO+WAsy6WzbH9ZGHd8
	 JYUQQ6+/ryqbdkP0DN8E7tAFZO1NwH4N1x/3YwTRLj9CwrxzJHEakNvytRVLA7Xvc7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="I/fxROzb";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C938B606A32D
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 06:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C938B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I/fxROzb
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so30418931fa.0
        for <linux-crypto@vger.kernel.org>; Mon, 07 Dec 2026 22:13:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796710391; cv=none;
        d=google.com; s=arc-20260327;
        b=PhBjzaGPCzBONM2CcWPBSQN2H6bzIsQ0zz9FKK5CD4n1UVg1JXZdLD6qU9VN26mK2l
         yf91TetVssakWMyIDx8c2f+FIDgtgqTZSnkKsGdU3Ff98nF4jnQhGPQHsPuCrGO5gCRc
         uodnwMDhvZeO/AW4i0hngwUzjiwd/uS3nQ9WffLaHE8rOmIpdG9ZWxqVn4V72y2wGghE
         aaQsov4KwJgjRceowvN/qV5vdHmcTY8mGh5O4iIQ/H0GIlcKxKf+iltvD0cx3nPKSJrG
         q3VBIRRA5D6uz/2+0bm0ZkxcJcoxy9KYs52TeetI0BLdZye6DhQAfc7oDzhX3Yvb5XpJ
         so7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1xhzWh3GLW30CxvQlbmQNgiKt1Genub1knuyjDzfSHU=;
        fh=RKXoK2VCNHoJUewqPTX6+geHYqMkwMYJn3yE1RjehCM=;
        b=NkG9WFRGgDdWTT7PhLqkBKZ5I7HlQXWOhhkUN456JyvGHQLDBnAPD3I7ba9WuEsEKi
         NiALoJUaSsPEfBIgbP5Yvjo3ObKtJf5T1vo0YzzUkvyzmevzwCuYQk+6FQGuytbBomYb
         PuvnFG5QfIFmYWJ5L4Df2II+sKTBZjv8sScCBfnEziL7w5h0irGSEYE43/5mgb928CCw
         iRd1SGLk28yO9LXBP+4fyWh/EhGBJ/raDaY6FNVoNyplXNx4Dol/dFovX9Kr0kSNgUIK
         gsJyI/8jwaKuRUy161cHpMdvB4wStCj49tLTpYaMv+qga6dRndDYU7sQwdRnlcpeQvC7
         +AVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796710391; x=1797315191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1xhzWh3GLW30CxvQlbmQNgiKt1Genub1knuyjDzfSHU=;
        b=I/fxROzbt6B3lwSgWHasdq2V+rOWOISW3AFUTURIGMQ3fMMhWCtqU8uaLqnhaJ3OXH
         GGX219bWhKnExB7HIOq/NiRIYuUG/3ELgaPzxnZEkUGTKw+8ZkDlHbYi9e+QlT2AvYsZ
         Pcpwp+jedvVFUsRYXprUcBH66mZ32M9Xc9r4bEG2rc/+YbI1CVK/nXAedWkghU2zJYkd
         /ZsJxYws2s9/FmNFg5jQ8WpthvhHFcy/i+y/fmBtDQBkMlWU67c+i62LanzQlOgFdMVw
         soG4lSO2vKagxhsqYS2Wte5uha0QI7DCykx5R1at92pyx9GAJvsVnDZS+D8WKySuwW+q
         I68A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710391; x=1797315191;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1xhzWh3GLW30CxvQlbmQNgiKt1Genub1knuyjDzfSHU=;
        b=Xweax3/V745/1p4cnz8Pc4Dm8JPUXlqrBSH2s6zYAnAmB5zDgoDQ1f0955vqKrk9B9
         /uI+kYFZHBAPgW1TA+vEoL2nrS5ebEnxyqVX9GNN2YiVyzSc72+/aDmxTqSOC0aclh+J
         fx7R/tJ/YizWPcljeCOYVmcG7+bea2llydGzMZNlp4AMB6gZXReaJw8gV5ym/hKonYq6
         8p169IPQ1m9688OHoFL7dVi1TT119tfvWwlr+XiywjU9hZIGJPZ/3xgkwiUWyXRdQcWd
         88WtOEmgdlNSGxVnoSSpYqvmAsE0uFMKTMjEfMUf5/BFo1lDioOa+YIpMf0wJGM2EYgJ
         vVow==
X-Forwarded-Encrypted: i=1; AL+hErFI+5mOMZlNUSir+oC1RaR86i4Ytvw3jozwrS00E4ia0btQhDpBEIzdiK/l87gmTUCjqbqaBAM/omMZG9Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXD7xzjwUsdPw00u3I+wTUSkUYsIKkQPBWiVNfqgBZVEWV0uEw
	9zuYC5euIwXnTllOQsBldm3ysHR4P1vvZaeGNG/x3hLyYrbatjVYxBWqCbLfN1ZMuM7QgzE29qy
	eJqeV7IOTPIDq2YI2sNTLl29KjHayX/4=
X-Gm-Gg: AZFdTZddme5LFTFYgCcdDj8s5p3uEw/WwvjB4nGHaTjin7PPeP5IFSNk0TtD58BFm33
	gf0HdwiU3wZ4wcImJQqJkVL9YFHSWghH2nDk8ron2aKgvS46jxYtRg54XLhBb7Ti5Nvn7a0sXHV
	zJzzWzil2n1ZK3ekjXoVw6dPlOBwpc+QUrlkHaqM8QxzQfD0FYSosYBPOM3fHXGZvTnQ0C/1KPk
	MnM8Wf6MVROjavuE/Jk/5//1IGqIyh6YTGDN8LqgDebLE7kEIo90sUnSqMkStUDQFCUb55S0y03
	gRbTYrV+btI+Lo8zMnDM54Poup1AAmxMNutQlUxKYJlOzzCqDvgYhuC5/aGpLYBWjotApamIcjj
	zD//7hmuMnj+0LgL3SN3UjKNntRFmiwsZ/NpQ7Q==
X-Received: by 2002:a05:6512:648e:b0:5c3:99f8:fb6d with SMTP id
 2adb3069b0e04-5c399f9d6ccmr1324299e87.22.1796710390815; Mon, 07 Dec 2026
 22:13:10 -0800 (PST)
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
 <20261201053711.8090-7-kanchanapsridhar2026@gmail.com> <axb9yK62wSqItol1@google.com>
In-Reply-To: <axb9yK62wSqItol1@google.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:12:58 -0800
X-Gm-Features: Aa3M54pYD7FbTeb3Tqkt0bIosTVYTACjrmZLHtAe4rRs4H3fq_JN3fUVUWIJVf4
Message-ID: <CACpmpoeRAP33NvpDLRpRhrd50LdmS92rNi9gLo=LxOLR833VCg@mail.gmail.com>
Subject: Re: [PATCH v5 6/9] mm: zswap: Obtain folio's wb_enabled status once
 in zswap_store().
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:42=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Mon, Nov 30, 2026 at 09:37:08PM -0800, Kanchana P. Sridhar wrote:
> > Instead of querying mem_cgroup_zswap_writeback_enabled() in each call t=
o
> > zswap_compress() for large folios, obtain the folio memcg's writeback
> > enabled status once in zswap_store(), and pass it to zswap_store_page()=
,
> > which passes it to zswap_compress(), thus eliminating redundant
> > computes.
> >
> > Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
> > ---
> >  mm/zswap.c | 21 ++++++++++++---------
> >  1 file changed, 12 insertions(+), 9 deletions(-)
> >
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index cdca497ef8db..c0c00696599b 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
> > @@ -890,7 +890,8 @@ static int zswap_cpu_comp_prepare(unsigned int cpu,=
 struct hlist_node *node)
> >  }
> >
> >  static bool zswap_compress(struct folio *folio, long index,
> > -                        struct zswap_entry *entry, struct zswap_pool *=
pool)
> > +                        struct zswap_entry *entry, struct zswap_pool *=
pool,
> > +                        bool wb_enabled)
> >  {
> >       struct zswap_comp_ctx *comp_ctx;
> >       struct scatterlist input, output;
> > @@ -942,12 +943,8 @@ static bool zswap_compress(struct folio *folio, lo=
ng index,
> >        * to the active LRU list in the case.
> >        */
> >       if (comp_ret) {
> > -             rcu_read_lock();
> > -             if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio=
))) {
> > -                     rcu_read_unlock();
> > +             if (!wb_enabled)
> >                       goto unlock;
> > -             }
> > -             rcu_read_unlock();
> >               comp_ret =3D 0;
> >               dlen =3D PAGE_SIZE;
> >               dst =3D kmap_local_folio(folio, index * PAGE_SIZE);
> > @@ -1532,7 +1529,8 @@ static void shrink_worker(struct work_struct *w)
> >
> >  static bool zswap_store_page(struct folio *folio, long index,
> >                            struct obj_cgroup *objcg,
> > -                          struct zswap_pool *pool)
> > +                          struct zswap_pool *pool,
> > +                          bool wb_enabled)
> >  {
> >       swp_entry_t page_swpentry =3D folio_swap_entry(folio, index);
> >       struct zswap_entry *entry, *old;
> > @@ -1545,7 +1543,7 @@ static bool zswap_store_page(struct folio *folio,=
 long index,
> >               return false;
> >       }
> >
> > -     if (!zswap_compress(folio, index, entry, pool))
> > +     if (!zswap_compress(folio, index, entry, pool, wb_enabled))
> >               goto compress_failed;
> >
> >       /*
> > @@ -1624,6 +1622,7 @@ bool zswap_store(struct folio *folio)
> >       struct mem_cgroup *memcg =3D NULL;
> >       struct zswap_pool *pool;
> >       bool ret =3D false;
> > +     bool wb_enabled;
> >       long index;
> >
> >       VM_WARN_ON_ONCE(!folio_test_locked(folio));
> > @@ -1658,8 +1657,12 @@ bool zswap_store(struct folio *folio)
> >               mem_cgroup_put(memcg);
> >       }
> >
> > +     rcu_read_lock();
> > +     wb_enabled =3D mem_cgroup_zswap_writeback_enabled(folio_memcg(fol=
io));
> > +     rcu_read_unlock();
>
> All these RCU lock-unlocks are annoying. We should add a helper that
> takes in a folio. Can you slot this before this patch (untested):
>
> (Separate note, I don't like mem_cgroup_zswap_writeback_enabled() or
> folio_mem_cgroup_zswap_writeback_enabled(), these names are too long,
> but that's a fight for another day)
>
> diff --git a/mm/page_io.c b/mm/page_io.c
> index c6824fcd483e0..d3bb5489da627 100644
> --- a/mm/page_io.c
> +++ b/mm/page_io.c
> @@ -240,13 +240,10 @@ int swap_writeout(struct swap_io_ctx *ctx, struct f=
olio *folio)
>                 goto out_unlock;
>         }
>
>
> -       rcu_read_lock();
> -       if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio))) {
> -               rcu_read_unlock();
> +       if (!folio_mem_cgroup_zswap_writeback_enabled(folio)) {
>                 folio_mark_dirty(folio);
>                 return AOP_WRITEPAGE_ACTIVATE;
>         }
> -       rcu_read_unlock();
>
>         __swap_writeout(ctx, folio);
>         return 0;
> diff --git a/mm/zswap.c b/mm/zswap.c
> index ae19e301fced7..3c3fbb533fa30 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -898,13 +898,10 @@ static bool zswap_compress(struct folio *folio, lon=
g index,
>          * to the active LRU list in the case.
>          */
>         if (comp_ret || !dlen || dlen >=3D PAGE_SIZE) {
> -               rcu_read_lock();
> -               if (!mem_cgroup_zswap_writeback_enabled(folio_memcg(folio=
))) {
> -                       rcu_read_unlock();
> +               if (!folio_mem_cgroup_zswap_writeback_enabled(folio)) {
>                         comp_ret =3D comp_ret ? comp_ret : -EINVAL;
>                         goto unlock;
>                 }
> -               rcu_read_unlock();
>                 comp_ret =3D 0;
>                 dlen =3D PAGE_SIZE;
>                 dst =3D kmap_local_folio(folio, index * PAGE_SIZE);
> @@ -1207,7 +1204,7 @@ static unsigned long zswap_shrinker_scan(struct shr=
inker *shrinker,
>         bool encountered_page_in_swapcache =3D false;
>
>         if (!zswap_shrinker_enabled ||
> -                       !mem_cgroup_zswap_writeback_enabled(sc->memcg)) {
> +           !mem_cgroup_zswap_writeback_enabled(sc->memcg)) {
>                 sc->nr_scanned =3D 0;
>                 return SHRINK_STOP;
>         }

Please take a look at the v6 optimization I will post shortly,
pertaining to wb_enabled.
Adding a helper is a good idea, I am not sure if it should gate the
batching patch-series, since it is sort of unrelated.
