Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993743;
	b=xRQ+PLMplEVkh4qVuG7XZl+iTVahFu/59aRjdOaSNiLxKJm+EwF0CSX9d6zNp8TZpkAS
	 DzBnd83e3o1wpQnUPBii+M+L3uDQXf9VNZqiGCBfjVTOLr/uLFygJHq5vUoWBFTMo144D
	 rKJX9H0XPdCG+/KV9henGKgNgYl9Mb4tRTAAyXKj/xQSMwfW9bwxLfmrFvjiN+hpDTnKa
	 qK5tsla9/isTSYqAMuu+Fl8N4efxNzDV0r5KDXNojTpLTSsasTFDdfguZIej0LcmqITop
	 S9kfFM95m3bwnER7F2SvGlf8kcNddWV7Yjn3Zxck9tXLbYagZJMUGoKt3+MRT9JF2BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=euWSLomYopghEWEH8eC8Nmm5eumWR+bDGloFqPble6E=;
	b=mCEpJfNuvmf9jH2FJiVpfTi9Bnv4rR2h35HTfFQiMbEqkR43kGRpn+TlJr2K8PzqZsE4
	 kqjY7bZ7hIVx6zWwu+YBiCjOyeV1G/QiWbXDLMQLJZMALWQuvnSOnzkC7R5wVZFKRfwNI
	 lc090nD1QE9/x85dorunlTM4buGq6LjYw5q7F7aXX6CxrwPxovGXVjDSBOsxqq8TJJUcM
	 tqWc8kHTbteKOECGK0PKekzgK1hD3SxniJV6IpbjgEJChMO79G5y+T3XbG9DIaHNMyfTw
	 P/r/2UR0QLeyCeMHtDbCDNHqEiFvXufeECXcpbVWCntzTz//gzcxT2GXMFYWutcpTJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NY9Y98Zc;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08810606A33E
	for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 02:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08810606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NY9Y98Zc
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-56078cd1033so18450051cf.3
        for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 18:42:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797993742; x=1798598542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=euWSLomYopghEWEH8eC8Nmm5eumWR+bDGloFqPble6E=;
        b=NY9Y98ZcT1nS65ILe+NTF6Sd0tERzWXzF76LEI6VZZpIpwf/NE7doqdcJeHj9Lkv9z
         FQ0vvoqFqj6asPX37cwmP2ALNwhJJFK6bDpaw2atxSJeKn8x77Dzp+1Y/I9fn/dlQ11I
         E/SlfeREZxrnNGaB2uYeiWxLBtIpM9xlceGVUkvQ0XNBflmUeBQUAVoyCInAsvYEs3dI
         2ikVxZkokjPeSsaT2lmjLY54cU/8GvV4ty1gphl02CgMj7894rh0QPu1y7yMIJkWZ4UQ
         sm6IcKn1xt6nQdwZUgv/U//PtQDPb/xC1HWDBHgzctmURPoyxhJEOvFPzHPj0LJhOeVW
         59Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797993742; x=1798598542;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=euWSLomYopghEWEH8eC8Nmm5eumWR+bDGloFqPble6E=;
        b=xVZXjE5hOyWIgpmNA1X/DPGu65DlJx38S2Di852Fpl1AuVBgN51c/4G1s7AiqaS/XO
         RSJ04LMVrJvD4oFIA40vfm9Gw9WOkj/zBKwxgQiJWzpC6O4ZReL2TTQt238TisbjiuGW
         6QtKZTKUpIor5l7nVMyvXF2bsGuhBbDQufs6KvmcjybgeS2/6CL3gzRV5XlkAavd+mG2
         1ymg9OiJ/braFqnS67T30NdJxI+iJ5HQ0TDcHY81yIxng6UPO/6iW9HPCb9l8BhDPGgw
         d3xIqiJaiaP6kBoPDM7IW1MmkRTdMyGl4Niw9y6i41JaKF7NcWFBjrqNmbOjOZnpDfBN
         gG+Q==
X-Forwarded-Encrypted: i=1; AL+hErE8LoyNBZSYVLUb/Wji3MBCnmIT6g8R1Np0Bz0qVPmREOARSkVfPlM3B8r8UVx5aknv3CgV4gwmhaK6tog=@vger.kernel.org
X-Gm-Message-State: AB4q+uHX178qj6HNCNaHVsbNTOvQvPyqm+4LL+FmvGXGloYih1lXcbqK
	NS+2hp3zl6MXyw2TURZrpgSln2OopsymanYGJ0E7iwrR0745H9rtE9qB
X-Gm-Gg: AZFdTZflG2EpNPqI6I6U4bOUzwdGXjnAp5PCbX+jtlSaJjwYpgj9k38Q5x7xzyhWKi5
	K2zA4+gmL8b1GQHM5ABiIEHJYb8pgFzReSRo4bp8LeRC3eK/BYeEtDq9z0/c/Z7F2zTIzYD51bG
	1E/IYCrmkwW/QxTwATGySkNMPhFZpt0P1XX/p01SRufXxCKRBqDFqmvV4yNSjNnLVbCiSfyhv1C
	O1E87NakokxkacTwQ12+Imk4dJfgxssPiJdWx60VtJsoKcbS41yPTsmStdLBePBxCK5bB5NDbvM
	JrHuYnHTRcD+u3LlqmxZIXr2gvu6RfYzQE5FnBP6UzJELm3FnqOETtIGr87U+I5kG9Nlq7Svipz
	DlMsW3dkOaMqqAqPcQOB7xSKcpqyajJIqj7CXEUmhpvk8vdNRl7RN5ficUZaHYR007gLsvcUhh6
	Js15S/E3RaeyVpo+T6cDMho0janxxEmNfj1YfMGgCF5yZeFxMudpht7q99vQePcfe7mSoZPQAhH
	6KkCVFjAyu43W/uKBLvbeowdGvwv79K5geUlBbPU5NyKNDaTxWwEVdcZmJ6OCnuS8WyH3v/HzzJ
	qKs7ytBEz7wCaVEejC8mgI3132MLGaEO2XPeXzMFvPvj6mg0TeEJhiDu1lO7uV27tumnlsRBSsh
	jXlUgIYVK53zQabqxdb6thwnss9k=
X-Received: by 2002:ac8:598b:0:b0:560:7e79:4c62 with SMTP id d75a77b69052e-5608f3bc9bfmr76878221cf.3.1797993741799;
        Tue, 22 Dec 2026 18:42:21 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56088dd424fsm47327271cf.3.2026.12.22.18.42.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 18:42:21 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Thomas Graf <tgraf@suug.ch>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	linux-crypto@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] rhashtable: Serialize table publication with walker registration
Date: Wed, 23 Dec 2026 10:42:08 +0800
Message-Id: <20261223024208.87850-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

rhashtable_walk_enter() reads ht->tbl with rcu_dereference_protected()
under ht->lock.  The lock keeps the old table alive because the rehasher
must take it to invalidate walkers and queue the RCU callback.  However,
rhashtable_rehash_table() publishes the new table before taking the lock.

A walker that sees the new table in this window has no lock handoff
from the publisher.  On SMP Alpha it needs a data dependency barrier
between the load of ht->tbl and the load of walkers.next in list_add().
The barrier in spin_lock() precedes both loads.  The protected
dereference omits READ_ONCE() and hence its trailing mb() on Alpha.
Even if ht->tbl is loaded only once, list_add() can read a value of
walkers.next that predates INIT_LIST_HEAD() and use it to update
next->prev.

rhashtable_flush_and_free() also changes ht->tbl outside ht->lock,
first clearing it and then installing a new table.  Either change
can race with the plain load.  A compiler refetch could make the NULL
test and the saved table pointer disagree.

Take ht->lock before publishing the new table in both paths and
also hold it while clearing ht->tbl in the flush path.  This keeps
ht->tbl stable during registration and orders initialization of the
new table before a walker can register on it.  Keep the RCU stores
for lockless readers.

KCSAN reported the resize race during concurrent nf_tables set dumps
and resizes on x86-64; no list corruption was observed.  The flush
case was found by inspection.

Tested with KCSAN, lockdep, and PROVE_RCU using test_rhashtable,
concurrent nf_tables set resize/dump loops (which no longer trigger
the KCSAN report), and concurrent ipset hash:ip flush/list loops.

Fixes: c6ff5268293e ("rhashtable: Fix walker list corruption")
Fixes: 4a8e2951642b ("rhashtable: Add rhashtable_flush_and_free helper")
Cc: <stable@vger.kernel.org> # Rehash only if flush helper is absent
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
Changes in v2:
- Describe the missing data dependency barrier on SMP Alpha.
- Include the rhashtable_flush_and_free() fixes in the same patch
  now that commit 4a8e2951642b is in mainline.

v1: https://lore.kernel.org/r/20261218023826.81764-1-fanjingbo1@gmail.com/

 lib/rhashtable.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/lib/rhashtable.c b/lib/rhashtable.c
index 7b33dd046..89a2fe9f0 100644
--- a/lib/rhashtable.c
+++ b/lib/rhashtable.c
@@ -346,10 +346,10 @@ static int rhashtable_rehash_table(struct rhashtable *ht)
 		cond_resched();
 	}
 
-	/* Publish the new table pointer. */
-	rcu_assign_pointer(ht->tbl, new_tbl);
-
 	spin_lock(&ht->lock);
+
+	/* Serialize publication with rhashtable_walk_enter(). */
+	rcu_assign_pointer(ht->tbl, new_tbl);
 	old_tbl->dying = true;
 
 	list_for_each_entry(walker, &old_tbl->walkers, list)
@@ -1405,7 +1405,9 @@ void rhashtable_flush_and_free(struct rhashtable *ht,
 
 	mutex_lock(&ht->mutex);
 	old_tbl = rht_dereference(ht->tbl, ht);
+	spin_lock(&ht->lock);
 	RCU_INIT_POINTER(ht->tbl, NULL);
+	spin_unlock(&ht->lock);
 	mutex_unlock(&ht->mutex);
 
 	/* Wait for insertions/removals on the old ht->tbl to complete. */
@@ -1417,12 +1419,13 @@ void rhashtable_flush_and_free(struct rhashtable *ht,
 
 	atomic_set(&ht->nelems, 0);
 
+	tbl = old_tbl;
+	spin_lock(&ht->lock);
+
 	/* No need for mutex as rehashes have all stopped. */
 	rcu_assign_pointer(ht->tbl, new_tbl);
 
 	/* Detach walkers from the old hash table. */
-	tbl = old_tbl;
-	spin_lock(&ht->lock);
 	do {
 		tbl->dying = true;
 		list_for_each_entry(walker, &tbl->walkers, list) {

base-commit: e51ed5144bffe60cda785c4f4cf1538450211eda
-- 
2.53.0

