Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370569;
	b=OF3dcjZYhLgRbs8oymx5995+V79fdXwUwa52RzUuULrvmh9KkapatIi+E4047CUAT/I9
	 wxAhctLdp3/yb3W2yA1YcqoKxgZl0WC7DFmQAGMKPFQ4pGmSubSONE0zRad1vVi9uSg5M
	 sqCrIZcD93cf/LU+JC3pETEbXUa0k+hYNR5XDiKysm+lwiIoIy8ZGkPek8W7bGeCoIBaz
	 wSSdE6xihR1uECTr8kiebbV0zTXNTZbhj5BI+KlbJ1mCyE4hCK83oRaH7Yb+3I3K8kfCq
	 jDghLQDJDZ+5qqn1KcnUlKtpkXXa5VtDWkJz4POE7GxdhH8vsI+UtCEjRTFrvNXXFJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DjHmhgXgOjflucHdvFAzlKcyxlNXG1VNAEy1RG8HHCQ=;
	b=wPkH+8NETEUddAVjel3s7tMB8b2KAUKaHUYSJCQZDzunOrb+P4HmOt7ridY3CNRKQIK9
	 bb6Xy3ZYNts4Bmmg0i3VBASdIpI9eg0q54hfcXMwkchOe+L1KmczNK3ebx6iGwNJ7MXOU
	 8cgEnNol6wNsXC2aTwMQq1m0XKtxriRyrzJWqmROFmBTo06vBiFSO25wsx0+N9h2oMVbT
	 6eGKLNiQZs1ngIL/jAgbr7Ig8gpRUPqG8zsg4or8OvtQQP7CAynHZ0TWyR+8VD7UkyXSB
	 gBTYAJvIQINRcJdF2pek4vHEK2EvatMow7N6EszgkB7m2nSM53LKnKJ2COAt6Ac1I6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f4MBDDhn;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC48D606A684
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 11:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC48D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f4MBDDhn
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38d03109f4cso198154eec.0
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 03:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370568; x=1798975368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DjHmhgXgOjflucHdvFAzlKcyxlNXG1VNAEy1RG8HHCQ=;
        b=f4MBDDhnEisxT2Q3Rpgb7zThMYjlTA2cVG5tQVKTSwaWpaODHK1TJQO8iH0mB7NtHi
         BV250y6gpXQ6EvTcWzyvH15zx0WIMWN5URvo8yCtwJE/AOdFB+IBMgVOj0ctUcVtsJIv
         7djAn2OsHVl54G7+ZILx0We7a3nHkoERQHwVwVTUX3/WrAw1gya9FWktp26aIkDnlJfE
         OID5lvQvSeVoqIm3Q2FRZYBMUd3wT9daZ7UsoECHusMqT/+Sqj35jFSV6lwUIFYr4kki
         r0/2fgXc9LeDPiCe+UTDlWHL12YKFYe4AV/zRc+A6stcG/jOovTwljLG2kgJa5NYKFvI
         1TxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370568; x=1798975368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DjHmhgXgOjflucHdvFAzlKcyxlNXG1VNAEy1RG8HHCQ=;
        b=tbAehgEO5U9HQdVE4byMq6aKHiCMPrpX7SdVLCdOUQtHBRx2Qb46AlcGYQmtiRcHeH
         wyIv+yAikk2+IpSovX9h0aUhD1BckhIsr4YpoIN8uQfyhXXndqFhCzGqskXAT5oNnkeR
         pCgPTAvnnyrHXlzi0XZjElaJz6yS7uf/JvPyHeDRSb5koOZwq+T+DcB7tei9//wdcpc5
         /L5dUuC2SBryq7bm7Nhhg209jkly5NELeuWb6xiNi2dwbnz6V2geA1Z9KZCihT9XOkF/
         CdqLVL5DtX3M5a6m/hv36f0RTXUSsWABC2qtRLg/Y+kdmHr1tGQ9K6WgEmg92oUb/XLS
         qNYA==
X-Forwarded-Encrypted: i=1; AL+hErFuq1cgfa4EoMGeRjAu1jAmIDKfcf0CUFHJcS5pFNFgrjdzzPX6v05Btnph6xtGR0e89QpdaTQfnZfJ/UM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdBIb1MGsFugcD/tK7URxFJxRHQMikb9fsbYE9Evgpv1+pZy4i
	tzqxxsHzzCzs1PpVzde2YJDAc6lsZT+AwVgYBgzuyJSaSPXp19WAFp9J
X-Gm-Gg: AZFdTZfBdabB2Lbm2KV+VtQz59qvkj/lS9ANZwczKHVbbPoAYtVdrLnV6SeZ5Q4fJLy
	So0B+Kj0us2dlELfkNHHP0KsstfdOgrXMYRL8LmuJDcUWVzQoWnRbDazB/uKOFMiEOp2L6C0J+Z
	Kw12WyGzTrUbW8GW+RwpZoYRbfivkk2h2N/yYqS43hCVNytPqHv4JtBo34M3c+/RyidLR2BS1LQ
	I26KAirbtYFZJiiKQd5JsI9bKVGrwX8eblrF8wXYkkBw4GIRNKKnm44mMmI/yvQMjnNy7ZIERAa
	ZAL2Nz9+icajmKYd0MZbbprDx1+ywPFVxfvUgybXvzcaDljsQ6Nx1wfdAV1udGBh3AVBCOVGJWH
	FdkWrqNsZpbl5G1PnLmfda2cP7txqUrwdjyKTP12T3kKdDQhBkA5yTOZNh9XrASUAgYiWSTaoTC
	D94XrxMgFi94BKebomD+ChxuYO0KkFied2d49MZcvBsJij0L/FsR29Npuc9SBNNhFwaButwmGbJ
	K1uYQiFpiyy42BZBWFZUUNdf3nGtB24Mgw0Rx/Bw6112dkse9kDi83y+OSV6vW0iHlh8ZSwn64n
	UTQKYtQ3B7IT8EyZ4vOiuMNNY/G+YfQO7pMhgRHvyGR4oLppb93HdYAPVtJFL0A=
X-Received: by 2002:a05:7300:546:b0:389:c26b:7cd2 with SMTP id 5a478bee46e88-38b27827efemr25537136eec.28.1798370567807;
        Sun, 27 Dec 2026 03:22:47 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:46 -0800 (PST)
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
Subject: [PATCH v9 06/10] crypto: acomp - Define a unit_size in struct acomp_req to enable batching mm: zswap: Set the unit size for zswap's compression request to PAGE_SIZE
Date: Sun, 27 Dec 2026 03:22:21 -0800
Message-Id: <20261227112225.32140-7-kanchanapsridhar2026@gmail.com>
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

We add a new @unit_size data member to struct acomp_req along with a
helper function acomp_request_set_unit_size() for kernel modules to set
the unit size to use while breaking down the request's src/dst
scatterlists.

An acomp_alg can implement compress batching by using the
@req->unit_size to break down the SG lists passed in via @req->dst to
submit individual @req->slen/@req->unit_size compress jobs for batch
compression.

The folio's pages for the compress batch can be retrieved from the
@req->src scatterlist by using a struct sg_page_iter after determining
the number of pages as @req->slen/@req->unit_size.

Please note that acomp_request_set_callback() sets the @req->unit_size
to 0.

As per Sashiko's suggestion, acomp_fbreq_on_stack_init() copies over the
unit_size from @old to @req, so as to match the behavior of
acomp_request_clone().

In zswap_acomp_req_init(), the unit size for zswap's compression request
is set to PAGE_SIZE after the call to zswap_set_acomp_req_callback(),
which initializes the unit size to 0. The req's unit size is left
unchanged at 0 for the zswap async decompression request since
crypto_acomp does not support decompression batching yet.

Suggested-by: Herbert Xu <herbert@gondor.apana.org.au>
Co-developed-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 include/crypto/acompress.h          | 49 +++++++++++++++++++++++++++++
 include/crypto/internal/acompress.h |  1 +
 mm/zswap.c                          | 16 ++++++++--
 3 files changed, 63 insertions(+), 3 deletions(-)

diff --git a/include/crypto/acompress.h b/include/crypto/acompress.h
index 5d5358dfab73..6462fc46f4ec 100644
--- a/include/crypto/acompress.h
+++ b/include/crypto/acompress.h
@@ -79,6 +79,7 @@ struct acomp_req_chain {
  * @dvirt:	Destination virtual address
  * @slen:	Size of the input buffer
  * @dlen:	Size of the output buffer and number of bytes produced
+ * @unit_size:	Unit size for the request for use in batching
  * @chain:	Private API code data, do not use
  * @__ctx:	Start of private context data
  */
@@ -94,6 +95,7 @@ struct acomp_req {
 	};
 	unsigned int slen;
 	unsigned int dlen;
+	unsigned int unit_size;
 
 	struct acomp_req_chain chain;
 
@@ -329,9 +331,56 @@ static inline void acomp_request_set_callback(struct acomp_req *req,
 {
 	flgs &= ~CRYPTO_ACOMP_REQ_PRIVATE;
 	flgs |= req->base.flags & CRYPTO_ACOMP_REQ_PRIVATE;
+	req->unit_size = 0;
 	crypto_request_set_callback(&req->base, flgs, cmpl, data);
 }
 
+/**
+ * acomp_request_set_unit_size() -- Sets the unit size for the request.
+ *
+ * This is a helper function that enables batching for zswap, IPComp, etc.
+ * It allows multiple independent compression (or decompression) operations to
+ * be submitted in a single request's SG lists, where each SG list ("segment")
+ * is processed independently. The unit size helps derive segments from a
+ * single request. crypto_acomp does not expect the segments to be related in
+ * any way.
+ *
+ * Example usage model:
+ *
+ * A module such as zswap that's configured to use a batching compressor, can
+ * accomplish batch compression of "nr_pages" with crypto_acomp by creating an
+ * output SG table for the batch, initialized to contain "nr_pages" SG
+ * lists. Each scatterlist is mapped to the nth destination buffer for the
+ * batch. Depending on whether the @req is used for batch compress/decompress,
+ * zswap must set the @req's source/destination length to be
+ * "nr_pages * @req->unit_size" respectively.
+ *
+ * An acomp_alg can implement batch compression by using the @req->unit_size
+ * to break down the SG lists passed in via @req->dst to submit individual
+ * "@req->slen/@req->unit_size" compress jobs to be processed as a batch.
+ *
+ * Similarly, zswap can implement batch decompression by passing an
+ * SG table with "nr_pages" SG lists via @req->src to process
+ * "@req->dlen/@req->unit_size" decompress jobs as a batch.
+ *
+ * This API must be called after acomp_request_set_callback(),
+ * which sets @req->unit_size to 0. This makes it easy for users of
+ * crypto_acomp to rely on a default of not opting in to batching.
+ * Users such as zswap opt in to batching by defining @req->unit_size
+ * to a non-zero value for use by acomp_algs supporting batching.
+ *
+ * @du would be PAGE_SIZE for zswap, it could be the MTU for IPsec.
+ *
+ * @req:	asynchronous compress/decompress request
+ * @du:		data unit size of the input/output buffer scatterlist.
+ */
+static inline void acomp_request_set_unit_size(struct acomp_req *req,
+					       unsigned int du)
+{
+	req->unit_size = du;
+}
+
+
 /**
  * acomp_request_set_params() -- Sets request parameters
  *
diff --git a/include/crypto/internal/acompress.h b/include/crypto/internal/acompress.h
index 9cd37df32dc4..c50697b7052f 100644
--- a/include/crypto/internal/acompress.h
+++ b/include/crypto/internal/acompress.h
@@ -233,6 +233,7 @@ static inline struct acomp_req *acomp_fbreq_on_stack_init(
 	crypto_stack_request_init(&req->base,
 				  crypto_acomp_tfm(crypto_acomp_fb(tfm)));
 	acomp_request_set_callback(req, acomp_request_flags(old), NULL, NULL);
+	req->unit_size = old->unit_size;
 	req->base.flags &= ~CRYPTO_ACOMP_REQ_PRIVATE;
 	req->base.flags |= old->base.flags & CRYPTO_ACOMP_REQ_PRIVATE;
 	req->src = old->src;
diff --git a/mm/zswap.c b/mm/zswap.c
index 98a2a6a52d11..430fb201c46b 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -839,7 +839,8 @@ static void zswap_set_acomp_req_callback(struct acomp_req *req,
 }
 
 static int zswap_acomp_req_init(struct zswap_acomp_req *areq,
-				struct crypto_acomp *acomp)
+				struct crypto_acomp *acomp,
+				bool comp_req)
 {
 	/* acomp_request_alloc() returns NULL in case of an error. */
 	areq->req = acomp_request_alloc(acomp);
@@ -849,6 +850,15 @@ static int zswap_acomp_req_init(struct zswap_acomp_req *areq,
 	crypto_init_wait(&areq->wait);
 	zswap_set_acomp_req_callback(areq->req, &areq->wait);
 
+	/*
+	 * For compression requests, this should be called after
+	 * acomp_request_set_callback(), which initializes req->unit_size to 0.
+	 * Since crypto_acomp doesn't support batch decompression yet, leave the
+	 * req->unit_size as 0 for the async decompression request.
+	 */
+	if (comp_req)
+		acomp_request_set_unit_size(areq->req, PAGE_SIZE);
+
 	mutex_init(&areq->mutex);
 	return 0;
 }
@@ -884,13 +894,13 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
 		goto fail;
 	}
 
-	ret = zswap_acomp_req_init(&acomp_ctx->comp.areq, acomp_ctx->acomp);
+	ret = zswap_acomp_req_init(&acomp_ctx->comp.areq, acomp_ctx->acomp, true);
 	if (ret)
 		goto req_fail;
 
 	/* Skip the per-CPU request when decompression can use the stack. */
 	if (acomp_is_async(acomp_ctx->acomp)) {
-		ret = zswap_acomp_req_init(&acomp_ctx->decomp, acomp_ctx->acomp);
+		ret = zswap_acomp_req_init(&acomp_ctx->decomp, acomp_ctx->acomp, false);
 		if (ret)
 			goto req_fail;
 	}
-- 
2.39.5

