Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324367;
	b=Fj/XymwxHNl7e4B3I0ItX4PcCBNA6CEg9/TQserW1goSV/RmROs0zsUYfUb+CF9apYDG
	 FCP2qqpvEL6K4QjB/f77TJZ06pIL+ed9nlu0zO771JbqqwKME4WyMjIVrY88TECE2GVHZ
	 JPPtMS97bWYQRAqIjxn8L8m8DpeGaSaMEFx8VDSn52CNMeJ4TUzILgMdbhWcakgDfMF5O
	 d90csbS/wi1TrqQe9u9p9fSro7SwkeZJxouaPuo7kBbOpN36vw/A9Ea0RwYtJqgKQ5WkV
	 ggOb84F4n1Z3gaLpRIQL1j3W8r6ZHiVntW5xHVKWQUI/8UtHQCJy82Gz091BFY+XNHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324367;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EGI+cvdPIqzck/oa3n9S1SriFTD23ehIZrJLlXqy5zo=;
	b=fkMDTUoA7rHROq1tRWtTJiu78ky0j7Wfogl6EYlUik37vOTLDJXfOh5RsD1lgyGMy7Ih
	 PRq8SO53a0BT3yNiQmMgVoVvyMRqOUTcjrbSwX3WHKy08R1z3UjsUUHgZEVyQwosX/0IQ
	 3SE4pnmDN2ZGMaexExKOIbO/8OFT36UxeXZNFfmko6qjXWEIgoCA7SsDFSqNiRjd0Hu/J
	 j1rJTF0s6T958wuoq4X5wa3F1f0ZamqeBKf4zgRuOtIut9Y5amc03pCMjVIBKCjOrSGpv
	 8eB3oQIJ3bdRBndzwQm8QDJJ1kTgEirJRCq55VUrwHSk5ZdUtdwt59hCm0+JJafLuoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqlF7Jrd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E209606A33F
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 08:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqlF7Jrd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C02231F01564;
	Tue, 15 Dec 2026 08:46:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797324366;
	bh=EGI+cvdPIqzck/oa3n9S1SriFTD23ehIZrJLlXqy5zo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cqlF7JrduF4NTZWt9Xa8zOPp6NUqOHsety5UNH4XbGqPS8/V1n2h74+SBMQyyc60+
	 wHZnhdaXtZwnJpyLugPKVlT5po3jx/rzGdVcpNVDnONajJibvPzbUTQCWeGfQPKQ9F
	 BWEVu8Q9qyFg0+xBE447iP6fQH5f3p5EMEcytHARIAeeO9fyFixpckKWGRrwpJ2U7v
	 jKUeSCsjdY52LKwclxGwchSzePjZBzpKXX1gzbCtZ3NVhgdssEJmfLLNpqVUUF3jw9
	 zIbBv0dmo50sp4R/sLkik+STQywToBujv25lDfyRgESa3xAJbR0JeOwiK5Fggv6hUg
	 CJBwYIEdkZwZg==
Message-ID: <sashiko-outbox-270234@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [v3 PATCH] rhashtable: Rip out unused null markers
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
 S. Miller" <davem@davemloft.net>, "Paul E. McKenney" <paulmck@kernel.org>
In-Reply-To: <ayD6e6pN6vv1jyGS@gondor.apana.org.au>
References: <20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu>
 <20261122-bpf-rhtab-irqs-disabled-v2-2-207aedcc2215@columbia.edu>
 <axjtnx02H2-ZAZ_6@gondor.apana.org.au>
 <axkYSTrGDgppjQvU@gondor.apana.org.au>
 <axka6jsj0el_pMLF@gondor.apana.org.au>
 <179685458474.34864.12946282341720380272@noble.neil.brown.name>
 <ayDa6MPH1bHBJ05h@gondor.apana.org.au>
 <ayDgAKDznx-wGogi@gondor.apana.org.au>
 <ayD6e6pN6vv1jyGS@gondor.apana.org.au>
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
Date: Tue, 15 Dec 2026 08:46:05 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Critical] rhashtable: OOB atomic write in hw_breakpoint after
  removing nulls markers
- [Medium] rhashtable: missed nf_tables chain lookups on rename without
  nulls markers
- [Low] rhashtable: open-coded inline asm instead of
  OPTIMIZER_HIDE_VAR()
- [Low] rhashtable: dead nbuckets store and redundant size in
  bucket_table_alloc()
--

commit 5e34710822600c941972ee64aa2a9d8c58b57400
Author: Herbert Xu <herbert@gondor.apana.org.au>

rhashtable: Rip out unused null markers

This commit removes RHT_NULLS_MARKER and the lookup retry loop from
rhashtable, reverting commit 82208d0d54ab ("rhashtable: detect when
object movement between tables might have invalidated a lookup").

> diff --git a/include/linux/rhashtable.h b/include/linux/rhashtable.h
> index d3bd1b32286ac..a3903be68c713 100644
> --- a/include/linux/rhashtable.h
> +++ b/include/linux/rhashtable.h

[ ... ]

> @@ -620,39 +560,30 @@ static __always_inline int rhashtable_compare(struc=
t rhashtable_compare_arg *arg
>  /* Internal function, do not use. */
>  static __always_inline struct rhash_head *__rhashtable_lookup(
>  	struct rhashtable *ht, const void *key,
> -	const struct rhashtable_params params,
> -	const enum rht_lookup_freq freq)
> +	const struct rhashtable_params params)
>  	__must_hold_shared(RCU)
>  {
>  	struct rhashtable_compare_arg arg =3D {
>  		.ht =3D ht,
>  		.key =3D key,
>  	};
> -	struct rhash_lock_head __rcu *const *bkt;
>  	struct bucket_table *tbl;
>  	struct rhash_head *he;
>  	unsigned int hash;
> =20
> -	BUILD_BUG_ON(!__builtin_constant_p(freq));
>  	tbl =3D rht_dereference_rcu(ht->tbl, ht);
>  	if (!tbl)
>  		goto out;
> =20
>  restart:
>  	hash =3D rht_key_hashfn(ht, tbl, key, params);
> -	bkt =3D rht_bucket(tbl, hash);
> -	do {
> -		rht_for_each_rcu_from(he, __rht_ptr_rcu(bkt, freq), tbl, hash) {
> -			if (params.obj_cmpfn ?
> -			    params.obj_cmpfn(&arg, rht_obj(ht, he)) :
> -			    rhashtable_compare(&arg, rht_obj(ht, he), params))
> -				continue;
> -			return he;
> -		}
> -		/* An object might have been moved to a different hash chain,
> -		 * while we walk along it - better check and retry.
> -		 */
> -	} while (he !=3D RHT_NULLS_MARKER(bkt));
> +	rht_for_each_rcu(he, tbl, hash) {
> +		if (params.obj_cmpfn ?
> +		    params.obj_cmpfn(&arg, rht_obj(ht, he)) :
> +		    rhashtable_compare(&arg, rht_obj(ht, he), params))
> +			continue;
> +		return he;
> +	}

[Severity: Critical]
Can removing the nulls marker check cause an out-of-bounds atomic write in
hw_breakpoint via task_bps_ht?

In kernel/events/hw_breakpoint.c, __modify_bp_slot() calls
__release_bp_slot() and immediately calls __reserve_bp_slot(), removing
and re-inserting bp->hw.bp_list in task_bps_ht without an RCU grace
period.  Because bp_constraints_lock() only takes target->perf_event_mutex
and a shared read lock on bp_cpuinfo_sem, distinct tasks T1 and T2 run
concurrently on task_bps_ht.

During a resize where old_tbl->buckets[b1] holds bp1 (for T1) followed by
bp2 (for T2, which already holds hw_breakpoint_slots_cached(type)
breakpoints):

CPU0 (T2: reserve_bp_slot)        CPU1 (T1: modify_bp_slot)
__reserve_bp_slot()
  task_bp_pinned()
    rhltable_lookup(&task_bps_ht)
      walks old_tbl->buckets[b1]
      inspects bp1 (mismatch)
                                  __modify_bp_slot(bp1, ...)
                                    __release_bp_slot(bp1, ...)
                                      rhltable_remove(bp1)
                                    __reserve_bp_slot(bp1, ...)
                                      rhltable_insert(bp1) -> new_tbl[b2]
                                      (overwrites bp1->...rhead.next)
      follows bp1->...rhead.next
        into new_tbl->buckets[b2]
      hits NULL, checks new_tbl
      returns NULL (misses bp2)   <-- spuriously returns 0 slots
  passes slot-limit check
  toggle_bp_slot()
    bp_slots_histogram_add(..., hw_breakpoint_slots_cached(type), +1)
      atomic_inc_return_relaxed(&hist->count[new_idx])
        <-- out-of-bounds write

Without RHT_NULLS_MARKER, __rhashtable_lookup() cannot detect that it
jumped to new_tbl->buckets[b2] and misses bp2.  task_bp_pinned() then
returns 0, bypassing the slot-limit check in __reserve_bp_slot().
toggle_bp_slot() subsequently indexes hist->count[] past its end with no
upper-bounds check, corrupting adjacent global .bss or heap memory.  An
unprivileged local user can trigger this via
perf_event_open(PERF_TYPE_BREAKPOINT) and
ioctl(PERF_EVENT_IOC_MODIFY_ATTRIBUTES).

[Severity: Medium]
Can this also cause lockless nf_tables chain lookups to spuriously fail
during a concurrent chain rename?

In net/netfilter/nf_tables_api.c, nft_chain_commit_update() handles a
chain rename by calling rhltable_remove() on trans->chain->rhlhead,
swapping the name, and immediately calling rhltable_insert_key() on
table->chains_ht with no intervening RCU grace period.  Lockless RCU
readers such as nf_tables_getchain(), nf_tables_getrule(), and
nf_tables_dump_rules() traverse table->chains_ht via rhltable_lookup()
without commit_mutex:

CPU0 (nf_tables_getchain)         CPU1 (nft_chain_commit_update)
rhltable_lookup(&table->chains_ht)
  walks bucket b1
  inspects C_rename (mismatch)
                                  rhltable_remove(C_rename) from b1
                                  swap(chain->name, trans->name)
                                  rhltable_insert_key(C_rename) -> b2
                                    (overwrites rhead.next)
  follows C_rename->...rhead.next
    into bucket b2
  hits NULL, returns NULL         <-- misses unmodified C_other

Without the nulls marker retry loop, rhltable_lookup() stops at the end of
bucket b2 instead of retrying b1.  Queries for an unmodified chain in the
same bucket as the renamed chain then return -ENOENT or omit rules in
nf_tables_dump_rules().

[ ... ]

> diff --git a/lib/rhashtable.c b/lib/rhashtable.c
> index 7b33dd046f677..54907addc07fd 100644
> --- a/lib/rhashtable.c
> +++ b/lib/rhashtable.c

[ ... ]

> @@ -190,7 +182,6 @@ static struct bucket_table *bucket_table_alloc(struct=
 rhashtable *ht,
>  {
>  	struct bucket_table *tbl =3D NULL;
>  	size_t size;
> -	int i;
> =20
>  	tbl =3D alloc_hooks_tag(ht->alloc_tag,
>  			kvmalloc_node_align_noprof(struct_size(tbl, buckets, nbuckets),
> @@ -217,9 +208,6 @@ static struct bucket_table *bucket_table_alloc(struct=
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
With the INIT_RHT_NULLS_HEAD() loop removed, is the nbuckets =3D 0 store in
the nested_bucket_table_alloc() fallback now dead?  If so, the local
variable size is also redundant and tbl->size can be assigned nbuckets
directly.

[ ... ]

> @@ -278,9 +266,18 @@ static int rhashtable_rehash_one(struct rhashtable *=
ht,
> =20
>  	rht_assign_unlock(new_tbl, &new_tbl->buckets[new_hash], entry, flags);
> =20
> -	if (pprev)
> +	if (pprev) {
> +		/* Obscure the value of next from the compiler in order
> +		 * to disable the optimisation in rcu_assign_pointer that
> +		 * skips the smp_store_release.
> +		 *
> +		 * This barrier is required to ensure that the entry is
> +		 * first inserted into the new table and then removed
> +		 * from the old table.
> +		 */
> +		__asm__("" : "+r"(next));
>  		rcu_assign_pointer(*pprev, next);
> -	else
> +	} else
>  		/* Need to preserved the bit lock. */
>  		rht_assign_locked(bkt, next);

[Severity: Low]
Should this use OPTIMIZER_HIDE_VAR(next) from include/linux/compiler.h
instead of open-coding raw inline assembly?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ayD6e6pN6vv1jyGS@go=
ndor.apana.org.au?part=3D1
