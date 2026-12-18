Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561519;
	b=MchCzym3Tf8laR/TduELRs2uIHJ4nEDvTKTqnWVxgo4tXKgCmLCBs45Qf8fx1Qv8I2H5
	 5s/5iNmiWgf/ZaqLPi8ve2BZfyrMN79CPkeVeDNhPxcNvfAXiBrLnQgXu19xR9aINWGjT
	 JY1W+WWh1oPxfYirfGBc2/Vs36s4tPlszOu4qLdsMbRr4goUrMC4gBfQWnznQ81ea0kg1
	 1zsr4/ZP5CrP39mb9rZweDRmlxXabKFyTfLS20fFeVLzK5pGWTaPvVdiUvQkVz7NBWWpS
	 H0G6576zb689HmbKoxbBaXNzGDFW2LbNWR/gvSAmWy7tKuH1NzsnelDwBJz+GnWeNzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IsEmaSVDVQ7d3PcTYuFIeYXrKMkLD38L8Bq7HnbbG/E=;
	b=0VjzHlNRxWSXnNR8JLWnXHBPC3Vj3pc1jps75y/5BL8OLgd7ekliPc0aCQCVbR27I2GY
	 LHszgmw2v0so31QPQ8QQ39cGmQrRIl3U5jvUlveuj6UTK20JMM31UiGZEr/wCJrifMsUD
	 sZxhSmx3ZvVinGtnKbjx3S0QUtVnSAi0vkw1YP1JcIs4I3XGBWvVesOi7/Kjz3w0ENQc4
	 9f1qIBysvRRR73seFPi/CTqM/y5Vzc4exA4KZNL8ND2DPF1S2j1Q8KpMCJGPJOWpygfDV
	 WQ1DYtCRLO5Av9Fow/V0a1Ss8i0KXZWjFSxIuY6ofQTKrnQ283dpkRD7XC+KBGFO8LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0K6L6yfL;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27408606A336
	for <linux-crypto@vger.kernel.org>; Fri, 18 Dec 2026 02:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27408606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0K6L6yfL
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9243cfe7ea3so12449136d6.1
        for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 18:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797561518; x=1798166318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IsEmaSVDVQ7d3PcTYuFIeYXrKMkLD38L8Bq7HnbbG/E=;
        b=0K6L6yfLPwHUT0oUwFy9fmSpo7IEsL0XL1usrIeQlWiAiVVBnPMy7VE3D0/bUuc5UJ
         20W5wLyRVitY4Cb2xGoGglKY3E6F4BK7aYq22nFBasHg9hBc/e9W2gJO0gteBuVnm3J8
         sPtBz6zv9Rg8tIgRFULAppLU02V0tEhJOgIG3SmiiicwDFcNgwl2Wl8Ae8UagC+Wx+nu
         6bkzUSoPnOmv+ZICioZuUHUfY3bTwGIgr6P+M+yWQb9q6aTCvVOG8W5mV1HRsU6iLBI1
         9YUaml1uM/rbd5ZGuh0y0mzLnStjZf7Rh9A0Yrbej0yCOvEXAUwy9M/FMyJkQZVtPHQF
         Asrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797561518; x=1798166318;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsEmaSVDVQ7d3PcTYuFIeYXrKMkLD38L8Bq7HnbbG/E=;
        b=sdxsF+fJbT8xv42Jd3O6XBlemOzFNloXXSR3J1Mec+0IESnobrBUNHTmUuzYgHJmEY
         Ru7vcBhuqC6uKeVXe1wcAPBq0hQWXjaOPE8S2Up87v+wBOb+Zas8gbNlIJnOGKu7Hpwd
         qCUURsPYWetIEtwsnWHkbCETHmd/p0awGCm0zaIMazie0yfhzlVK5AX7tkvC9zmPsqfH
         35aUmZPVhKMMdxEk8Tjylf67i5rj+w+sWwkmaHq+SR4puKWyFSWPyy+oKGyQ4/ZOVCOt
         VHIjSI7HmbiZFq4aVWMTXeMY3+nHZYnyQuSztahx3Lo4daAIStcWuYA9p86ElorvNk3S
         j6Uw==
X-Forwarded-Encrypted: i=1; AL+hErHLfZqADCmk3Iz8/2GDXU6lo5KA9yNaWnwvp0zJc4nz3zuoENuz4UlS7CSQwuY4dtn5wkyBo2VZ4gvAahA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHDdex6gnzUjxnn6flJgqWiLEylA5JTiDmwIxtFzAxTT1z5CAp
	zHZUO8szTjsPDXwF9sJr9nhZU8vP9PTClB7mSAMYWjZ65O/pe3jJ6529ZxowkKFR/1l/KA==
X-Gm-Gg: AZFdTZfUAMXgkykFkQFkCM0sGHQYdqXhbnFsACgFOBV6vSAxs1URtDQxT1uxDaVP5H3
	xTW7f/ak0+aANtIj9dpls2sEwptrCC+JQ+c/Groorh8Jlu21gujKPyQ9Tzj+OzhDdE4CvZCKMAw
	GCc6j8Vm8GFu0Vy78Jfi43datfdM3GFunKHcDbxi1gAPgbHmiDyhki7U5rfxghfAdrtAP3Ne9St
	gTQ6oD3tD8LDCK0ZLRleZQLBhoZamh6g7+TAuUvJnLyerTtAoMNqsIYS9+W0gFDYmDvjNvxzu9u
	hjNBtXXpT28GpDk5doLm1G9/IjGsl8NcGWkD5SqQOF7C+Zl07kpV7OXkEUl5K7WzxmngY85dZAT
	G4dUZyUrnNy4NNFlFrpEM7aSmGYtF9BjFv2wdwes0zQHzoKNTXCui8WuE+u3zaKKlAX5OUWLDx9
	yan2owI2l8cN6AhF83QzwMcKOaUzRK2BI2KR1oVo+rGZVrhDhxUSD2ckTENrBN+QiomsvSlpmTM
	Gq5lRcL8kfXscW6VJsowaI2wKs5CRRODv9hOkl6cgKEB/sdBCzS9oGzde3ygeYhwFWpIiekCBA3
	nPdOt6evx1nTU2N8Dqny9jWoBJuEiACFo+zMt4FVV2C9jcbDjMFcFc+jnwX5wzST2PItfjLzYsC
	L2Mb61qMddMyI11JFbVIJSiAB6gg=
X-Received: by 2002:a05:6214:5183:b0:91c:6d30:7c2c with SMTP id 6a1803df08f44-924533a5a08mr81983896d6.52.1797561517911;
        Thu, 17 Dec 2026 18:38:37 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa368sm60176526d6.17.2026.12.17.18.38.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 18:38:37 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Thomas Graf <tgraf@suug.ch>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	linux-crypto@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rhashtable: Serialize table publication with walker registration
Date: Fri, 18 Dec 2026 10:38:26 +0800
Message-Id: <20261218023826.81764-1-fanjingbo1@gmail.com>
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

KCSAN reported a data race between rhashtable_walk_enter() and
rht_deferred_worker() while dumping an nf_tables set during a resize:

  BUG: KCSAN: data-race in rhashtable_walk_enter / rht_deferred_worker
  write (marked) to 0xffff888006df14f0 of 8 bytes by task 11 on cpu 0:
   rht_deferred_worker+0x1289/0x1860
  read to 0xffff888006df14f0 of 8 bytes by task 64 on cpu 3:
   rhashtable_walk_enter+0xa7/0x1b0
   nft_rhash_walk+0x152/0x630
   nf_tables_dump_set+0x7fe/0xbe0

rhashtable_walk_enter() reads ht->tbl using rcu_dereference_protected()
under ht->lock and adds the walker to the selected table's walker list.

However, rhashtable_rehash_table() publishes the new table before
acquiring ht->lock. This allows the pointer load in
rhashtable_walk_enter() to race with publication of the new table.

Move the publication into the existing ht->lock critical section that
invalidates walkers on the old table and queues its RCU callback. This
keeps ht->tbl stable while rhashtable_walk_enter() registers a walker,
while preserving RCU publication for lockless readers.

Tested in a 4-vCPU QEMU/KVM guest with KCSAN enabled:
CONFIG_TEST_RHASHTABLE (4 concurrent threads) passed, and 3/3 isolated
runs of 1,200 nf_tables set resize cycles with concurrent dumps (~173k
dumps total) triggered 0 rhashtable KCSAN reports (vs. 4/4 baseline
runs reproducing the race).

Fixes: c6ff5268293e ("rhashtable: Fix walker list corruption")
Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
Note for net-next: netdev/net-next additionally sets old_tbl->dying = true
under ht->lock. When merging, keep that assignment immediately after the
new table publication inside the critical section.

The new rhashtable_flush_and_free() helper in net-next (4a8e2951642b) has
two similar publications outside ht->lock that will be addressed in a
separate net-next follow-up patch.

 lib/rhashtable.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/rhashtable.c b/lib/rhashtable.c
index 500c45cd1..0713c6c67 100644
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
 	list_for_each_entry(walker, &old_tbl->walkers, list)
 		walker->tbl = NULL;
 
-- 
2.53.0

