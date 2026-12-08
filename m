Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796710128;
	b=FPeJI3MAL058oNfycPa9SsyG/GLpgogwVUE5Gn7Ol0+PJF89+vqlxdwcXwpbmZhwyQr+
	 lCvp6BLjRSZnJvwfjRa8DVgEQbBbCcxTewISxl4asAcYuzTPvR2vHXg7OSt4hSBW/dXWh
	 vbOjr+QdfmEN8cdZASAeFpR4waEk1JNGLDPfM36GXeSbmXJkgca+y1bqKANs0r2z32idT
	 nWxe1/YvTDMiGI5gkTct0b3H9oFKNGAOo60tIhc+60x7H+iCPhiVhk5NVbpv6FzzJMofv
	 rNmS47VWuiFwhsIfWn9ygM0kpimCX9Y416T2hHwmF6IxVwjnBwu91m225ffhzJY/RYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3u8He6MM8reFG2z5EpgJhryHrPtHRNuF9I3rNntovqE=;
	b=Sz/yXAGrP6Unq7syFV0z5rzyZ9DtJ5jDbmk/P5oDsyqMjXC5Yfi0icFEVQMIvCL4cpyO
	 SWW31JXruH4N1Ynm0ABfvKHVGPXFRqpOS0vc/IBAkNUHBIZJ20k0VZ2Q7aMNhimcyHzrP
	 5iGIj5GWCBnZrRn693srUKF11bkeKnA3Xiy75rKBYP1N+uSvUZCv57JCXkyB10WV51wRk
	 SMw+7e33bKz+e7FTq775MFahPX1MMUzuK2Sv7NdHJNc96W+Yj+Wf5YqKj1lv80oFkZGJ8
	 4yDdn/rOvAFiiIt8ZjwLehL7zpvVjm34GkXuclgBYrFLjYPiNbJcmYB8eK+lxxhoo/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4Spd6tI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58885606A32D
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 06:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58885606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4Spd6tI
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso715851e87.1
        for <linux-crypto@vger.kernel.org>; Mon, 07 Dec 2026 22:08:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796710126; cv=none;
        d=google.com; s=arc-20260327;
        b=Uo8Rz1Zio4m7XqCExaesKQ677N7qiNyaPfJLrF1iKGv/rZ6CaliWvHpia/zIqgtGY/
         8ZRzWubuGAmqMy8EY0pTpbDukQL5moUFbI1HKgJVzL6i3FTT60LjOrN1/xGHpJ7aIUMt
         je1FHIgUC+BaglFoQgXy1aucj2nltglz7RJW6E6rpEqtx2kXGD08PrdWyY+ScSXrhqgN
         e4Z6zF2qhQ5FGleKQHzioRsdhLwTqw1YBjmgSlwfnV7VkxZMFtxOajQRl3WknWJtCt7J
         2gf6qDkYTuA70Qhreb9813kao5iMPMNmCKkkCAp6ix+tezFSevAIgD238PD3F52jAxJN
         SB7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3u8He6MM8reFG2z5EpgJhryHrPtHRNuF9I3rNntovqE=;
        fh=x2LETZPgQlqiXGRH+NeWDFgbhW+8QY+iTCJg7QcOp64=;
        b=nd7csLUQMfqGqgpAqE/A34RfsYN4GSHzuU142gtUO0jDcJhgV2sXUb5jxBgQpTBtJZ
         uun48HY4KISS6p8cWt3p4XDsDxkR0tKZP5Cm9Kyvxx0vAA8MhNDSbhhHVp1leiaX+Vde
         D3LaWLmiGN7wNx/oHOZ5u3Kylmtg+NIXQbfHZObGr5ziGWP8GD9x5GfiR4nK8m08r9G+
         2LmD/ju0GtsIW8hCpl3Aa/QmIrzk7qkItbj3/tdiHPtzOpKhFL42v3g076thUBSUxYor
         XmjscWerlxIJkXDEfKOycQImTQJIhvWG9lJTshAVkrw+zhEsOFTZ1knRNE7aEWUBwsT4
         +Vow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796710126; x=1797314926; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3u8He6MM8reFG2z5EpgJhryHrPtHRNuF9I3rNntovqE=;
        b=K4Spd6tI//eTIPEyaJKijZ+PJ9uYebLdpk3Djr6irdwX7JDDzv5uNfI6DBTbq0Z8hy
         nQgWywZ3ukCXXQnfLs0OGrIH0rXiZsdFFh+DMqc2nkcIQ6OVuvm851psvlYjiqNRcgEo
         WMMTBDVwAAfIr+XHuvv/RDprtLCONgr5ynm4SeWx+kEz4fkoR7hbs7aCwvIHaU1tIS4d
         oI0FaduSTyBWvWnSSPuNLpoYXh3GND8TkZrcOSPRoBVihNqV8ae9EI7WOJqWUNzfbodK
         nmsdyJxcDlhv/n+BupgrQIw5FQQMyl+iD52AH17iQkZVQHKrIlhlG4Lox/TDJ9UWCfKG
         dx7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710126; x=1797314926;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3u8He6MM8reFG2z5EpgJhryHrPtHRNuF9I3rNntovqE=;
        b=sD3BMgBj4ipn6qsVg0d+2OExnwxLmkzDQPl6cv++SthYGYXotVbAjhtXf9GKwvcPjq
         DFAtxBMwvyscw9Rlclc/UZMi6qrI+2RXLYBGthldDAV6OPm8PoabUznZJe9ZpH27xjpE
         SqL9rb07HArtTVqYyDTkYl9XIAQcae/biYRq9EOXDob+BVstcskIWvQFJbQWdPZw49/h
         70WhmdutrU4YmXl6dBg96RyhiYLSoaFzaeOGS+WPb2rCFTKX7HYoBl7MduPxG7+UJTSE
         4cPWP+9GI+5NomzpNZkhToVvo2BDgMYCjrxF0siFBpoRKLppYsGnOW4MvdKKazBar+as
         BZdw==
X-Forwarded-Encrypted: i=1; AL+hErG5yWJwxsGFlZEiA0gbaXBC3gfvDYZLDO9Ls7jCAgof1/xB6dQONesoNjmGqA9OjWR8tJ9i5c01s+txQsk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiYxAqCXvvKR1GmB5khkdxZ1fmK04fcnn4NPAhQR83AhJAqh2X
	HK/8OLxNTNKRPGyxcBQ8Bnn8P2RvMIoRSDOC4ooUSQjqu3c9e5+NrBX9hbSFA6TQLbUbq4pmD3c
	yDPEMYEj7fP3brF5n9RIYVjc8NoBHd+s=
X-Gm-Gg: AZFdTZe3lfRPYTFkhxY06DUXRH8obmUsIvBXg0zzuBO+CadZdvE/S+YOkCBqsagJelX
	TzdkZ8hn2e51b6PgNbdfYZZlY1LG/cX7y1aRc6CqKCFk32NRmAjw1bJH/X2lMm3w8gQwKl1ys25
	1xlrVYuoDQdhOq9LvrLmJtbTS/5t9ArMbVkpUGu/NGM08UqbBSANxCXItNFu7h2eqFJA9J0zkO/
	W9k/JsJG6Iy4LbDcw1Bm26JxGaUbL0dH59KLkX/6kybv5CshQe1pmGHElbMWQG1B4O5KYgBD58d
	zvbyEt4k1XXoCM/n5nu7ylFFhY9fCWe4wxHzpBoRqrhyoLKPuCrOtagqo1ugHu8oKQZveXInJSR
	+rF6uEzhaqMKTgAOTmdyKkf1aIgqy9nSuTscChnzqu9Jtn2NtfY6LRD9Eow==
X-Received: by 2002:a05:6512:1592:b0:5c3:ab61:26e6 with SMTP id
 2adb3069b0e04-5c3ab612837mr281839e87.7.1796710126302; Mon, 07 Dec 2026
 22:08:46 -0800 (PST)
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
 <20261201053711.8090-6-kanchanapsridhar2026@gmail.com> <sashiko-outbox-244913@kernel.org>
 <axb7o1aDp4TF2JvF@google.com>
In-Reply-To: <axb7o1aDp4TF2JvF@google.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:08:34 -0800
X-Gm-Features: Aa3M54rBH_2u0R9rtwmQomggdlI711EA1huC4GKVXSBk58jK_hFZfhaKyer_5q8
Message-ID: <CACpmpof1PBzZ61v3-seVbY2juFdVHYoyOwoXCbEarpAma91PPw@mail.gmail.com>
Subject: Re: [PATCH v5 5/9] mm: zswap: Store the folio's node id in the zswap_entry.
To: Yosry Ahmed <yosry@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, hannes@cmpxchg.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:32=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Wed, Dec 02, 2026 at 05:38:35AM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] mm: zswap: shrink_memcg() skips non-N_NORMAL_MEMORY nodes in
> >   zswap_list_lru
> > --
> >
> > commit 3dca6b735f1c7e1dee1dc2d9901ad7cbacbdefc6
> > Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
> >
> > mm: zswap: Store the folio's node id in the zswap_entry.
> >
> > This commit stores the folio's NUMA node ID in struct zswap_entry for
> > list_lru indexing and makes zswap_entry slab allocations node-agnostic.
> >
> > > diff --git a/mm/zswap.c b/mm/zswap.c
> > > index 9ee20b576eff8..cdca497ef8dbb 100644
> > > --- a/mm/zswap.c
> > > +++ b/mm/zswap.c
> > [ ... ]
> > > @@ -680,14 +685,8 @@ static int zswap_enabled_param_set(const char *v=
al,
> > >  * lru functions
> > >  **********************************/
> > >
> > > -static inline int entry_to_nid(struct zswap_entry *entry)
> > > -{
> > > -   return page_to_nid(virt_to_page(entry));
> > > -}
> > > -
> > >  static void zswap_lru_add(struct zswap_entry *entry)
> > >  {
> > > -   int nid =3D entry_to_nid(entry);
> > >     struct mem_cgroup *memcg;
> > >
> > >     /*
> > > @@ -704,19 +703,18 @@ static void zswap_lru_add(struct zswap_entry *e=
ntry)
> > >     rcu_read_lock();
> > >     memcg =3D obj_cgroup_memcg(entry->objcg);
> > >     /* will always succeed */
> > > -   list_lru_add(&zswap_list_lru, &entry->lru, nid, memcg);
> > > +   list_lru_add(&zswap_list_lru, &entry->lru, entry->nid, memcg);
> > >     rcu_read_unlock();
> > >  }
> > [ ... ]
> > > @@ -1537,9 +1536,10 @@ static bool zswap_store_page(struct folio *fol=
io, long index,
> > >  {
> > >     swp_entry_t page_swpentry =3D folio_swap_entry(folio, index);
> > >     struct zswap_entry *entry, *old;
> > > +   int nid =3D folio_nid(folio);
> > >
> > >     /* allocate entry */
> > > -   entry =3D zswap_entry_cache_alloc(GFP_KERNEL, folio_nid(folio));
> > > +   entry =3D zswap_entry_cache_alloc(GFP_KERNEL);
> > >     if (!entry) {
> > >             zswap_reject_kmemcache_fail++;
> > >             return false;
> > > @@ -1554,6 +1554,7 @@ static bool zswap_store_page(struct folio *foli=
o, long index,
> > >      * to an unrelated live pool.
> > >      */
> > >     entry->pool_idx =3D pool->idx;
> > > +   entry->nid =3D nid;
> >
> > [Severity: Medium]
> > Can shrink_memcg() miss zswap entries queued on nodes without normal
> > memory?
> >
> > Previously, entry_to_nid() derived the list_lru node ID from the
> > GFP_KERNEL slab page backing struct zswap_entry, so entries were always
> > queued on a node in N_NORMAL_MEMORY.  Now entry->nid is set to
> > folio_nid(folio), which for movable user folios can be a node in N_MEMO=
RY
> > that has only ZONE_MOVABLE (such as a CXL memory-tier node or hotplugge=
d
> > movable node) and is not in N_NORMAL_MEMORY.
> >
> > However, shrink_memcg() only walks N_NORMAL_MEMORY nodes:
> >
> > mm/zswap.c:shrink_memcg() {
> >     ...
> >       for_each_node_state(nid, N_NORMAL_MEMORY) {
> >               unsigned long nr_to_walk =3D SWAP_CLUSTER_MAX;
> >
> >               shrunk +=3D list_lru_walk_one(&zswap_list_lru, nid, memcg=
,
> >                                           &shrink_memcg_cb, &ctl, &nr_t=
o_walk);
> >               scanned +=3D SWAP_CLUSTER_MAX - nr_to_walk;
> >       }
> >     ...
> > }
> >
> > As a result, both per-memcg and global zswap pool limit reclaim in
> > shrink_memcg() will skip entries originating from non-N_NORMAL_MEMORY
> > nodes.  Should shrink_memcg() iterate over N_MEMORY instead?
>
> Can you please look into this and insert a patch before this one to fix
> it if needed?

Actually, Nhat has already given his Acked-by for this patch :)
I think it would be best to address subsequent optimizations as
separate patches.
