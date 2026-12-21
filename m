Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835367;
	b=vyoklUKmd+tAsOtelebERkUtfTzFGOd/APIJdJFrC7HymnWanpcSxeV93JPAxpgyDOoo
	 cl4K5uNbKcYDXQiWzgASrU/9fGiSY/Xu4QJAUunkKEN018LVLfJlaMfaeFn9Xt18BCSci
	 TxN2vdzDBx/7ctuGqJK2tTeOubMAeAwLgYv/PkZFqcnmX9LL0+Oka7nKjF061lD2iu2Yr
	 TXAWB6WfcOUqAvWgi8++UfSkOqEaA+82iSHea2MnjiSfFDIRuNNVjHRoAVmNnuanbFIZM
	 kbLyo2cvN7v+KNXuFDIWNmW0Gaf7lCapQhU+EOL+YZck+jWBLpE9oq1MTY4VJPXF/xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IPMikSrO54mUqEseiMEyJvr30hgvz/VSdxGii7hP2Eg=;
	b=zGPuA209lLLR7MJ5V6j7yOsW/UjhN6wDLGJLqHniQ+CDKaCfuw7KISaGzNK9hiIV/Dov
	 zShC2fvSviyCZjr38SXz6yyFTMiFzAKX4IGoeL5JZah1UQOmZFOBhZXqabUXh4DrgommL
	 yzzsKm6k6y5Vu9FUImcJVX87uxHovccD/mvzZuFzzdyMqMLkUxs9zeXvNrczyIOaAqN/u
	 IIBV2QCszTr/wbUew9KGbfJgelgNevPqwEdFJytdghYwfJpxQv2AhRXONGMjBT5aFSE/I
	 F8D2wMCpZ9JzD252sgVw4/OVttq9jje4rTZwHW1RLpKo9/aVs1gvlUdt14xFLwDJ+hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UUpk41gE;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A7C0606A334
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 06:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A7C0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UUpk41gE
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38431138772so4603594eec.1
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 22:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835366; x=1798440166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IPMikSrO54mUqEseiMEyJvr30hgvz/VSdxGii7hP2Eg=;
        b=UUpk41gE3aBD7IwUIU6ocs0urhL0FKcURGHOva4Pz+DqJD9ffyHylyJ8mtFGxjt6ga
         eDHGyJUrrn0w/66+j83Qw2jsYqPBjveI3Z+Pi7NSKO7i/n+Bfzkp0oJQDzjdgXXglXGv
         hSUJ/b+wEnUJoCvzkHN2VqLUBn0mEq6sHgNGyjGNJOltSVPHC5aI+z//gdCDGrB40uDF
         m6WQQcLDELJjsQWBdgBLW/Ff42QKokSbBv++58qV9kEhxxqwOT/L0OPk+ZlqrfCQfiGD
         CgXB4I40F1YoZ9lZyaxbre4pTCdaQzudrRNCxQ5pG60h5FDdSlnd2A5ePm+sRCnjT0tb
         mA6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835366; x=1798440166;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IPMikSrO54mUqEseiMEyJvr30hgvz/VSdxGii7hP2Eg=;
        b=Sc52lXNVYgw7oD6FC9Xm+LyiXg6ka/R0nqeEHrZ6hRfuv96tnbNsNkIzqS8qSUCpgo
         JsyKhHbCUzDOPY3FkKTD09vKzzfM6p4zd7tjNwvL5pBPwaYmZgOb8t9ObgsX2lTOxDbU
         e7pRCviPR89LbBm+zbfG//8MzigQPtVyCTpY+aVCNJNKMrdzJbsCTJcmv9s/bYcwdSvs
         HsXS/QzzweIIwmifqhp1uRhew0iekn7EtFvagR7fzZdYtvUh0QBo0+7sZ/qXaaX6yQwk
         UW9Sl/MgX5zk4zfoW8tKikMi6JEYLTkqnxptB3eDHCpTf/K7yTGOe70dRpizuceFb342
         A07Q==
X-Forwarded-Encrypted: i=1; AL+hErH7lK2iDYVMGkSbBT656wXLDeS/W7/iGIlLNc7RunsUCmdmxQpkG7dJH7AewlSBgm4FcYE4D2HW0cDiSZg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2i+PDB/bZHttYhEucANLeFU10594kx5Nn+3Aqs525YSNnDxVP
	mCYqJd969UUPNAu4ezPuzwXC6VAXS0TLTFoP01e2t5BVs2knfWeeI2Ei
X-Gm-Gg: AZFdTZdiGkinfluteclSR3+v927B/25woWhW19Nn1kxgqG1GMKBzRLlfHlNneRKQok6
	D7r0bz0DnN2it1kPOsminCKdvSVfdNuEVsfSxs20+AG2wynPkhhxiK9KRTEyw8x9BubizjuI6av
	RKQ/J7bm9IwPxpjnPFGhEBypJIvQ/G2OMqG7z73x06GcIIexfhJngL+n7I+BXtSevv+RuvXrH15
	aZSFobv4XDolFbReNdM8fumkkCHbSoOlDvfwDQ+3X7S5Ybq7GQAawXuLjn/1eA89xr+cqeGUUk4
	3VSOab9ZjyLKy7yfCeTVu245zGOpdmycwhozmzGLpfOj4EAZ2ftSYDjLuGehH3UjLW/lT1cdm5R
	Cn8nxMtafV42SSbu01a6j9rVFVVkpbE7qpo6fanjgszBDisYaXtFjS6rJcUpUZjzP0+FBSxGEzE
	ZOntiaicLkBagbIRN2hSQU+TCJ/vorV9RuSknA7SNnHSWlHlxwiKLJXGSnhYnzn25EQ9PwRKMKg
	utjCKpsg9C7Tgv+cd7q1Vwe6MjvdvBfZvge/0AzrSqb+OO+EIdGoHAQKBggRiIjCyMEwa5ayBuZ
	eR/9BJmkcmL1rgVfXOJDuAxZ0KNc7Jt6QxrB204FZDMQWvIuMUKpbOo0pmmv8ac=
X-Received: by 2002:a05:7301:19ad:b0:386:636f:c25e with SMTP id 5a478bee46e88-38a9a384bd8mr8584071eec.12.1797835366391;
        Sun, 20 Dec 2026 22:42:46 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.42.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:42:45 -0800 (PST)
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
Subject: [PATCH v8 01/10] mm: zswap: Iterate over all NUMA nodes in shrink_memcg()
Date: Sun, 20 Dec 2026 22:42:29 -0800
Message-Id: <20261221064238.7333-2-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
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

