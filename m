Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323403;
	b=spJFEI5evwr8INqWGHAHnDwIfz1hy6IoOvPSgAH/74GTuVbJU6Faz4pN+ElObAJIR7CP
	 eIu1pGbWI2OBAmBLe5ykPrLTVfbRdMMFVRG163VEU5cKcI92yBeJX6SBamAsqUdjfCM/S
	 362/UvWjQzwiht4ZFMPQk7eRcsniUYc2YcZrsMuXzAo3yunUVfmdnVabtD1u58GMgFk8A
	 hU2tereIU/rwOngCKQpmL32Cg0YUnDe7qkG2o9fb9hI8Xvjf4PUf3gRI+r1fGKu2hxaiB
	 /psMbMuYt/d2xb9NW4wVpXyWwnugVwA08ivQ9/LwikL2J+OP7dXBK0SBQccvSTIGvxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323403;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=hsD1EdDNFTkRt7K9vwXBGJqHi9ysgRkSiLv39uSfdBA=;
	b=cBhctxwLy1Rsbfb0uy4sO0Up9UL7fMclRHehOLO5XVw2BwgMX+yiXdVBU8/hpU6/wA4Z
	 1SQzCTB+1cGpIxmd0R/4FYrT/8nJh0EZ4njLJVif6CMPAvE7qrthumsDF2bOfr70QGudD
	 4P9BKlHIqIGl2uxrrwHBw0l0uQRSlSOSZOOugrlAPSy1ActAYmVWlUcajH98RPdOvlCBx
	 20UFkLeVT/Eq25FhZH0eRvs8mJpOtiyxN1SwgfhLJu2igVQs9E+QhS13dXrlTn4RIoJnQ
	 6FteeKc4BPJ8X+SGq7ulPUlAhwAXJvQd4DWbqQwNcpjOalGQNBy04mhnoyRd0+t48pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=oPfSv3RL;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5615D606A31D
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 08:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5615D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=oPfSv3RL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=hsD1EdDNFTkRt7K9vwXBGJqHi9ysgRkSiLv39uSfdBA=; 
	b=oPfSv3RL0ZBXzWn9E4z/sRuYzP1QbUPlav4noeUbQP43baZL9WzPOIeR76bxYnOU6BHzG5Pw1Ut
	RyYe40Od3WEHYoYRGIUJ8NPX60GchqvuuXLSpT5tOUABlONT6PEVQ5DPd6NJgm26UdZLOPseyZDNh
	nEzvBvGLu/1RiAWujdzddYnmDe6c2ShKO+VU+ap7sUYWe7k7I26OtCPVtsUKTV+Uo4TsZDXGO+vq9
	oH9DauZUJ2QRiUKl2JZs1FCAhYTahOGVwPv02jTPTvZadky8DucyPxVhwFPxOiXLMeYB42k7dZW4R
	GPwVkyD3+x0ttcKnv1aBmEaJ+Ut4derypuow==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xdNut-00000009OmY-0mku;
	Tue, 15 Dec 2026 16:29:48 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Tue, 15 Dec 2026 16:29:47 +0800
Date: Tue, 15 Dec 2026 16:29:47 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: NeilBrown <neil@brown.name>
Cc: mt4022@columbia.edu, Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Mykyta Yatsenko <yatsenko@meta.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>, Thomas Graf <tgraf@suug.ch>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	linux-crypto@vger.kernel.org, tz2294@columbia.edu,
	"David S. Miller" <davem@davemloft.net>,
	"Paul E. McKenney" <paulmck@kernel.org>
Subject: [v3 PATCH] rhashtable: Rip out unused null markers
Message-ID: <ayD6e6pN6vv1jyGS@gondor.apana.org.au>
References: <20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu>
 <20261122-bpf-rhtab-irqs-disabled-v2-2-207aedcc2215@columbia.edu>
 <axjtnx02H2-ZAZ_6@gondor.apana.org.au>
 <axkYSTrGDgppjQvU@gondor.apana.org.au>
 <axka6jsj0el_pMLF@gondor.apana.org.au>
 <179685458474.34864.12946282341720380272@noble.neil.brown.name>
 <ayDa6MPH1bHBJ05h@gondor.apana.org.au>
 <ayDgAKDznx-wGogi@gondor.apana.org.au>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayDgAKDznx-wGogi@gondor.apana.org.au>

v3 fixes the problems identified by Sashiko.

In particular, a subtle issue caused by the optimisation of NULL
assignment is rcu_assign_pointer is worked around by obscuring the
value of the variable next with inline assembly.

Paul, how about adding a variant of rcu_assign_pointer that does
not have the NULL assignment optimisation for cases like this where
the store release semantics is always required?

Thanks,

---8<---
This patch reverts commit 82208d0d54ab ("rhashtable: detect when
object movement between tables might have invalidated a lookup")
as that feature never ended up being used in the mainline kernel,
or anywhere else.

It's not a particularly easy-to-use feature as it only supports
the skipping of the RCU grace period if an entry was being moved
from one rhashtable to another.  The RCU grace period cannot be
skipped if the entry is moved back to the same rhashtable.

This has generated a lot of complexity which disappears if this
unused feature is dropped.

Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>

---
 include/linux/rhashtable.h | 137 +++++++++++----------------------------------
 lib/rhashtable.c           |  54 ++++++++----------
 lib/test_rhashtable.c      |  11 ++--
 3 files changed, 59 insertions(+), 143 deletions(-)

diff --git a/include/linux/rhashtable.h b/include/linux/rhashtable.h
index d3bd1b32286a..a3903be68c71 100644
--- a/include/linux/rhashtable.h
+++ b/include/linux/rhashtable.h
@@ -22,7 +22,6 @@
 #include <linux/errno.h>
 #include <linux/irq_work.h>
 #include <linux/jhash.h>
-#include <linux/list_nulls.h>
 #include <linux/rculist.h>
 #include <linux/bit_spinlock.h>
 
@@ -31,10 +30,6 @@
  * Objects in an rhashtable have an embedded struct rhash_head
  * which is linked into as hash chain from the hash table - or one
  * of two or more hash tables when the rhashtable is being resized.
- * The end of the chain is marked with a special nulls marks which has
- * the least significant bit set but otherwise stores the address of
- * the hash bucket.  This allows us to be sure we've found the end
- * of the right list.
  * The value stored in the hash bucket has BIT(0) used as a lock bit.
  * This bit must be atomically set before any changes are made to
  * the chain.  To avoid dereferencing this pointer without clearing
@@ -88,29 +83,6 @@ struct bucket_table {
 	struct rhash_lock_head __rcu *buckets[] ____cacheline_aligned_in_smp;
 };
 
-/*
- * NULLS_MARKER() expects a hash value with the low
- * bits mostly likely to be significant, and it discards
- * the msb.
- * We give it an address, in which the bottom bit is
- * always 0, and the msb might be significant.
- * So we shift the address down one bit to align with
- * expectations and avoid losing a significant bit.
- *
- * We never store the NULLS_MARKER in the hash table
- * itself as we need the lsb for locking.
- * Instead we store a NULL
- */
-#define	RHT_NULLS_MARKER(ptr)	\
-	((void *)NULLS_MARKER(((unsigned long) (ptr)) >> 1))
-#define INIT_RHT_NULLS_HEAD(ptr)	\
-	((ptr) = NULL)
-
-static inline bool rht_is_a_nulls(const struct rhash_head *ptr)
-{
-	return ((unsigned long) ptr & 1);
-}
-
 static inline void *rht_obj(const struct rhashtable *ht,
 			    const struct rhash_head *he)
 {
@@ -307,8 +279,7 @@ static inline struct rhash_lock_head __rcu **rht_bucket_insert(
 
 /*
  * We lock a bucket by setting BIT(0) in the pointer - this is always
- * zero in real pointers.  The NULLS mark is never stored in the bucket,
- * rather we store NULL if the bucket is empty.
+ * zero in real pointers.
  * bit_spin_locks do not handle contention well, but the whole point
  * of the hashtable design is to achieve minimum per-bucket contention.
  * A nested hash table might not have a bucket pointer.  In that case
@@ -354,25 +325,9 @@ static inline void rht_unlock(struct bucket_table *tbl,
 	local_irq_restore(flags);
 }
 
-enum rht_lookup_freq {
-	RHT_LOOKUP_NORMAL,
-	RHT_LOOKUP_LIKELY,
-};
-
-static __always_inline struct rhash_head *__rht_ptr(
-	struct rhash_lock_head *p, struct rhash_lock_head __rcu *const *bkt,
-	const enum rht_lookup_freq freq)
+static __always_inline struct rhash_head *__rht_ptr(struct rhash_lock_head *p)
 {
-	unsigned long p_val = (unsigned long)p & ~BIT(0);
-
-	BUILD_BUG_ON(!__builtin_constant_p(freq));
-
-	if (freq == RHT_LOOKUP_LIKELY)
-		return (struct rhash_head *)
-			(likely(p_val) ? p_val : (unsigned long)RHT_NULLS_MARKER(bkt));
-	else
-		return (struct rhash_head *)
-			(p_val ?: (unsigned long)RHT_NULLS_MARKER(bkt));
+	return (void *)((unsigned long)p & ~BIT(0));
 }
 
 /*
@@ -382,17 +337,10 @@ static __always_inline struct rhash_head *__rht_ptr(
  *   rht_ptr_exclusive() dereferences in a context where exclusive
  *            access is guaranteed, such as when destroying the table.
  */
-static __always_inline struct rhash_head *__rht_ptr_rcu(
-	struct rhash_lock_head __rcu *const *bkt,
-	const enum rht_lookup_freq freq)
-{
-	return __rht_ptr(rcu_dereference_all(*bkt), bkt, freq);
-}
-
 static inline struct rhash_head *rht_ptr_rcu(
 	struct rhash_lock_head __rcu *const *bkt)
 {
-	return __rht_ptr_rcu(bkt, RHT_LOOKUP_NORMAL);
+	return __rht_ptr(rcu_dereference_all(*bkt));
 }
 
 static inline struct rhash_head *rht_ptr(
@@ -400,22 +348,18 @@ static inline struct rhash_head *rht_ptr(
 	struct bucket_table *tbl,
 	unsigned int hash)
 {
-	return __rht_ptr(rht_dereference_bucket(*bkt, tbl, hash), bkt,
-			 RHT_LOOKUP_NORMAL);
+	return __rht_ptr(rht_dereference_bucket(*bkt, tbl, hash));
 }
 
 static inline struct rhash_head *rht_ptr_exclusive(
 	struct rhash_lock_head __rcu *const *bkt)
 {
-	return __rht_ptr(rcu_dereference_protected(*bkt, 1), bkt,
-			 RHT_LOOKUP_NORMAL);
+	return __rht_ptr(rcu_dereference_protected(*bkt, 1));
 }
 
 static inline void rht_assign_locked(struct rhash_lock_head __rcu **bkt,
 				     struct rhash_head *obj)
 {
-	if (rht_is_a_nulls(obj))
-		obj = NULL;
 	rcu_assign_pointer(*bkt, (void *)((unsigned long)obj | BIT(0)));
 }
 
@@ -425,8 +369,6 @@ static inline void rht_assign_unlock(struct bucket_table *tbl,
 				     unsigned long flags)
 	__releases(__bitlock(0, bkt))
 {
-	if (rht_is_a_nulls(obj))
-		obj = NULL;
 	lock_map_release(&tbl->dep_map);
 	rcu_assign_pointer(*bkt, (void *)obj);
 	preempt_enable();
@@ -443,7 +385,7 @@ static inline void rht_assign_unlock(struct bucket_table *tbl,
  */
 #define rht_for_each_from(pos, head, tbl, hash) \
 	for (pos = head;			\
-	     !rht_is_a_nulls(pos);		\
+	     pos;				\
 	     pos = rht_dereference_bucket((pos)->next, tbl, hash))
 
 /**
@@ -467,7 +409,7 @@ static inline void rht_assign_unlock(struct bucket_table *tbl,
  */
 #define rht_for_each_entry_from(tpos, pos, head, tbl, hash, member)	\
 	for (pos = head;						\
-	     (!rht_is_a_nulls(pos)) && rht_entry(tpos, pos, member);	\
+	     pos && rht_entry(tpos, pos, member);			\
 	     pos = rht_dereference_bucket((pos)->next, tbl, hash))
 
 /**
@@ -487,7 +429,7 @@ static inline void rht_assign_unlock(struct bucket_table *tbl,
  * rht_for_each_entry_safe - safely iterate over hash chain of given type
  * @tpos:	the type * to use as a loop cursor.
  * @pos:	the &struct rhash_head to use as a loop cursor.
- * @_next:	the &struct rhash_head to use as next in loop cursor.
+ * @npos:	the &struct rhash_head to use as next in loop cursor.
  * @tbl:	the &struct bucket_table
  * @hash:	the hash value / bucket index
  * @member:	name of the &struct rhash_head within the hashable struct.
@@ -495,14 +437,12 @@ static inline void rht_assign_unlock(struct bucket_table *tbl,
  * This hash chain list-traversal primitive allows for the looped code to
  * remove the loop cursor from the list.
  */
-#define rht_for_each_entry_safe(tpos, pos, _next, tbl, hash, member)	      \
+#define rht_for_each_entry_safe(tpos, pos, npos, tbl, hash, member)	      \
 	for (pos = rht_ptr(rht_bucket(tbl, hash), tbl, hash),		      \
-	     _next = !rht_is_a_nulls(pos) ?				      \
-		       rht_dereference_bucket(pos->next, tbl, hash) : NULL;   \
-	     (!rht_is_a_nulls(pos)) && rht_entry(tpos, pos, member);	      \
-	     pos = _next,						      \
-	     _next = !rht_is_a_nulls(pos) ?				      \
-		       rht_dereference_bucket(pos->next, tbl, hash) : NULL)
+	     npos = pos ? rht_dereference_bucket((pos)->next, tbl, hash) : NULL;\
+	     pos && rht_entry(tpos, pos, member);	      		      \
+	     pos = npos,						      \
+	     npos = pos ? rht_dereference_bucket((pos)->next, tbl, hash) : NULL)
 
 /**
  * rht_for_each_rcu_from - iterate over rcu hash chain from given head
@@ -518,8 +458,8 @@ static inline void rht_assign_unlock(struct bucket_table *tbl,
 #define rht_for_each_rcu_from(pos, head, tbl, hash)			\
 	for (({barrier(); }),						\
 	     pos = head;						\
-	     !rht_is_a_nulls(pos);					\
-	     pos = rcu_dereference_all(pos->next))
+	     pos;							\
+	     pos = rcu_dereference_all((pos)->next))
 
 /**
  * rht_for_each_rcu - iterate over rcu hash chain
@@ -534,8 +474,8 @@ static inline void rht_assign_unlock(struct bucket_table *tbl,
 #define rht_for_each_rcu(pos, tbl, hash)			\
 	for (({barrier(); }),					\
 	     pos = rht_ptr_rcu(rht_bucket(tbl, hash));		\
-	     !rht_is_a_nulls(pos);				\
-	     pos = rcu_dereference_all(pos->next))
+	     pos;						\
+	     pos = rcu_dereference_all((pos)->next))
 
 /**
  * rht_for_each_entry_rcu_from - iterated over rcu hash chain from given head
@@ -553,8 +493,8 @@ static inline void rht_assign_unlock(struct bucket_table *tbl,
 #define rht_for_each_entry_rcu_from(tpos, pos, head, tbl, hash, member) \
 	for (({barrier(); }),						    \
 	     pos = head;						    \
-	     (!rht_is_a_nulls(pos)) && rht_entry(tpos, pos, member);	    \
-	     pos = rht_dereference_bucket_rcu(pos->next, tbl, hash))
+	     pos && rht_entry(tpos, pos, member);	    		\
+	     pos = rht_dereference_bucket_rcu((pos)->next, tbl, hash))
 
 /**
  * rht_for_each_entry_rcu - iterate over rcu hash chain of given type
@@ -620,39 +560,30 @@ static __always_inline int rhashtable_compare(struct rhashtable_compare_arg *arg
 /* Internal function, do not use. */
 static __always_inline struct rhash_head *__rhashtable_lookup(
 	struct rhashtable *ht, const void *key,
-	const struct rhashtable_params params,
-	const enum rht_lookup_freq freq)
+	const struct rhashtable_params params)
 	__must_hold_shared(RCU)
 {
 	struct rhashtable_compare_arg arg = {
 		.ht = ht,
 		.key = key,
 	};
-	struct rhash_lock_head __rcu *const *bkt;
 	struct bucket_table *tbl;
 	struct rhash_head *he;
 	unsigned int hash;
 
-	BUILD_BUG_ON(!__builtin_constant_p(freq));
 	tbl = rht_dereference_rcu(ht->tbl, ht);
 	if (!tbl)
 		goto out;
 
 restart:
 	hash = rht_key_hashfn(ht, tbl, key, params);
-	bkt = rht_bucket(tbl, hash);
-	do {
-		rht_for_each_rcu_from(he, __rht_ptr_rcu(bkt, freq), tbl, hash) {
-			if (params.obj_cmpfn ?
-			    params.obj_cmpfn(&arg, rht_obj(ht, he)) :
-			    rhashtable_compare(&arg, rht_obj(ht, he), params))
-				continue;
-			return he;
-		}
-		/* An object might have been moved to a different hash chain,
-		 * while we walk along it - better check and retry.
-		 */
-	} while (he != RHT_NULLS_MARKER(bkt));
+	rht_for_each_rcu(he, tbl, hash) {
+		if (params.obj_cmpfn ?
+		    params.obj_cmpfn(&arg, rht_obj(ht, he)) :
+		    rhashtable_compare(&arg, rht_obj(ht, he), params))
+			continue;
+		return he;
+	}
 
 	/* Ensure we see any new tables. */
 	smp_rmb();
@@ -683,8 +614,7 @@ static __always_inline void *rhashtable_lookup(
 	const struct rhashtable_params params)
 	__must_hold_shared(RCU)
 {
-	struct rhash_head *he = __rhashtable_lookup(ht, key, params,
-						    RHT_LOOKUP_NORMAL);
+	struct rhash_head *he = __rhashtable_lookup(ht, key, params);
 
 	return he ? rht_obj(ht, he) : NULL;
 }
@@ -694,8 +624,7 @@ static __always_inline void *rhashtable_lookup_likely(
 	const struct rhashtable_params params)
 	__must_hold_shared(RCU)
 {
-	struct rhash_head *he = __rhashtable_lookup(ht, key, params,
-						    RHT_LOOKUP_LIKELY);
+	struct rhash_head *he = __rhashtable_lookup(ht, key, params);
 
 	return likely(he) ? rht_obj(ht, he) : NULL;
 }
@@ -746,8 +675,7 @@ static __always_inline struct rhlist_head *rhltable_lookup(
 	const struct rhashtable_params params)
 	__must_hold_shared(RCU)
 {
-	struct rhash_head *he = __rhashtable_lookup(&hlt->ht, key, params,
-						    RHT_LOOKUP_NORMAL);
+	struct rhash_head *he = __rhashtable_lookup(&hlt->ht, key, params);
 
 	return he ? container_of(he, struct rhlist_head, rhead) : NULL;
 }
@@ -757,8 +685,7 @@ static __always_inline struct rhlist_head *rhltable_lookup_likely(
 	const struct rhashtable_params params)
 	__must_hold_shared(RCU)
 {
-	struct rhash_head *he = __rhashtable_lookup(&hlt->ht, key, params,
-						    RHT_LOOKUP_LIKELY);
+	struct rhash_head *he = __rhashtable_lookup(&hlt->ht, key, params);
 
 	return likely(he) ? container_of(he, struct rhlist_head, rhead) : NULL;
 }
diff --git a/lib/rhashtable.c b/lib/rhashtable.c
index 7b33dd046f67..54907addc07f 100644
--- a/lib/rhashtable.c
+++ b/lib/rhashtable.c
@@ -130,11 +130,9 @@ static void bucket_table_free_rcu(struct rcu_head *head)
 }
 
 static union nested_table *nested_table_alloc(struct rhashtable *ht,
-					      union nested_table __rcu **prev,
-					      bool leaf)
+					      union nested_table __rcu **prev)
 {
 	union nested_table *ntbl;
-	int i;
 
 	ntbl = rcu_dereference(*prev);
 	if (ntbl)
@@ -143,11 +141,6 @@ static union nested_table *nested_table_alloc(struct rhashtable *ht,
 	ntbl = alloc_hooks_tag(ht->alloc_tag,
 			kmalloc_noprof(PAGE_SIZE, GFP_ATOMIC|__GFP_ZERO));
 
-	if (ntbl && leaf) {
-		for (i = 0; i < PAGE_SIZE / sizeof(ntbl[0]); i++)
-			INIT_RHT_NULLS_HEAD(ntbl[i].bucket);
-	}
-
 	if (cmpxchg((union nested_table **)prev, NULL, ntbl) == NULL)
 		return ntbl;
 	/* Raced with another thread. */
@@ -173,8 +166,7 @@ static struct bucket_table *nested_bucket_table_alloc(struct rhashtable *ht,
 	if (!tbl)
 		return NULL;
 
-	if (!nested_table_alloc(ht, (union nested_table __rcu **)tbl->buckets,
-				false)) {
+	if (!nested_table_alloc(ht, (union nested_table __rcu **)tbl->buckets)) {
 		kfree(tbl);
 		return NULL;
 	}
@@ -190,7 +182,6 @@ static struct bucket_table *bucket_table_alloc(struct rhashtable *ht,
 {
 	struct bucket_table *tbl = NULL;
 	size_t size;
-	int i;
 
 	tbl = alloc_hooks_tag(ht->alloc_tag,
 			kvmalloc_node_align_noprof(struct_size(tbl, buckets, nbuckets),
@@ -217,9 +208,6 @@ static struct bucket_table *bucket_table_alloc(struct rhashtable *ht,
 
 	tbl->hash_rnd = get_random_u32();
 
-	for (i = 0; i < nbuckets; i++)
-		INIT_RHT_NULLS_HEAD(tbl->buckets[i]);
-
 	return tbl;
 }
 
@@ -258,7 +246,7 @@ static int rhashtable_rehash_one(struct rhashtable *ht,
 		err = 0;
 		next = rht_dereference_bucket(entry->next, old_tbl, old_hash);
 
-		if (rht_is_a_nulls(next))
+		if (!next)
 			break;
 
 		pprev = &entry->next;
@@ -278,9 +266,18 @@ static int rhashtable_rehash_one(struct rhashtable *ht,
 
 	rht_assign_unlock(new_tbl, &new_tbl->buckets[new_hash], entry, flags);
 
-	if (pprev)
+	if (pprev) {
+		/* Obscure the value of next from the compiler in order
+		 * to disable the optimisation in rcu_assign_pointer that
+		 * skips the smp_store_release.
+		 *
+		 * This barrier is required to ensure that the entry is
+		 * first inserted into the new table and then removed
+		 * from the old table.
+		 */
+		__asm__("" : "+r"(next));
 		rcu_assign_pointer(*pprev, next);
-	else
+	} else
 		/* Need to preserved the bit lock. */
 		rht_assign_locked(bkt, next);
 
@@ -979,7 +976,7 @@ static void *__rhashtable_walk_find_next(struct rhashtable_iter *iter)
 		}
 
 next:
-		if (!rht_is_a_nulls(p)) {
+		if (p) {
 			iter->skip++;
 			iter->p = p;
 			iter->list = list;
@@ -1030,7 +1027,7 @@ void *rhashtable_walk_next(struct rhashtable_iter *iter)
 			p = rcu_dereference(p->next);
 			list = container_of(p, struct rhlist_head, rhead);
 		}
-		if (!rht_is_a_nulls(p)) {
+		if (p) {
 			iter->skip++;
 			iter->p = p;
 			iter->list = list;
@@ -1244,14 +1241,11 @@ static void rhashtable_free(struct rhashtable *ht, struct bucket_table *tbl,
 			struct rhash_head *pos, *next;
 
 			cond_resched();
-			for (pos = rht_ptr_exclusive(rht_bucket(tbl, i)),
-			     next = !rht_is_a_nulls(pos) ?
-					rcu_dereference_raw(pos->next) : NULL;
-			     !rht_is_a_nulls(pos);
-			     pos = next,
-			     next = !rht_is_a_nulls(pos) ?
-					rcu_dereference_raw(pos->next) : NULL)
+			for (pos = rht_ptr_exclusive(rht_bucket(tbl, i));
+			     pos; pos = next) {
+				next = rcu_dereference_raw(pos->next);
 				rhashtable_free_one(ht, pos, free_fn, arg);
+			}
 		}
 	}
 
@@ -1334,8 +1328,6 @@ struct rhash_lock_head __rcu **rht_bucket_nested(
 {
 	static struct rhash_lock_head __rcu *rhnull;
 
-	if (!rhnull)
-		INIT_RHT_NULLS_HEAD(rhnull);
 	return __rht_bucket_nested(tbl, hash) ?: &rhnull;
 }
 EXPORT_SYMBOL_GPL(rht_bucket_nested);
@@ -1350,15 +1342,13 @@ struct rhash_lock_head __rcu **rht_bucket_nested_insert(
 
 	ntbl = nested_table_top(tbl);
 	hash >>= tbl->nest;
-	ntbl = nested_table_alloc(ht, &ntbl[index].table,
-				  size <= (1 << shift));
+	ntbl = nested_table_alloc(ht, &ntbl[index].table);
 
 	while (ntbl && size > (1 << shift)) {
 		index = hash & ((1 << shift) - 1);
 		size >>= shift;
 		hash >>= shift;
-		ntbl = nested_table_alloc(ht, &ntbl[index].table,
-					  size <= (1 << shift));
+		ntbl = nested_table_alloc(ht, &ntbl[index].table);
 	}
 
 	if (!ntbl)
diff --git a/lib/test_rhashtable.c b/lib/test_rhashtable.c
index 2f922b63d545..2f14f5b89b48 100644
--- a/lib/test_rhashtable.c
+++ b/lib/test_rhashtable.c
@@ -484,13 +484,13 @@ static unsigned int __init print_ht(struct rhltable *rhlt)
 		struct test_obj_rhl *p;
 
 		pos = rht_ptr_exclusive(tbl->buckets + i);
-		next = !rht_is_a_nulls(pos) ? rht_dereference(pos->next, ht) : NULL;
+		next = pos ? rht_dereference(pos->next, ht) : NULL;
 
-		if (!rht_is_a_nulls(pos)) {
+		if (pos) {
 			offset += sprintf(buff + offset, "\nbucket[%d] -> ", i);
 		}
 
-		while (!rht_is_a_nulls(pos)) {
+		while (pos) {
 			struct rhlist_head *list = container_of(pos, struct rhlist_head, rhead);
 			offset += sprintf(buff + offset, "[[");
 			do {
@@ -504,10 +504,9 @@ static unsigned int __init print_ht(struct rhltable *rhlt)
 			} while (list);
 
 			pos = next,
-			next = !rht_is_a_nulls(pos) ?
-				rht_dereference(pos->next, ht) : NULL;
+			next = pos ? rht_dereference(pos->next, ht) : NULL;
 
-			offset += sprintf(buff + offset, "]]%s", !rht_is_a_nulls(pos) ? " -> " : "");
+			offset += sprintf(buff + offset, "]]%s", pos ? " -> " : "");
 		}
 	}
 	printk(KERN_ERR "\n---- ht: ----%s\n-------------\n", buff);
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt
