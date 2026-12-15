Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324146;
	b=Kwh7IgndLjyJIG8Tsledx1RMKA9O+zaqqrZI9sLbiCx8ZD6BJm6A5YyEA9CydGnZTMlM
	 ZDUCixe/c25whNhu8n9Hm/CIvhR9ZnwVOUblxVwdFxUVC0L+RCq9psZ2DRSGOzBMeHX5j
	 jucx8jNHjwnOuvBETGOJiaZBwyTq9J0XA10NvVc20Kgus6BPYnVvF8bwxnlnKiBcT2IDx
	 yFdsD7tukX7Ok66BIvXGmGHKPmQDlmDwpol1exjnpYTFnXz5leKKYjgDwSAHQFC0AsK4V
	 8R8i9owtdPyiKZNY8l1EnTnkfsx4X2O+Z4D2WJFLtzNAa6ELrqe427ubJjmDzYSU0wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q0lWz8S6McvW9bUlo8F8barVieUfTqyuZ7xM87u1+pI=;
	b=awVcMm11K1TYo0jXjDKvO7+gWpKh9eCWeVYp5/8sbH6viW3v8t77cjZK5GWAVU9FFqR0
	 UDJ+wH2xNradRyfywXPP//AlyQkGaqDWY3RGwzns2MdvI7o5TNhOnPr4rA9jaVYTqiFZ8
	 CHCzcNOT5EV+yUiZxZhcQa0RigvcpoOjWug2YqWpBifIeQSsVJXGsLurxESzP4TJTiZjj
	 8I9wgqLJ82UtRmVbdV6SDlQ0fhAJp/bwBFz09+TfTI/jPaAVJVnVETDY6bh0rxm0Gwjxe
	 1kc38GuElcs6HtJ6BB1xIfSUceJT7r8lzKxzc/JJyAynNNQHlQLgsr2nDQaMaoCTCrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vy2ixBUG;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F81E606A331
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 08:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F81E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vy2ixBUG
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ffcf1681so586122c88.1
        for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 00:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324144; x=1797928944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q0lWz8S6McvW9bUlo8F8barVieUfTqyuZ7xM87u1+pI=;
        b=vy2ixBUGNekyWPpBoDxdYR5Ubb97BdzrFQ8c08zIG1UsSpzGmMmdPm1dPH6LhFH4EZ
         SzeV76MbGi2WGgdKr+kpLtXE8yWZ30YFYn+GTX9OlRw76OVNwBm1sK7aWY7+7nYL8VOD
         uPcO+MaAoQfuTWlAzJePO6i45qNyOQ1YIicZ2wQBVFa013kX+g2rdlhg5zsnwGmbjnnW
         +6xqar5n5zMpz7sYOJei6dSgnyoiZ+CVHneaWObCNX8SCWr651pFmfHQx6/XBmUDgSIY
         +UWv42OVxM2vEM22bpxlQCXnd8PMyB1nBdFvdbnBPIns+z0nAjFNHHW5cOq9bLOUrRHE
         G8Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324144; x=1797928944;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q0lWz8S6McvW9bUlo8F8barVieUfTqyuZ7xM87u1+pI=;
        b=Z9+q10BWZzE5ORlvfu6hLY4UM6og2Vi3yx58htWTvMjnMmQ5fIxGM9nCPl/NYuVbG+
         s4HclqUTXtLiUJu8cx7x4B6yftrkFbSX+f9AFRI5QUoxGsgZMpGvPDaPJaIWkRPQLxHq
         Earry3m/VW1r3RFhGTLzOAEY4kSDidLLqVVA0EKDYtouxO0awFY8oGtz19mvVKF97Y7I
         XNKks38STdMCQoNnijHz+XCDu8J1S3/khQm/heSKYZmdlMPk+bHv6MDrFdL85sScyHZf
         zgKn7fUO3kPlICgBsbpGZxxFnAbD3J/zTcpW4qjbm5JqEaIcPFgSbqOeDYJHiMVcQ/uz
         sRWA==
X-Forwarded-Encrypted: i=1; AL+hErEUnPilhbxEEOW25GHs4ltl1Kc+QSfegh8wG9vkrTNc93KIcCQjto5hmrbEmQiAynPy+NuiQbCZ8iAY1mc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ujBYgP6xVHP/hX+quNGMWagt3QkikLKCcbYY+h5OYHWB2jtYA
	W/45LJrfAprjBDYyB2+K6Z84OtFQcwEt1KVPk1WByI8E7Shw8B05enQB
X-Gm-Gg: AZFdTZcBcnfu8VXNkvesRFjOsd+yplIdTnahc510jWIzwi3cNrWExHo3X0BT4Xrg1/m
	aJAH/E4mcROG8Jyc6kth9xw4d/NGHGGDeP4agPUlh9Snc0FbuXNcmbFiNAXpx4xUcLO/7GVUec6
	+SN2R2j7MajVpMVcr5TuB8MjLiWzyL5E7vWPX8bqSoaswQSUcoBx59Yw6gcWVIkGtIJrY/ZNxz9
	TAx3Y9eOcFuI9a2vDOggJBdCWlzWRxBHfw+PGWq8I14N8DMF7hk4r5kTdQq+WRInV/v/IemOF4/
	LgAFDk6aD99pxCQa2xdp0/gjQ+dQvc3+93VEDWYDjtrBCJRfbY8M0O9UGOf6HGwm4tM3RXOYWhM
	bV8upWwAIKWbhP6TyxKT8+khVDQKbgpsEZd5a4BDi2bfybFPu/UIeFDajLZvyBALUWbgIZI8MwU
	VkmLR2bsYikmI6DrDAklI9EcJUL2Xv4v0WWxUU666NQrVY7/N21Jo8gpOZTyWj09agJHCFXxilj
	bCAkAqJnd7qBORQyNN/kfBE9iV1QNOnDfOSmxgbWTZgQwvor1fukQa8N0N6sl0upreebtR+3N2s
	KXpV3W8VmmnbfR0cYU1aCFxxhtp5Efc0H15swo4W6R7Dmoux0WkhVS0mFJZ+lPc=
X-Received: by 2002:a05:7022:28b:20b0:1b5:227:7d1f with SMTP id a92af1059eb24-1b783be71e1mr1287502c88.11.1797324144026;
        Tue, 15 Dec 2026 00:42:24 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:23 -0800 (PST)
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
	senozhatsky@chromium.org
Subject: [PATCH v7 01/10] mm: zswap: Iterate over all NUMA nodes in shrink_memcg()
Date: Tue, 15 Dec 2026 00:42:07 -0800
Message-Id: <20261215084216.426-2-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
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
index 7e580cd9c812..0dfaffdcf1aa 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1413,7 +1413,7 @@ static int shrink_memcg(struct mem_cgroup *memcg)
 		return -ENOENT;
 
 	blk_start_plug(&plug);
-	for_each_node_state(nid, N_NORMAL_MEMORY) {
+	for_each_node(nid) {
 		unsigned long nr_to_walk = SWAP_CLUSTER_MAX;
 
 		shrunk += list_lru_walk_one(&zswap_list_lru, nid, memcg,
-- 
2.39.5

