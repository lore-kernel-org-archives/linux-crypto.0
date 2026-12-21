Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843210;
	b=vRQO0V+Viw+oztD9y+JyQIQ2k9qEswG5t1NOqxo5GmwQq5daNE6KxY8EsIbCNvDmcUDD
	 WtwCx2lIcWyBYytj8yquUlIV6TsoQF/w0oqmiJKytys2HDbkIaZG2rUxX96iwTLrgKOIk
	 E7B7ngvBxI9KNvz4xGO6EVKevsklZp6maPh6Nhp+NZDPzsjSOUlW0Ml4bvQnQDfJVwgie
	 vcGotgqUfFxzJAJKcr3hAmGPKMaDPNKbcUwWGbpwgN4z2TABJhvCcZuo/1w3ZxvSY1JZ4
	 IzakvQbxUf8KyXiZo+bb9dBiWyu4nrf8XVJTJR8UNoHOodeY8JHd2GV+ZZP5ujsZQ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QbqhQkv3grxLp1vMXV9Hcbz8ciqVQDi03/aqFsNdPrU=;
	b=v5D0XenpZ0zIfkiFlsRYN5+uSahf0pGDllKAJMWvRRiKiO+OhlrQJDvBiZngTSyaWCiQ
	 znCRKB+TSxZ+UNZrOaEmdd0JWLjWoEYuXG8FYO70BFRInEDIX6M5UiGFafxd2li2a273M
	 fwDOgcgH1+6+l+YYK8wJ2n7ED1yusOdYlJQ6nqekvXl/X5emrsSmSmr/1XJBdD5Cub6Xu
	 tThab4uxirzZ34z0QcgB8HhddaY2UsT3ETE/eK9mOYCVfXh+RvV8p4oJCI9BjWLt7O12k
	 VUEy4exQZBLg3YbZ7ga+BJqSU5hirkXOrgkRzoJzQcWN/NbQ8syh3MB3VrtFYqn+HhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iYGCuypj;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62216606A31A
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 08:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62216606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iYGCuypj
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d60183f9so3354501c88.1
        for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 00:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843209; x=1798448009; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QbqhQkv3grxLp1vMXV9Hcbz8ciqVQDi03/aqFsNdPrU=;
        b=iYGCuypjtk5BjYZrk77f8ew3PKibeITjxdUzd3ASseu9gLl70/XRVD4Fb2NhW4Bm8t
         mABdbLsEU9nLbWfhjJBmjSJXsbZ21GKmMnMyWiij7tQZjyYQGnUprnl554akx55FDci1
         GAqWhMsoHIEOi36kOP1nCDKBpWQKQ/GCqCzrL5RnY6L4ipLT9TB/HN4D9t0vVPV6L71B
         CyKpgdt0ZS1Rq18vkeSeAXGTVnC1VPVzWUzgTKHwnhpkiP3a1GELFo95p95aEc3e25Ht
         HX2PhcqJ6fB6miPiB9uaL8I/vJo1JzJLiqcPW7q2ssfcn+1QkBcCZ27HsXIjFkcHt72L
         rPsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843209; x=1798448009;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QbqhQkv3grxLp1vMXV9Hcbz8ciqVQDi03/aqFsNdPrU=;
        b=v75nGpyxW/J5eLRlVIXXQl5zGnKYsnfy0NyK5WK+/cCwGwiFbVGu8QERHLDPC4Ec1F
         /p1LXR5plW7MES7/ztlDzYlNGy9BkYd3QmNEE8Wk7HeTVsIVTccOhtOmOG6+jUR9bTD+
         bXP1HkcEW1Hk1QGOp8k+x6tx59dT0xq9hXfYBGBxe0t5ZM/XGpIZL8S7f2+RrNI8qCSA
         K1ROgMT5JYoIeza6k8WFawLPqf/1xdQUF/YyMdDP/ZN/lO+HD3Mf0M2V7mZksI+FHz0N
         pPF/qaraq83U60BROtAR4+sIwry1k6TKci7umVDh7TT9g9lF9bQJ+mB1OeDOvrwFU0/Z
         /4Sg==
X-Forwarded-Encrypted: i=1; AL+hErEh+Vd7enaSjOLExbX7NKvqVBb3qHhGdz0J7WZDieyZCGvpgik2gAx9IuGdugQbJpbZJU0fB+IZZnmYG6k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi7Ca48QmbB1ABn3DQnMERO0t+RPwbp48XKF5DkownrkT00hgr
	+zCWbkhz0/N5Rb+LfB+CAZg8mPl5fG7y0Krn+Xx9skw06YA1x8SAg2wA
X-Gm-Gg: AZFdTZcuDWAZShkIOlSvAR4jaXydIpiuoeClxEMa4CTInTBfSiaWSnViTBXGtuj+vWs
	C0cYccFvfqQ2cJ+zBmq5YiKhckXZ9od5l37CRubH4P2zdzg4YWAoO29XXD5mK8mvtbkME3pRQOq
	66VW1GZLDkqdtQBBt4ACEnqzYIpEnckWPrWkiN/MackNSGqMlrRHNbkndG+6YeCLr5dQDdFl88Q
	z3Lli/VbU1fn+8fSd/Lh1Ng/3aGU5QP3Wwuk1x/zxwYLlM9E+mFrZEdO11cg076CerChVTe647e
	YQs+mSqs/g3LNNKPYFB5T2qlh2lrvzrJ5yst5JoQIHbRJx4UEnKoohJaeUe/wy4FrQwxOYI4Cx8
	XvX9hl2Zk01ckKbX+RvZpjDLxjxKp6bLXqGA4R6q8Bq8PxKDn4JFqjAMD0ydijJ07RenoFSgte6
	mdZuduLThs+GZ1ROSJpKicZhCDBY3h0oc+kTyXbuthOl+fFJoJR17MmGJeDIc8kzuvZaYutXoxv
	4c0JabD6MlhwzrrKIWJ/alIw3XxQkbOuGLmWVkmRWh+UvRjqnzMf99d5fxqAEjumW5UQB6o2oPR
	LKEXC61telvKYx1R8a4TBnGkY6AMXinRVxVswhQYyDtlAFz8vjMgWJxCZJ+RdQUdmRlTbruF5wg
	=
X-Received: by 2002:a05:701a:6999:20b0:1c4:eeca:e052 with SMTP id a92af1059eb24-1c4eecae12bmr2800085c88.8.1797843209427;
        Mon, 21 Dec 2026 00:53:29 -0800 (PST)
Received: from raiz ([103.219.206.67])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm26818040c88.11.2026.12.21.00.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:53:29 -0800 (PST)
From: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
To: herbert@gondor.apana.org.au,
	terrelln@fb.com,
	dsterba@suse.com
Cc: davem@davemloft.net,
	wujianyue000@gmail.com,
	suman.kumar.chakraborty@intel.com,
	linux-crypto@vger.kernel.org,
	Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
Subject: [PATCH v2 3/3] crypto: zstd - release the walk mappings on the error paths
Date: Mon, 21 Dec 2026 14:23:05 +0530
Message-ID: <20261221085306.17907-4-raizudeen.kerneldev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221085306.17907-1-raizudeen.kerneldev@gmail.com>
References: <20261221085306.17907-1-raizudeen.kerneldev@gmail.com>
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

acomp_walk_next_src() and acomp_walk_next_dst() map the current chunk
before it can be used and only acomp_walk_done_src() and
acomp_walk_done_dst() release the mappings.

The error paths of `zstd_compress_stream()`, `zstd_flush_stream()` and
`zstd_decompress_stream()` and the -ENOSPC path is `zstd_decompress()`,
jumpt to out without releasing which leaves the mappings behind on
CONFIG_HIGHMEM systems.

Release them in the reverse of the map order, like the
initialization failure paths already do.

Fixes: f5ad93ffb5411 ("crypto: zstd - convert to acomp")
Signed-off-by: Mohamad Raizudeen <raizudeen.kerneldev@gmail.com>
---
 crypto/zstd.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/crypto/zstd.c b/crypto/zstd.c
index f1ce1c1183c7..a92905f4c687 100644
--- a/crypto/zstd.c
+++ b/crypto/zstd.c
@@ -161,12 +161,16 @@ static int zstd_compress(struct acomp_req *req)
 
 			num_bytes = zstd_compress_stream(ctx->cctx, &outbuf, &inbuf);
 			if (ZSTD_isError(num_bytes)) {
+				acomp_walk_done_src(&walk, 0);
+				acomp_walk_done_dst(&walk, 0);
 				ret = -EIO;
 				goto out;
 			}
 
 			pending_bytes = zstd_flush_stream(ctx->cctx, &outbuf);
 			if (ZSTD_isError(pending_bytes)) {
+				acomp_walk_done_src(&walk, 0);
+				acomp_walk_done_dst(&walk, 0);
 				ret = -EIO;
 				goto out;
 			}
@@ -290,6 +294,7 @@ static int zstd_decompress(struct acomp_req *req)
 			}
 
 			if (!dcur) {
+				acomp_walk_done_src(&walk, 0);
 				ret = -ENOSPC;
 				goto out;
 			}
@@ -313,6 +318,8 @@ static int zstd_decompress(struct acomp_req *req)
 
 			pending_bytes = zstd_decompress_stream(ctx->dctx, &outbuf, &inbuf);
 			if (ZSTD_isError(pending_bytes)) {
+				acomp_walk_done_dst(&walk, 0);
+				acomp_walk_done_src(&walk, 0);
 				ret = -EIO;
 				goto out;
 			}
-- 
2.53.0

