Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.181.231.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316622;
	b=2D2zmEIhgEtVRg9M7/st/X4tgrrLisknvyvu6kOKYewyqcRqSBKQbXwUbEZvtyZd4b/U
	 t/mEClnVhKPA4UoObr/k3Kr53ZBiXJv4Ae3VDhGhFca1nD/++QJZpkIcKn/T8H1A16mFi
	 wPPsWyxUUIV8W7f0AU8Biy0iHzTisR9qhoEVWanN7UcFeAZ66OJm4aXMSX7sVgLG3rxl9
	 00cBwWRsRn2EjQmkQISOq9OB/XJgVtsJrOr22ylnlgAVF0wr6TRXcrLsxTNVSbOG41W7M
	 7kfTPQEZsD8ftxnFXAgas/8x7iRfdnEb+pQfmfEy72v+tjtwbugIJHbVrpbCz3kZzjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316622;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=hGVXwystkpsWM8Tm1zXcSNcM/0QWJP5HirMvmdPfxf0=;
	b=gpLREiQuDO2lnxGsDcO7AOHfRXY61jtLSaWUdmOnhxlTapszZLMzp1AKKb/8WtLzn1j0
	 ziy9CGYKLYHXYFtYUHmBMq0Y4BlY5XqSmtZjASjY1+dICf4AwGCqDO8pyjaaX3vmbWk5k
	 L2TCrGAGb6l9GQQ0SjCWPPiQx1RODx0WsIH7VyKPuKq8ii+6EACJI1kNVjA9A+/oM7cCx
	 DDSHqo5OZcx/KcE+9OYzOrF0BodEGpjLZprQeQA+X3bM20efrUsvl7oRQDcPJ8lmPnj6w
	 FDo5RAFJtkQXSkoeOT1PC8GDGjQQjY/76oXor5huI3PBfMap5qsVSXQ0o9vfuYYu5vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gondor.apana.org.au;
	spf=pass smtp.mailfrom=gondor.apana.org.au;
	dkim=pass header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b="En1+/9Hc";
	arc=none smtp.remote-ip=180.181.231.80
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640B8606A31D
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 06:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 640B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gondor.apana.org.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=En1+/9Hc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=hGVXwystkpsWM8Tm1zXcSNcM/0QWJP5HirMvmdPfxf0=; 
	b=En1+/9HcEDKtNjtLwVUmsIPWdY8O8Q+PGI/vCYWDoyxHlrwIZvrmUTr3lz1GFjaXUQfjURbYof4
	br8dM+JyQyrvodYGyqcBA4xmkpCIg2oeEEh2yzLVo8w7MJ/0Zdsqayz8um/3RApZLeMHZqCrK9laM
	XarW+StuekTyizEbmoAaz2DJOM/xahcTypfZdgnkUDFY80ad3duE7Y/jq47yP1QbJqsfr8CDVx2MF
	9fKbPBg/fylmxzo0R2I/vvXkpt240FDXBOayTDWCBQ6lyel5IlAMcGvNgq8s0YuVPIK0Tpv9xPATn
	b1a1ev0l18T5iBWSpldgarNO0+idzK81yP8w==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xdM9Y-00000009MxP-2Ilg;
	Tue, 15 Dec 2026 14:36:49 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Tue, 15 Dec 2026 14:36:48 +0800
Date: Tue, 15 Dec 2026 14:36:48 +0800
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
Subject: [v2 PATCH] rhashtable: Rip out unused null markers
Message-ID: <ayDgAKDznx-wGogi@gondor.apana.org.au>
References: <20261122-bpf-rhtab-irqs-disabled-v2-0-207aedcc2215@columbia.edu>
 <20261122-bpf-rhtab-irqs-disabled-v2-2-207aedcc2215@columbia.edu>
 <axjtnx02H2-ZAZ_6@gondor.apana.org.au>
 <axkYSTrGDgppjQvU@gondor.apana.org.au>
 <axka6jsj0el_pMLF@gondor.apana.org.au>
 <179685458474.34864.12946282341720380272@noble.neil.brown.name>
 <ayDa6MPH1bHBJ05h@gondor.apana.org.au>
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
In-Reply-To: <ayDa6MPH1bHBJ05h@gondor.apana.org.au>

v2 is rebased on top of linux-next.
 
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
 include/linux/rhashtable.h | 141 +++++++++++----------------------------------
 lib/rhashtable.c           |  40 +++----------
 lib/test_rhashtable.c      |  11 ++--
 3 files changed, 46 insertions(+), 146 deletions(-)

diff --git a/include/linux/rhashtable.h b/include/linux/rhashtable.h
index d3bd1b32286a..47a55d98a5b1 100644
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
@@ -262,8 +234,6 @@ void rhashtable_flush_and_free(struct rhashtable *ht,
 
 struct rhash_lock_head __rcu **rht_bucket_nested(
 	const struct bucket_table *tbl, unsigned int hash);
-struct rhash_lock_head __rcu **__rht_bucket_nested(
-	const struct bucket_table *tbl, unsigned int hash);
 struct rhash_lock_head __rcu **rht_bucket_nested_insert(
 	struct rhashtable *ht, struct bucket_table *tbl, unsigned int hash);
 
@@ -294,7 +264,7 @@ static inline struct rhash_lock_head __rcu *const *rht_bucket(
 static inline struct rhash_lock_head __rcu **rht_bucket_var(
 	struct bucket_table *tbl, unsigned int hash)
 {
-	return unlikely(tbl->nest) ? __rht_bucket_nested(tbl, hash) :
+	return unlikely(tbl->nest) ? rht_bucket_nested(tbl, hash) :
 				     &tbl->buckets[hash];
 }
 
@@ -307,8 +277,7 @@ static inline struct rhash_lock_head __rcu **rht_bucket_insert(
 
 /*
  * We lock a bucket by setting BIT(0) in the pointer - this is always
- * zero in real pointers.  The NULLS mark is never stored in the bucket,
- * rather we store NULL if the bucket is empty.
+ * zero in real pointers.
  * bit_spin_locks do not handle contention well, but the whole point
  * of the hashtable design is to achieve minimum per-bucket contention.
  * A nested hash table might not have a bucket pointer.  In that case
@@ -354,25 +323,9 @@ static inline void rht_unlock(struct bucket_table *tbl,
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
@@ -382,17 +335,10 @@ static __always_inline struct rhash_head *__rht_ptr(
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
@@ -400,22 +346,18 @@ static inline struct rhash_head *rht_ptr(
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
 
@@ -425,8 +367,6 @@ static inline void rht_assign_unlock(struct bucket_table *tbl,
 				     unsigned long flags)
 	__releases(__bitlock(0, bkt))
 {
-	if (rht_is_a_nulls(obj))
-		obj = NULL;
 	lock_map_release(&tbl->dep_map);
 	rcu_assign_pointer(*bkt, (void *)obj);
 	preempt_enable();
@@ -443,7 +383,7 @@ static inline void rht_assign_unlock(struct bucket_table *tbl,
  */
 #define rht_for_each_from(pos, head, tbl, hash) \
 	for (pos = head;			\
-	     !rht_is_a_nulls(pos);		\
+	     pos;				\
 	     pos = rht_dereference_bucket((pos)->next, tbl, hash))
 
 /**
@@ -467,7 +407,7 @@ static inline void rht_assign_unlock(struct bucket_table *tbl,
  */
 #define rht_for_each_entry_from(tpos, pos, head, tbl, hash, member)	\
 	for (pos = head;						\
-	     (!rht_is_a_nulls(pos)) && rht_entry(tpos, pos, member);	\
+	     pos && rht_entry(tpos, pos, member);			\
 	     pos = rht_dereference_bucket((pos)->next, tbl, hash))
 
 /**
@@ -487,7 +427,7 @@ static inline void rht_assign_unlock(struct bucket_table *tbl,
  * rht_for_each_entry_safe - safely iterate over hash chain of given type
  * @tpos:	the type * to use as a loop cursor.
  * @pos:	the &struct rhash_head to use as a loop cursor.
- * @_next:	the &struct rhash_head to use as next in loop cursor.
+ * @npos:	the &struct rhash_head to use as next in loop cursor.
  * @tbl:	the &struct bucket_table
  * @hash:	the hash value / bucket index
  * @member:	name of the &struct rhash_head within the hashable struct.
@@ -495,14 +435,12 @@ static inline void rht_assign_unlock(struct bucket_table *tbl,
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
@@ -518,8 +456,8 @@ static inline void rht_assign_unlock(struct bucket_table *tbl,
 #define rht_for_each_rcu_from(pos, head, tbl, hash)			\
 	for (({barrier(); }),						\
 	     pos = head;						\
-	     !rht_is_a_nulls(pos);					\
-	     pos = rcu_dereference_all(pos->next))
+	     pos;							\
+	     pos = rcu_dereference_all((pos)->next))
 
 /**
  * rht_for_each_rcu - iterate over rcu hash chain
@@ -534,8 +472,8 @@ static inline void rht_assign_unlock(struct bucket_table *tbl,
 #define rht_for_each_rcu(pos, tbl, hash)			\
 	for (({barrier(); }),					\
 	     pos = rht_ptr_rcu(rht_bucket(tbl, hash));		\
-	     !rht_is_a_nulls(pos);				\
-	     pos = rcu_dereference_all(pos->next))
+	     pos;						\
+	     pos = rcu_dereference_all((pos)->next))
 
 /**
  * rht_for_each_entry_rcu_from - iterated over rcu hash chain from given head
@@ -553,8 +491,8 @@ static inline void rht_assign_unlock(struct bucket_table *tbl,
 #define rht_for_each_entry_rcu_from(tpos, pos, head, tbl, hash, member) \
 	for (({barrier(); }),						    \
 	     pos = head;						    \
-	     (!rht_is_a_nulls(pos)) && rht_entry(tpos, pos, member);	    \
-	     pos = rht_dereference_bucket_rcu(pos->next, tbl, hash))
+	     pos && rht_entry(tpos, pos, member);	    		\
+	     pos = rht_dereference_bucket_rcu((pos)->next, tbl, hash))
 
 /**
  * rht_for_each_entry_rcu - iterate over rcu hash chain of given type
@@ -620,39 +558,30 @@ static __always_inline int rhashtable_compare(struct rhashtable_compare_arg *arg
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
@@ -683,8 +612,7 @@ static __always_inline void *rhashtable_lookup(
 	const struct rhashtable_params params)
 	__must_hold_shared(RCU)
 {
-	struct rhash_head *he = __rhashtable_lookup(ht, key, params,
-						    RHT_LOOKUP_NORMAL);
+	struct rhash_head *he = __rhashtable_lookup(ht, key, params);
 
 	return he ? rht_obj(ht, he) : NULL;
 }
@@ -694,8 +622,7 @@ static __always_inline void *rhashtable_lookup_likely(
 	const struct rhashtable_params params)
 	__must_hold_shared(RCU)
 {
-	struct rhash_head *he = __rhashtable_lookup(ht, key, params,
-						    RHT_LOOKUP_LIKELY);
+	struct rhash_head *he = __rhashtable_lookup(ht, key, params);
 
 	return likely(he) ? rht_obj(ht, he) : NULL;
 }
@@ -746,8 +673,7 @@ static __always_inline struct rhlist_head *rhltable_lookup(
 	const struct rhashtable_params params)
 	__must_hold_shared(RCU)
 {
-	struct rhash_head *he = __rhashtable_lookup(&hlt->ht, key, params,
-						    RHT_LOOKUP_NORMAL);
+	struct rhash_head *he = __rhashtable_lookup(&hlt->ht, key, params);
 
 	return he ? container_of(he, struct rhlist_head, rhead) : NULL;
 }
@@ -757,8 +683,7 @@ static __always_inline struct rhlist_head *rhltable_lookup_likely(
 	const struct rhashtable_params params)
 	__must_hold_shared(RCU)
 {
-	struct rhash_head *he = __rhashtable_lookup(&hlt->ht, key, params,
-						    RHT_LOOKUP_LIKELY);
+	struct rhash_head *he = __rhashtable_lookup(&hlt->ht, key, params);
 
 	return likely(he) ? container_of(he, struct rhlist_head, rhead) : NULL;
 }
diff --git a/lib/rhashtable.c b/lib/rhashtable.c
index 7b33dd046f67..27f3922bb0d0 100644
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
@@ -979,7 +969,7 @@ static void *__rhashtable_walk_find_next(struct rhashtable_iter *iter)
 		}
 
 next:
-		if (!rht_is_a_nulls(p)) {
+		if (p) {
 			iter->skip++;
 			iter->p = p;
 			iter->list = list;
@@ -1030,7 +1020,7 @@ void *rhashtable_walk_next(struct rhashtable_iter *iter)
 			p = rcu_dereference(p->next);
 			list = container_of(p, struct rhlist_head, rhead);
 		}
-		if (!rht_is_a_nulls(p)) {
+		if (p) {
 			iter->skip++;
 			iter->p = p;
 			iter->list = list;
@@ -1244,14 +1234,11 @@ static void rhashtable_free(struct rhashtable *ht, struct bucket_table *tbl,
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
 
@@ -1300,7 +1287,7 @@ void rhashtable_destroy(struct rhashtable *ht)
 }
 EXPORT_SYMBOL_GPL(rhashtable_destroy);
 
-struct rhash_lock_head __rcu **__rht_bucket_nested(
+struct rhash_lock_head __rcu **rht_bucket_nested(
 	const struct bucket_table *tbl, unsigned int hash)
 {
 	const unsigned int shift = PAGE_SHIFT - ilog2(sizeof(void *));
@@ -1327,17 +1314,6 @@ struct rhash_lock_head __rcu **__rht_bucket_nested(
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
