Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370560;
	b=pvjU0Lp2q2Mcsp20aBOjsohs6dFXEWt8qtsi0vY9Tb+CQmhWOtZJG4fBMddQgnrL6Bfi
	 s1faGKs2EGcmbCd6vbN2Q/2P6fxOwgfnw8YT4DAgRQuW3t9iCXvC2LF3HRUwZxOstg9dS
	 HJ1hivgz+qmaowrvmOWVPPITmCYuhVbl1rcIDZSWTZqDQHClM4yYVmsc0lNZcSeMitr3J
	 3m5H1Uo/uCKmhGPnhn0VIMF9fO+iZPPfTchuL2GpOgi37M7lcPmpcyyt5BmiJciOU4DIS
	 0lZxu+DxA3TvGJgTEhFhSKMhVyjSDbCynRZ1gJRRa7dBZH+ouzNSvIEZ+j0EYzuRDyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IPMikSrO54mUqEseiMEyJvr30hgvz/VSdxGii7hP2Eg=;
	b=SmGB1o9NJ0+KwQrpi52Iu0dZyYd4WDBjpwYGwiLAozyrv4hKeV/C197tzyphIMfkHyiD
	 akMQ7j9xqzZtpgn5j7WiKsyPAZ/+ESO87RX9eEFFtxHu+85iUBBOZTiAMdxCQHz+925YB
	 t0jygZCXlvE/ZE5wACowkxGaeCA6x7Apdz9Qd/kJNhqnMdDDNNrwBZw5j5L56kK6C2LiZ
	 k7vXZM891dEfB3KI3GTT96aLBNa85LhLU3cRHAHWalRhpurAxrEh86OBGmsgUCr8wz4Y2
	 SLUm6bEHbabn2VZqecYsg5c20cQdnPbBLcRAtLmysDbUEtwWYQ5mTJR2sFYI47pvUXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YmA9Oukx;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE07606A323
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 11:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DE07606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YmA9Oukx
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a3c08d6928so4746726c88.0
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 03:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370559; x=1798975359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IPMikSrO54mUqEseiMEyJvr30hgvz/VSdxGii7hP2Eg=;
        b=YmA9OukxoPRRiB8H/alOdkx6NYn45VjMF8x5NWS6hz31XVpCy6vnhnyxq+z7ZjMBKl
         rEcGF0me46qf0uU8MNyGqAT0OUflfzO+H/TZLHU5Pm/85i2/NHBjcDAW0GN0yb8snnwa
         M3Lm1f+GnQD6t06Srk/rgZqygPkB+4Ly4WtfyjXL+BIPX5dKcbgM544M2Scw7ageh8CX
         eD+SIvFebWkpFmjXKf+4UswDGNO+VGXeVzQxogUo7As/r4Ueq3m3goDhZyrD0pTpRdmC
         Bm0ogykCiern2kU7PnLfVUVa/bfCqBZHQulB9ABuspDEmJRyljC9ZwBgZkSb8WgK9Swk
         Ad+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370559; x=1798975359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IPMikSrO54mUqEseiMEyJvr30hgvz/VSdxGii7hP2Eg=;
        b=Zc6LtAtJPxzxf0l5XiowE6qQcccw9byVc+DyUlTaalYNSPEm9TMcLvdvzk8uLGG4ni
         wWRz5qy9M5B+sNaAUvjnc2PAeSkbSuPz47WHf7lGkVEP172fWEU4WR9SOq2LKLToEaWz
         hwsEz1almSoy1K7FgMarYFMohtvVbaW7wq2t+5XSQQo3+vu2ikOOAAPdpTV9dKS9cweF
         b1gOSQp6G59sj9mEDOlnOm09aAOZAzZ7rnNSoPIQ3Ay67EiKUKwCjtcuwZX/OpK0hakL
         iKFo94KCswvp1AF8tMf2sBQ+npJgAvsDpOkMCwj3/HOK/1wEsCklKSypRBvwjJ9qVHOQ
         aa1A==
X-Forwarded-Encrypted: i=1; AL+hErFX8o3v8G8zkGIzYcsTaYPP7lUrIIUbI1XdNTVDMOV67rcQal/SET47MY1tLZ5sJlUEKlYWR+rQ+U6z+vM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEBwLZ6D8ntF31VV6FhQBs+atDF+9nwDpid4lmMrBcsaFt1b04
	J5xHu2GuwEPdAon0t4CUr8DW3tBpQa4FobBTiZL5yVuojtDQZalDKsdA
X-Gm-Gg: AZFdTZdkZJOLv9t5WZGLHWVqDfirEOWvZlf3fDxqqdCOsNEoBPuqYUx7rX/fO5AfGP6
	UeVlCQ65ZGua8MQMYf2pd4xf3ByvxEnmqHrt5lG0YLcoJflrMeIKdkWcd7PwXvwvK4cljRv6cDF
	4up2ApA96yVo3ZRH8ViRZ4cN94K10psbOupDNQ3f4QBq8Meb2UC4YThryjDY9h8lFdMPQ/QpDfY
	8bolbgqwOQmfgptFCiZL/V+lWGiw9Zjr15ZWu1SqWJ3MXiAgkD/9svcY1dFPKldcpCbJIYJ8JHA
	u797AiFs+p36+BIUOj787dhHl52HlWNuDMqxD5FUapW2wte/d83l8gQ4IrJNWOGQnH0JmLqTlgx
	f+v0BwtIBSdbPBFRAM8uMZyHiIUxTe9xK4LMKaeKd1/XcCrvYgX1sSmLLq7HU/YBrlnPA16ZmBr
	HFqTiQ+yvUhhox1uGXYbl4XU+xxjgAtgr+8/oVEfd/IEnzDlufUzKQSzsHjmJa7zcBtiDk8ffE6
	4B1vJeiBZMXG0T11pt5tSrz2PJwp34QTpqWjmqqZBlYz+Oo4uSIA6EOaRWUCjr7Egc5d6SyL52z
	uktkoIZqLlkDJQCOy9BPU2Yg40rmG3wCfSMeeNDSSFoWKRNaA6kw2Amo9RJy8cQ=
X-Received: by 2002:a05:701a:cbd6:10b0:1b8:fd6c:9cf1 with SMTP id a92af1059eb24-1c9b5bfb285mr14470080c88.6.1798370559333;
        Sun, 27 Dec 2026 03:22:39 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:38 -0800 (PST)
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
To: hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	kanchanapsridhar2026@gmail.com,
	linux-kernel@vger.kernel.org
Cc: rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org,
	baohua@kernel.org
Subject: [PATCH v9 01/10] mm: zswap: Iterate over all NUMA nodes in shrink_memcg()
Date: Sun, 27 Dec 2026 03:22:16 -0800
Message-Id: <20261227112225.32140-2-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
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

As noted by Sashiko in [1], shrink_memcg() currently scans only
N_NORMAL_MEMORY nodes. This can cause the zswap_list_lru elements
belonging to other nodes (e.g. ZONE_MOVABLE-only or offlined nodes) to
be skipped. This diminishes the effectiveness of the zswap shrinker from
alleviating memory pressure on the memcg.

Implementing the fix Sashiko suggests in [1], by iterating over all NUMA
nodes in shrink_memcg().

[1]: https://sashiko.dev/#/patchset/20261208063714.20814-1-kanchanapsridhar2026@gmail.com?part=5

Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index cbaf928f869a..43146c997299 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1424,7 +1424,7 @@ static int shrink_memcg(struct mem_cgroup *memcg)
 		return -ENOENT;
 
 	blk_start_plug(&plug);
-	for_each_node_state(nid, N_NORMAL_MEMORY) {
+	for_each_node(nid) {
 		unsigned long nr_to_walk = SWAP_CLUSTER_MAX;
 
 		shrunk += list_lru_walk_one(&zswap_list_lru, nid, memcg,
-- 
2.39.5

