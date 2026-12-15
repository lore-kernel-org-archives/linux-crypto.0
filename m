Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317463;
	b=bYm5wWy9ipIPlQROe2eEVl8hL8bQwNXdTl5lCnOSOv3KWjXogiyF5aBiFM4C7lHaOkeH
	 JMcjwoIwcUyxHRS5TozX4eVtfpk/kPmDKJcYISNvGB3TT/KhZqhAkEoujonMp7KSGalwt
	 xz4wv42HA2fewtXoXzuc3vNkuuVEcrs9HskpR8yHNxsVzhyd+yptlsxBxxv1DbjsEbzyO
	 0O00KeXOh77K+znIBvLjjXCUohy5CG/J3A3LmlpqoZX8X3e+NHwYBtVG6FI8fqBxtqB+u
	 lVlC8n+ooWjJy2mYlGJGHzDPhGnF/UV5Kh+DL3YJQFFoozgWZQllqSWUfjO+8dmWPyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317463;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dVQ05qhiQQMu2L/D4RqoSE8OHCB8mB0zeoeJtcGwttI=;
	b=vs22rcFWsTHoyRS8nXpkiURtUva3hunIQm2akBPWSqI4k8VgGLNEugQWEA/C69GYsFJM
	 DmLBhvxBZ68p8uD2Mvtr5lWwW+5gGIrHtlfBWDzutWsgtCR3o5jQ3XzuuR4kvIkENOdQ/
	 TQFJe+LZZFnb/zT+VoD8bwMhRXvMCTNad8T4d91+zdnn3AMyIvxmMo9sRASpG2SRqoo0u
	 0qT+uKjxBdiFyeyZhMo+4XbeHM9wvx4y2NPoPKmi38OwAOj++OhlrSaeBvgla7ThJVcSe
	 isIiyVGvK6n5W5Y4fO7TVLj9hf5Uv0CB7gz3/f/lTkcHPj4Ua+Eo6Y1ho3re18iHqfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XINoSUu6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B96606A31D
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 06:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XINoSUu6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB3B11F00936;
	Tue, 15 Dec 2026 06:51:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797317462;
	bh=dVQ05qhiQQMu2L/D4RqoSE8OHCB8mB0zeoeJtcGwttI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XINoSUu67PQgelZMdS7CHcjFp2chWeX26CqEPyce1h19zEBM7kQuSnb92u6Ea7qu3
	 yKFmmh0+Lzw/TLUQaMPgBu+cUyn/oWsi/R6KSnZ1UbC92wVVSixNc5udZbRfAl7Kwu
	 9Tg4S7epuagGT2yjbWgQ1PUUtQFLseJb/OJs6SpA4pf4uzlx/IMn1vQ6mi3wHgycMy
	 PahCEBV3V9Zr8Huh+2iG+GjqJOlAgVpvFRGciXaCqObqi0Uv+D88BdWKu+B3to80Zm
	 cW16XAvEnpgvSrN46u0/N2BF62WBmEIKc/7pvjmb0AIH7Lo93pH90JUhq8zV3rIOkR
	 NUejr904jtEaA==
Message-ID: <sashiko-outbox-270088@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [v2 PATCH] rhashtable: Rip out unused null markers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Herbert Xu" <herbert@gondor.apana.org.au>, NeilBrown <neil@brown.name>
Cc: mt4022@columbia.edu, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Mykyta
 Yatsenko" <yatsenko@meta.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Shuah
 Khan" <shuah@kernel.org>, "Thomas Graf" <tgraf@suug.ch>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, linux-crypto@vger.kernel.org, tz2294@columbia.edu, "David
 S. Miller" <davem@davemloft.net>
In-Reply-To: <ayDgAKDznx-wGogi@gondor.apana.org.au>
References: <20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu>
 <20261122-bpf-rhtab-irqs-disabled-v2-2-207aedcc2215@columbia.edu>
 <axjtnx02H2-ZAZ_6@gondor.apana.org.au>
 <axkYSTrGDgppjQvU@gondor.apana.org.au>
 <axka6jsj0el_pMLF@gondor.apana.org.au>
 <179685458474.34864.12946282341720380272@noble.neil.brown.name>
 <ayDa6MPH1bHBJ05h@gondor.apana.org.au>
 <ayDgAKDznx-wGogi@gondor.apana.org.au>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 06:51:01 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] rhashtable: NULL deref in rht_ptr*() when
  rht_bucket_nested() returns NULL
- [High] rhashtable: rhashtable_rehash_one() loses smp_store_release()
  on *pprev
- [Low] rhashtable: unused leaf parameter and dead nbuckets store in
  table alloc
--

commit f54715c9e6c7d0e631dccc100cf5c4b6fc5bd302
Author: Herbert Xu <herbert@gondor.apana.org.au>

rhashtable: Rip out unused null markers

This commit removes the unused RHT_NULLS_MARKER end-of-chain markers from
rhashtable, replacing nulls-marker checks with plain NULL checks and
simplifying the bucket pointer helpers.

> diff --git a/lib/rhashtable.c b/lib/rhashtable.c
> index 7b33dd046f677..27f3922bb0d06 100644
> --- a/lib/rhashtable.c
> +++ b/lib/rhashtable.c
> @@ -134,7 +134,6 @@ static union nested_table *nested_table_alloc(struct =
rhashtable *ht,
>  					      bool leaf)
>  {
>  	union nested_table *ntbl;
> -	int i;
> =20
>  	ntbl =3D rcu_dereference(*prev);
>  	if (ntbl)
> @@ -143,11 +142,6 @@ static union nested_table *nested_table_alloc(struct=
 rhashtable *ht,
>  	ntbl =3D alloc_hooks_tag(ht->alloc_tag,
>  			kmalloc_noprof(PAGE_SIZE, GFP_ATOMIC|__GFP_ZERO));
> =20
> -	if (ntbl && leaf) {
> -		for (i =3D 0; i < PAGE_SIZE / sizeof(ntbl[0]); i++)
> -			INIT_RHT_NULLS_HEAD(ntbl[i].bucket);
> -	}
> -
>  	if (cmpxchg((union nested_table **)prev, NULL, ntbl) =3D=3D NULL)
>  		return ntbl;
>  	/* Raced with another thread. */
> @@ -190,7 +184,6 @@ static struct bucket_table *bucket_table_alloc(struct=
 rhashtable *ht,
>  {
>  	struct bucket_table *tbl =3D NULL;
>  	size_t size;
> -	int i;
> =20
>  	tbl =3D alloc_hooks_tag(ht->alloc_tag,
>  			kvmalloc_node_align_noprof(struct_size(tbl, buckets, nbuckets),
> @@ -217,9 +210,6 @@ static struct bucket_table *bucket_table_alloc(struct=
 rhashtable *ht,
> =20
>  	tbl->hash_rnd =3D get_random_u32();
> =20
> -	for (i =3D 0; i < nbuckets; i++)
> -		INIT_RHT_NULLS_HEAD(tbl->buckets[i]);
> -
>  	return tbl;
>  }

[Severity: Low]
Now that the INIT_RHT_NULLS_HEAD() loop is gone, the leaf parameter of
nested_table_alloc() is unused (triggering -Wunused-parameter under W=3D2)
while its callers still compute and pass it.  In bucket_table_alloc(), the
nbuckets =3D 0 assignment is also a dead store and the separate size local =
is
no longer needed.

> @@ -258,7 +248,7 @@ static int rhashtable_rehash_one(struct rhashtable *h=
t,
>  		err =3D 0;
>  		next =3D rht_dereference_bucket(entry->next, old_tbl, old_hash);
> =20
> -		if (rht_is_a_nulls(next))
> +		if (!next)
>  			break;
> =20
>  		pprev =3D &entry->next;

[Severity: High]
Does replacing rht_is_a_nulls(next) with !next drop the smp_store_release()
on rcu_assign_pointer(*pprev, next) later in rhashtable_rehash_one()?

Without CONFIG_PROVE_LOCKING, rht_dereference_bucket() performs a plain loa=
d,
so the compiler can prove that next is compile-time constant NULL whenever
execution reaches rcu_assign_pointer(*pprev, next).  In that case,
rcu_assign_pointer() takes its constant-NULL branch and emits a plain
WRITE_ONCE() instead of smp_store_release().

The preceding rht_assign_unlock() publishes entry into new_tbl with
smp_store_release(), which does not stop the later plain store to *pprev fr=
om
reordering before it on weakly-ordered architectures (arm64, powerpc, riscv=
):

CPU0                              CPU1
rhashtable_rehash_one()           __rhashtable_lookup()
  rht_assign_unlock(new_tbl, ...)
    smp_store_release(new_bkt, entry)
  WRITE_ONCE(*pprev, NULL)
    [visible before new_bkt]
                                    rht_for_each_rcu(..., old_tbl, ...)
                                      observes *pprev =3D=3D NULL
                                    smp_rmb()
                                    rht_dereference_rcu(old_tbl->future_tbl)
                                    rht_for_each_rcu(..., new_tbl, ...)
                                      misses entry  <-- false-negative NULL

When rehashing a multi-element bucket chain (pprev !=3D NULL), a concurrent
RCU lookup can observe the unlink from old_tbl without seeing entry in
new_tbl and return a spurious NULL.  Using
smp_store_release(pprev, RCU_INITIALIZER(NULL)) or an explicit smp_wmb()
before RCU_INIT_POINTER(*pprev, NULL) would preserve the ordering.

[ ... ]

> @@ -1300,7 +1287,7 @@ void rhashtable_destroy(struct rhashtable *ht)
>  }
>  EXPORT_SYMBOL_GPL(rhashtable_destroy);
> =20
> -struct rhash_lock_head __rcu **__rht_bucket_nested(
> +struct rhash_lock_head __rcu **rht_bucket_nested(
>  	const struct bucket_table *tbl, unsigned int hash)
>  {
>  	const unsigned int shift =3D PAGE_SHIFT - ilog2(sizeof(void *));
> @@ -1327,17 +1314,6 @@ struct rhash_lock_head __rcu **__rht_bucket_nested(
>  	return &ntbl[subhash].bucket;
> =20
>  }
> -EXPORT_SYMBOL_GPL(__rht_bucket_nested);
> -
> -struct rhash_lock_head __rcu **rht_bucket_nested(
> -	const struct bucket_table *tbl, unsigned int hash)
> -{
> -	static struct rhash_lock_head __rcu *rhnull;
> -
> -	if (!rhnull)
> -		INIT_RHT_NULLS_HEAD(rhnull);
> -	return __rht_bucket_nested(tbl, hash) ?: &rhnull;
> -}
>  EXPORT_SYMBOL_GPL(rht_bucket_nested);

[Severity: Critical]
Can removing the &rhnull fallback from rht_bucket_nested() cause a NULL
pointer dereference in rht_ptr_rcu(), rht_ptr(), and rht_ptr_exclusive()?

When an atomic rehash falls back to nested_bucket_table_alloc() in
bucket_table_alloc(), unallocated nested sub-table pages are NULL, so
rht_bucket_nested() and rht_bucket() now return NULL.  Callers pass
rht_bucket(tbl, hash) directly to rht_ptr_rcu() (via rht_for_each_rcu() in
__rhashtable_lookup(), such as during IP fragment reassembly in
inet_frag_find()) and rht_ptr_exclusive() (in rhashtable_free()), all of
which unconditionally dereference *bkt and oops the kernel.

Because rht_bucket_var() callers still rely on NULL for unallocated nested
buckets, either rht_bucket_nested() should keep returning a static NULL
sentinel (separate from __rht_bucket_nested()), or rht_ptr*() needs to
return NULL when bkt is NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ayDgAKDznx-wGogi@go=
ndor.apana.org.au?part=3D1
