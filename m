Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315336;
	b=iyEvMi/Qq46Rs62FOYgW8tJ/o5zuv5M2DnmBjCxvVQts+PeaEVUUwgrG3xeHrSok6tBT
	 r+VdZNnG3iSymWs5EpqNPhEUwpdAYi3nKcIGW+p+qZYYk9CQo31ERq/MrFN62qVEBKIGV
	 ZsWUpV+WDc9tGlZTIxUVOvyZpZ7JlYD/3x5RO5AzRRlUxaw4w3ruUjYDOD28dLJLChNB8
	 m+KFG4hdB5Nd7yiAaYwaZPXw9NYU9RpDCSqNHohK6XVCNLeo6U8OpJySwjFWq7Y5Iiu4R
	 /Q4TVTOd/ZWWzwKWQz+IWqsvUAb2n+eueQXdPj0CZ2pWI285F+NASJ2DCivarDujOtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315336;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=I4rU/eqDStyeS3GpWDXgZvNVyknpZ9/AmPg6Bjt4s+c=;
	b=hXk+SuO5h7CSAn5ZRAaOnu+GnXoCfu8AIOpIUKqJdElZC4ZyNyX6Q0fNZEOFozPJJFq0
	 v+ZEbhIXGrdo+BOrR93chAlf5Vq9eArEuWV4Z4teCm60s/ejQPWf5Turp8gcORmpjFOSy
	 1pEhVVb2SrPJcqat07FU6NdLGitx5h5XJh6t7Z/XT1i92PF2FNMEcytpM85NQKzWAOBAm
	 ldiQDWY+9LGKHPAt69iqbTIxF0CCu6nd3wIR4miivnPoM9u6YokZ8S+IyFyhN9ZOmr6ip
	 iMAZmo5PJPBdjaDkWAA2ljXPq5fCh/gCs7kK4Lhwt11qiW5EhuLBiwE0ZBNHyoVoDBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=gF13FUbD;
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDA2606A680
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 06:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADDA2606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=gF13FUbD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=I4rU/eqDStyeS3GpWDXgZvNVyknpZ9/AmPg6Bjt4s+c=; 
	b=gF13FUbDvVSIXnQL/VaPiCk6JZLIuLfx1i6SVCJu+7btLxmNlAkkUll20L6nBu/FP2NXHobUIbA
	CVf5oROz9wTIhXq5JUUvVkFtkkz6L0J0f6AWA20JAIAWStI/EIOI1Uf6GpcpgleWf/X2PcfzT01mx
	UOQAckwNjSDCwlQrEZym3SnPLellqEe00qoJxNWuQ7n4fFkBpSdUGQgdOULccpWLUWpce62wbkOLt
	kjEtDmyWIIkSplOItZtYykNVoaC0UZSaaDEd9VCk3RiagwmJtQnh351iIgu4Fn8yismDEmy5rjVBr
	RUntbt0v86z6KMV1NxgeFKdKmzclhO1k7F8w==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xdLoW-00000009MgB-1PUb;
	Tue, 15 Dec 2026 14:15:05 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Tue, 15 Dec 2026 14:15:04 +0800
Date: Tue, 15 Dec 2026 14:15:04 +0800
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
	"David S. Miller" <davem@davemloft.net>
Subject: [PATCH] rhashtable: Rip out unused null markers
Message-ID: <ayDa6MPH1bHBJ05h@gondor.apana.org.au>
References: <20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu>
 <20261122-bpf-rhtab-irqs-disabled-v2-2-207aedcc2215@columbia.edu>
 <axjtnx02H2-ZAZ_6@gondor.apana.org.au>
 <axkYSTrGDgppjQvU@gondor.apana.org.au>
 <axka6jsj0el_pMLF@gondor.apana.org.au>
 <179685458474.34864.12946282341720380272@noble.neil.brown.name>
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
In-Reply-To: <179685458474.34864.12946282341720380272@noble.neil.brown.name>

On Thu, Dec 10, 2026 at 09:16:24AM +1100, NeilBrown wrote:
>
> No objections.  Checking for actual users would need a bit of care but
> probably isn't too hard.

I was not able to locate any rhashtable users in mainline doing this
so let's try ripping this out:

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
 include/linux/rhashtable.h | 141 +++++++++++++++++++++++++++++++++------------------------------------------------------------------------------------------------------------
 lib/rhashtable.c           |  40 ++++++++--------------------------------
 lib/test_rhashtable.c      |  11 +++++------
 3 files changed, 46 insertions(+), 146 deletions(-)

diff --git a/include/linux/rhashtable.h b/include/linux/rhashtable.h
index 0db0b9c55650..b270405bbdd1 100644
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
@@ -86,29 +81,6 @@ struct bucket_table {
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
@@ -256,8 +228,6 @@ void rhashtable_destroy(struct rhashtable *ht);
 
 struct rhash_lock_head __rcu **rht_bucket_nested(
 	const struct bucket_table *tbl, unsigned int hash);
-struct rhash_lock_head __rcu **__rht_bucket_nested(
-	const struct bucket_table *tbl, unsigned int hash);
 struct rhash_lock_head __rcu **rht_bucket_nested_insert(
 	struct rhashtable *ht, struct bucket_table *tbl, unsigned int hash);
 
@@ -288,7 +258,7 @@ static inline struct rhash_lock_head __rcu *const *rht_bucket(
 static inline struct rhash_lock_head __rcu **rht_bucket_var(
 	struct bucket_table *tbl, unsigned int hash)
 {
-	return unlikely(tbl->nest) ? __rht_bucket_nested(tbl, hash) :
+	return unlikely(tbl->nest) ? rht_bucket_nested(tbl, hash) :
 				     &tbl->buckets[hash];
 }
 
@@ -301,8 +271,7 @@ static inline struct rhash_lock_head __rcu **rht_bucket_insert(
 
 /*
  * We lock a bucket by setting BIT(0) in the pointer - this is always
- * zero in real pointers.  The NULLS mark is never stored in the bucket,
- * rather we store NULL if the bucket is empty.
+ * zero in real pointers.
  * bit_spin_locks do not handle contention well, but the whole point
  * of the hashtable design is to achieve minimum per-bucket contention.
  * A nested hash table might not have a bucket pointer.  In that case
@@ -348,25 +317,9 @@ static inline void rht_unlock(struct bucket_table *tbl,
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
@@ -376,17 +329,10 @@ static __always_inline struct rhash_head *__rht_ptr(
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
@@ -394,22 +340,18 @@ static inline struct rhash_head *rht_ptr(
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
 
@@ -419,8 +361,6 @@ static inline void rht_assign_unlock(struct bucket_table *tbl,
 				     unsigned long flags)
 	__releases(__bitlock(0, bkt))
 {
-	if (rht_is_a_nulls(obj))
-		obj = NULL;
 	lock_map_release(&tbl->dep_map);
 	rcu_assign_pointer(*bkt, (void *)obj);
 	preempt_enable();
@@ -437,7 +377,7 @@ static inline void rht_assign_unlock(struct bucket_table *tbl,
  */
 #define rht_for_each_from(pos, head, tbl, hash) \
 	for (pos = head;			\
-	     !rht_is_a_nulls(pos);		\
+	     pos;				\
 	     pos = rht_dereference_bucket((pos)->next, tbl, hash))
 
 /**
@@ -461,7 +401,7 @@ static inline void rht_assign_unlock(struct bucket_table *tbl,
  */
 #define rht_for_each_entry_from(tpos, pos, head, tbl, hash, member)	\
 	for (pos = head;						\
-	     (!rht_is_a_nulls(pos)) && rht_entry(tpos, pos, member);	\
+	     pos && rht_entry(tpos, pos, member);			\
 	     pos = rht_dereference_bucket((pos)->next, tbl, hash))
 
 /**
@@ -481,7 +421,7 @@ static inline void rht_assign_unlock(struct bucket_table *tbl,
  * rht_for_each_entry_safe - safely iterate over hash chain of given type
  * @tpos:	the type * to use as a loop cursor.
  * @pos:	the &struct rhash_head to use as a loop cursor.
- * @_next:	the &struct rhash_head to use as next in loop cursor.
+ * @npos:	the &struct rhash_head to use as next in loop cursor.
  * @tbl:	the &struct bucket_table
  * @hash:	the hash value / bucket index
  * @member:	name of the &struct rhash_head within the hashable struct.
@@ -489,14 +429,12 @@ static inline void rht_assign_unlock(struct bucket_table *tbl,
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
@@ -512,8 +450,8 @@ static inline void rht_assign_unlock(struct bucket_table *tbl,
 #define rht_for_each_rcu_from(pos, head, tbl, hash)			\
 	for (({barrier(); }),						\
 	     pos = head;						\
-	     !rht_is_a_nulls(pos);					\
-	     pos = rcu_dereference_all(pos->next))
+	     pos;							\
+	     pos = rcu_dereference_all((pos)->next))
 
 /**
  * rht_for_each_rcu - iterate over rcu hash chain
@@ -528,8 +466,8 @@ static inline void rht_assign_unlock(struct bucket_table *tbl,
 #define rht_for_each_rcu(pos, tbl, hash)			\
 	for (({barrier(); }),					\
 	     pos = rht_ptr_rcu(rht_bucket(tbl, hash));		\
-	     !rht_is_a_nulls(pos);				\
-	     pos = rcu_dereference_all(pos->next))
+	     pos;						\
+	     pos = rcu_dereference_all((pos)->next))
 
 /**
  * rht_for_each_entry_rcu_from - iterated over rcu hash chain from given head
@@ -547,8 +485,8 @@ static inline void rht_assign_unlock(struct bucket_table *tbl,
 #define rht_for_each_entry_rcu_from(tpos, pos, head, tbl, hash, member) \
 	for (({barrier(); }),						    \
 	     pos = head;						    \
-	     (!rht_is_a_nulls(pos)) && rht_entry(tpos, pos, member);	    \
-	     pos = rht_dereference_bucket_rcu(pos->next, tbl, hash))
+	     pos && rht_entry(tpos, pos, member);	    		\
+	     pos = rht_dereference_bucket_rcu((pos)->next, tbl, hash))
 
 /**
  * rht_for_each_entry_rcu - iterate over rcu hash chain of given type
@@ -614,36 +552,27 @@ static __always_inline int rhashtable_compare(struct rhashtable_compare_arg *arg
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
@@ -673,8 +602,7 @@ static __always_inline void *rhashtable_lookup(
 	const struct rhashtable_params params)
 	__must_hold_shared(RCU)
 {
-	struct rhash_head *he = __rhashtable_lookup(ht, key, params,
-						    RHT_LOOKUP_NORMAL);
+	struct rhash_head *he = __rhashtable_lookup(ht, key, params);
 
 	return he ? rht_obj(ht, he) : NULL;
 }
@@ -684,8 +612,7 @@ static __always_inline void *rhashtable_lookup_likely(
 	const struct rhashtable_params params)
 	__must_hold_shared(RCU)
 {
-	struct rhash_head *he = __rhashtable_lookup(ht, key, params,
-						    RHT_LOOKUP_LIKELY);
+	struct rhash_head *he = __rhashtable_lookup(ht, key, params);
 
 	return likely(he) ? rht_obj(ht, he) : NULL;
 }
@@ -736,8 +663,7 @@ static __always_inline struct rhlist_head *rhltable_lookup(
 	const struct rhashtable_params params)
 	__must_hold_shared(RCU)
 {
-	struct rhash_head *he = __rhashtable_lookup(&hlt->ht, key, params,
-						    RHT_LOOKUP_NORMAL);
+	struct rhash_head *he = __rhashtable_lookup(&hlt->ht, key, params);
 
 	return he ? container_of(he, struct rhlist_head, rhead) : NULL;
 }
@@ -747,8 +673,7 @@ static __always_inline struct rhlist_head *rhltable_lookup_likely(
 	const struct rhashtable_params params)
 	__must_hold_shared(RCU)
 {
-	struct rhash_head *he = __rhashtable_lookup(&hlt->ht, key, params,
-						    RHT_LOOKUP_LIKELY);
+	struct rhash_head *he = __rhashtable_lookup(&hlt->ht, key, params);
 
 	return likely(he) ? container_of(he, struct rhlist_head, rhead) : NULL;
 }
diff --git a/lib/rhashtable.c b/lib/rhashtable.c
index 500c45cd1304..e35e0a270acd 100644
--- a/lib/rhashtable.c
+++ b/lib/rhashtable.c
@@ -134,7 +134,6 @@ static union nested_table *nested_table_alloc(struct rhashtable *ht,
 					      bool leaf)
 {
 	union nested_table *ntbl;
-	int i;
 
 	ntbl = rcu_dereference(*prev);
 	if (ntbl)
@@ -143,11 +142,6 @@ static union nested_table *nested_table_alloc(struct rhashtable *ht,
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
@@ -190,7 +184,6 @@ static struct bucket_table *bucket_table_alloc(struct rhashtable *ht,
 {
 	struct bucket_table *tbl = NULL;
 	size_t size;
-	int i;
 
 	tbl = alloc_hooks_tag(ht->alloc_tag,
 			kvmalloc_node_align_noprof(struct_size(tbl, buckets, nbuckets),
@@ -217,9 +210,6 @@ static struct bucket_table *bucket_table_alloc(struct rhashtable *ht,
 
 	tbl->hash_rnd = get_random_u32();
 
-	for (i = 0; i < nbuckets; i++)
-		INIT_RHT_NULLS_HEAD(tbl->buckets[i]);
-
 	return tbl;
 }
 
@@ -258,7 +248,7 @@ static int rhashtable_rehash_one(struct rhashtable *ht,
 		err = 0;
 		next = rht_dereference_bucket(entry->next, old_tbl, old_hash);
 
-		if (rht_is_a_nulls(next))
+		if (!next)
 			break;
 
 		pprev = &entry->next;
@@ -970,7 +960,7 @@ static void *__rhashtable_walk_find_next(struct rhashtable_iter *iter)
 		}
 
 next:
-		if (!rht_is_a_nulls(p)) {
+		if (p) {
 			iter->skip++;
 			iter->p = p;
 			iter->list = list;
@@ -1021,7 +1011,7 @@ void *rhashtable_walk_next(struct rhashtable_iter *iter)
 			p = rcu_dereference(p->next);
 			list = container_of(p, struct rhlist_head, rhead);
 		}
-		if (!rht_is_a_nulls(p)) {
+		if (p) {
 			iter->skip++;
 			iter->p = p;
 			iter->list = list;
@@ -1268,14 +1258,11 @@ void rhashtable_free_and_destroy(struct rhashtable *ht,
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
 
@@ -1294,7 +1281,7 @@ void rhashtable_destroy(struct rhashtable *ht)
 }
 EXPORT_SYMBOL_GPL(rhashtable_destroy);
 
-struct rhash_lock_head __rcu **__rht_bucket_nested(
+struct rhash_lock_head __rcu **rht_bucket_nested(
 	const struct bucket_table *tbl, unsigned int hash)
 {
 	const unsigned int shift = PAGE_SHIFT - ilog2(sizeof(void *));
@@ -1321,17 +1308,6 @@ struct rhash_lock_head __rcu **__rht_bucket_nested(
 	return &ntbl[subhash].bucket;
 
 }
-EXPORT_SYMBOL_GPL(__rht_bucket_nested);
-
-struct rhash_lock_head __rcu **rht_bucket_nested(
-	const struct bucket_table *tbl, unsigned int hash)
-{
-	static struct rhash_lock_head __rcu *rhnull;
-
-	if (!rhnull)
-		INIT_RHT_NULLS_HEAD(rhnull);
-	return __rht_bucket_nested(tbl, hash) ?: &rhnull;
-}
 EXPORT_SYMBOL_GPL(rht_bucket_nested);
 
 struct rhash_lock_head __rcu **rht_bucket_nested_insert(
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
