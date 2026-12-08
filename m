Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796710018;
	b=NN2HO58rsanrogKuuryueildxbm++N3jmy/1leBHUEucoGnX5yLDekckMJGU3zppcauJ
	 OnPmusUfzb4giBEYAHUZBdyd0R3XmLJqrD46cNJcoAcH0fXMWv8FdwUrjB7JOMyofxLqz
	 dor+Of/Snzr5sFFhqW3wji3VY8TuiIbnQ65BUltL05wXuTNqhHUI/i/8/TLra/Evehj9U
	 YwPrDZBrAzpG2/5X5ochNwVsStnvQTNOfIgR5ZEwXhM1WfiKX4YMOBzQT4O8yFY8KtDmf
	 31XY+xBvRZrwITfErKBYF7q5LmMQFPvF3UwY7LiXn3br5Eqgd9/gnb7CwPHrl81eAxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hlrQJOZgrNuqmqJyY+lynq44jCFKBb7TqcjPendq4lA=;
	b=JLfEI/7Md1yh6P6ro5IqJae2Sd0rPWEo2wlK0f6gEmLJxGEGT4/SxgI3O/dCToiv71FG
	 QtwUBciY/XnFQqg34SmHmQmEjDRttTxJPToI8ReSuAiqB+zIsLLn9lD+TxwYGrTXZ3EWG
	 VS+cXqNKBk6r2lLD/3rRFs4YheEPziwOjWTPFTimNiTL8gVYgHxZ896oGYhzj7gC4aj9B
	 QFRgxm75A6ManbG7+xNnYygtH35Z3GRO0jKPPHhm0AM0cDoMm7Iz5xUMKnjsESTIkf+Ch
	 NJnQqzI/SoENIapUaV4uwuicTDLISm7dX8W78/m2OKzT9++z6PO9ezx2kyia2iU+LVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NN6nf7+C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F1E9606A31D
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 06:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F1E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NN6nf7+C
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a4128725so257821e87.3
        for <linux-crypto@vger.kernel.org>; Mon, 07 Dec 2026 22:06:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796710016; cv=none;
        d=google.com; s=arc-20260327;
        b=RrV1OmG22f2atA7/1G8LNGt1bj1J0L2sOQRIXo4JUjanY1O4Hhzut9PQfrPjigO37x
         jP36V5FOZPjkqPp38VzU+fmY43EJaBH15/Gi94bwErGo/lES70P2CBUhtaYUQDdLt9+Y
         /n19DsuXO30F7wnTgZu8fQ3xBFx1CXDpKdaRhygpemgadGUOM0wWNeGYMsi+aQTVNRgo
         5EnHeQKB1UOpr6q4xGwP57LPVUO4P4N9PG273LQ2iLLyCDu3KlAjIiZyCx72DRCPv2gX
         XMB7MmCWRkS9izB0zWkg6BrkpDCv2VP4hh9CmV+xiDzdvyhAIf32VmFpaHZhwz6cHEWD
         Yk8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hlrQJOZgrNuqmqJyY+lynq44jCFKBb7TqcjPendq4lA=;
        fh=ua4ZBBBfOTEbxLFnJJyyZ0U7IWOE/1OMsPKtDKUUcso=;
        b=PRfK57XZLQqTpmHTNnndfrArJAG7TvVEO6P0HuxIaVnvP/3jEiKGFaLZlMd2U2XG0t
         9RZsxS4z0ZmIqOrlbUUHB1iCn2xSzwTPYqSulepIukqZOoECzlzP+Kp7ewzwDvfAWL0L
         kkUHLWecKYPp3KLQ18sW4wanyHfNuQ6T1++H4owZP7lZoXruG3GJjuy2q0rsZI+Z/dqv
         kh2nRMq4FTnTdINTdQ1u/XWviXN5dzGW56TVDusy8OFj65XV4tymlvcLnopn0dBOEEna
         uTyVWWq2bh7Ohz8lta0nW3zXzZR7WAHzIc6TE401bS4O3V1P5GVtsZeIbNkgawea8/xq
         E+Uw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796710016; x=1797314816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hlrQJOZgrNuqmqJyY+lynq44jCFKBb7TqcjPendq4lA=;
        b=NN6nf7+C31LReB+WKUjXaZH62N2CrC1UOIGmpoRTtKnN5mVDn/b2c4R4UPBVJinyB2
         kwzO3tmQNMNfB9CsFBR1dnHXE4XIvWq7kU5ygI1txuNep7ylRSyygoqGA5In/vrfqg98
         iAv70UskS9pqbswTOb82ZuLjP2fjqCqwYZ5GoEizezEx+Ksz9j3Ayhpj4MffBMTPN8Ml
         HaM28BTEqnLX+qfbhFLxLtURrJILg8lNuHvzJzAxnojrWqXySYO7M7HqJ/JEuGkzu37t
         CeRe2oP8ZMuJC2H861KcPsZgXmmnL9P5fl6oTelkCK697bCVPykYKD5vYb3dMPlEmC1w
         0Riw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710016; x=1797314816;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hlrQJOZgrNuqmqJyY+lynq44jCFKBb7TqcjPendq4lA=;
        b=l5+7XHgqXQ370pxtE656oGZWzolLnZqNmJgB0FPjoaaK4KM4lFdTln8NdKX1IGPCxN
         xw4mX3rjEam0U9kORulrnHJ6KFNor6nS/ny9omMfgCL0XxPQJXAE4Y+tyEvpcxEWg/NH
         /2u6kGxenDhVRtHPiwfh2CtPHkVZ60svfkSd5ZsqWhjhBB3KDa3lm9KgJUY+y1YqDdLJ
         Diqq7lycj8nfz+AyQ1dssH1euMrY4U89rFaB29HI9HoZj4g7avTzqe7QJBjR2l5pWj/q
         vZ6AJskVF1tgYmnbqHZi+tmrH1QhBTUZ9hiVjJU7ge2Jv+GHaL82j/wL10lHbxNcgWek
         b7tg==
X-Forwarded-Encrypted: i=1; AL+hErHZ9XBMa7VrR/GIK7pjBNPRZel4expyfyT1s0p4AAAElYyJ3V7UE6byVR/eXVysGUGbs4ikqFOSUiJdvIU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH24J2sWj5gJnctQ1KYqKiuzHsrD8zYjkDkJfi6gTD8uAqdH3kE
	TjfiNLGaJCyo1hFvERwTxhanDNiNkpJhYUyRWc7vE/jFzEGn4JggMkLJ9iJurtXZMsw5dBsRyEW
	7CL9WdbNQAo4137DCAaSmHhT2YXaCYOo=
X-Gm-Gg: AZFdTZe7R1Pm+4ZqZHsQTj75ANNkGAU/MXTEE90SGSz89emyGstYDUQ/ExIxYEDYEsI
	2MiTALwPj1qVkm3UM2xd/SzJdtJQI3OlRGmT0A694ZMFc6yl4tWmh9LQeie+/C7LqYgXuaOcp9V
	kDCTvXLnyunm7aEq3fS2JkDwUrPEfF9u1qeR9Vpuy5+yQwpMGa50TC0YAR496GJQhTuxP8pJEYp
	Tv1SFnS3k56Tcjh1JLD1Y4VPpo3827RucG1EHzDWENYUJPgOgNsQBoTOjSfwZykuclPeHcbUD2k
	wZiwkAWzP2TH2vDYjx8iEPae1kvZBrgTkD5DJrPGVnRF9kKnamNpWfN6YpjinIZCRP+kp6bkVp5
	wRBQ4YpNTOrkXVyb8+Gpr3ELlUciHnazoydcU
X-Received: by 2002:a05:6512:33d6:b0:5c3:3b2f:dc6c with SMTP id
 2adb3069b0e04-5c38616c239mr3288047e87.16.1796710016394; Mon, 07 Dec 2026
 22:06:56 -0800 (PST)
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
 <20261201053711.8090-6-kanchanapsridhar2026@gmail.com> <axb6gMP7W6ZCgrXS@google.com>
In-Reply-To: <axb6gMP7W6ZCgrXS@google.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:06:43 -0800
X-Gm-Features: Aa3M54rLc4NggX74rDi7F4eRLHEOLZoNPxlLHdNWxQV_YT2mbVphxA58KEUAG3A
Message-ID: <CACpmpoeP1kHDPEr01hPBSsHXxgMeuRPcpEBV85-U4dyd9h8fVA@mail.gmail.com>
Subject: Re: [PATCH v5 5/9] mm: zswap: Store the folio's node id in the zswap_entry.
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:29=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Mon, Nov 30, 2026 at 09:37:07PM -0800, Kanchana P. Sridhar wrote:
>
> Please drop the '.' at the end of the subject.

Done.

>
> > When storing a folio in zswap, save the folio's node id in the zswap
> > entry instead of relying on the zswap_entry being allocated on the same
> > node. This enables optimizations such as batch allocation of zswap
> > entries for large folios using kmem_cache_alloc_bulk() that does not
> > support specifying a node id.
> >
> > Accordingly, replace the SLUB allocation in zswap_entry_cache_alloc() t=
o
> > be node-agnostic.
> >
> > The size of the zswap_entry remains unchanged as 'referenced' is lumped
> > in with the 'length' (as it doesn't need a full unsigned int anyway).
> > A build time assertion checks for the zswap_entry's 'length' bitfield
> > being large enough to represent PAGE_SIZE, which can be 256KB on some
> > architectures.
> >
> > Suggested-by: Nhat Pham <nphamcs@gmail.com>
> > Suggested-by: Yosry Ahmed <yosry.ahmed@linux.dev>
> > Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
> > Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
> > ---
> >  mm/zswap.c | 33 ++++++++++++++++++---------------
> >  1 file changed, 18 insertions(+), 15 deletions(-)
> >
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index 9ee20b576eff..cdca497ef8db 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
> > @@ -181,6 +181,7 @@ struct zswap_pool {
> >   */
> >  #define ZSWAP_FIRST_POOL_ID 1
> >  #define ZSWAP_MAX_POOL_ID U8_MAX
> > +#define ZSWAP_MAX_COMPR_LENGTH_SHIFT 19U
>
> Why SHIFT? I think BITS is clearer? ZSWAP_COMPRESSED_LENGTH_BITS?

Changed this in v6, as follows:

#define ZSWAP_COMPRESSED_LENGTH_BITS (PAGE_SHIFT + 1)

along with a static_assert to ensure the bitfield length effectively
does the packing.

>
> >  static DEFINE_XARRAY_FLAGS(zswap_pools, XA_FLAGS_ALLOC1 | XA_FLAGS_LOC=
K_BH);
> >  static struct zswap_pool __rcu *zswap_current_pool;
> >
> > @@ -207,15 +208,19 @@ static struct shrinker *zswap_shrinker;
> >   *              logic if referenced is unset. See comments in the shri=
nker
> >   *              section for context.
> >   * pool_idx - id of the zswap_pool that the entry's data is in.
> > + * nid - NUMA node id of the original page of this zswap entry.
> >   * handle - zsmalloc allocation handle that stores the compressed page=
 data
> >   * objcg - the obj_cgroup that the compressed memory is charged to
> >   * lru - handle to the pool's lru used to evict pages.
> >   */
> >  struct zswap_entry {
> >       swp_entry_t swpentry;
> > -     unsigned int length;
> > -     bool referenced;
> > -     u8 pool_idx;
> > +     struct {
> > +             unsigned int length:ZSWAP_MAX_COMPR_LENGTH_SHIFT;
> > +             bool referenced:1U;
> > +             u8 pool_idx;
> > +     };
>
> Why do we need an anonymous struct here?

It was as per a prior code review comment (I think). Anyway, I have deleted=
 it.

>
> > +     int nid;
> >       struct zs_handle handle;
> >       struct obj_cgroup *objcg;
> >       struct list_head lru;
> > @@ -680,14 +685,8 @@ static int zswap_enabled_param_set(const char *val=
,
> >  * lru functions
> >  **********************************/
> >
> > -static inline int entry_to_nid(struct zswap_entry *entry)
> > -{
> > -     return page_to_nid(virt_to_page(entry));
> > -}
> > -
> >  static void zswap_lru_add(struct zswap_entry *entry)
> >  {
> > -     int nid =3D entry_to_nid(entry);
> >       struct mem_cgroup *memcg;
> >
> >       /*
> > @@ -704,19 +703,18 @@ static void zswap_lru_add(struct zswap_entry *ent=
ry)
> >       rcu_read_lock();
> >       memcg =3D obj_cgroup_memcg(entry->objcg);
> >       /* will always succeed */
> > -     list_lru_add(&zswap_list_lru, &entry->lru, nid, memcg);
> > +     list_lru_add(&zswap_list_lru, &entry->lru, entry->nid, memcg);
> >       rcu_read_unlock();
> >  }
> >
> >  static void zswap_lru_del(struct zswap_entry *entry)
> >  {
> > -     int nid =3D entry_to_nid(entry);
> >       struct mem_cgroup *memcg;
> >
> >       rcu_read_lock();
> >       memcg =3D obj_cgroup_memcg(entry->objcg);
> >       /* will always succeed */
> > -     list_lru_del(&zswap_list_lru, &entry->lru, nid, memcg);
> > +     list_lru_del(&zswap_list_lru, &entry->lru, entry->nid, memcg);
> >       rcu_read_unlock();
> >  }
> >
> > @@ -764,10 +762,11 @@ void zswap_memcg_offline_cleanup(struct mem_cgrou=
p *memcg)
> >  **********************************/
> >  static struct kmem_cache *zswap_entry_cache;
> >
> > -static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp, int nid)
> > +static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp)
> >  {
> >       struct zswap_entry *entry;
> > -     entry =3D kmem_cache_alloc_node(zswap_entry_cache, gfp, nid);
> > +
> > +     entry =3D kmem_cache_alloc(zswap_entry_cache, gfp);
> >       if (!entry)
> >               return NULL;
> >       zs_handle_init(&entry->handle);
> > @@ -1537,9 +1536,10 @@ static bool zswap_store_page(struct folio *folio=
, long index,
> >  {
> >       swp_entry_t page_swpentry =3D folio_swap_entry(folio, index);
> >       struct zswap_entry *entry, *old;
> > +     int nid =3D folio_nid(folio);
> >
> >       /* allocate entry */
> > -     entry =3D zswap_entry_cache_alloc(GFP_KERNEL, folio_nid(folio));
> > +     entry =3D zswap_entry_cache_alloc(GFP_KERNEL);
> >       if (!entry) {
> >               zswap_reject_kmemcache_fail++;
> >               return false;
> > @@ -1554,6 +1554,7 @@ static bool zswap_store_page(struct folio *folio,=
 long index,
> >        * to an unrelated live pool.
> >        */
> >       entry->pool_idx =3D pool->idx;
> > +     entry->nid =3D nid;
>
> nid is only used here AFAICT, so just call folio_nid() here.

I would like to avoid calling folio_nid() for every batch, to minimize comp=
utes.

>
> >
> >       old =3D xa_store(swap_zswap_tree(page_swpentry),
> >                      swp_offset(page_swpentry),
> > @@ -1928,6 +1929,8 @@ static int zswap_setup(void)
> >       struct zswap_pool *pool;
> >       int ret;
> >
> > +     BUILD_BUG_ON(ZSWAP_MAX_COMPR_LENGTH_SHIFT <=3D PAGE_SHIFT);
>
> It's probably clearer if we put this where the entry length is assigned?
> Or use a static assert right after the zswap_entry definition?

Resolved.

>
> > +
> >       zswap_entry_cache =3D KMEM_CACHE(zswap_entry, 0);
> >       if (!zswap_entry_cache) {
> >               pr_err("entry cache creation failed\n");
> > --
> > 2.39.5
> >
