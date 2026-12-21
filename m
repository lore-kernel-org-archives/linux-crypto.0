Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835385;
	b=alVCTfZsjB4LR0C1SLY1uJ5IbVScVoFZ3gZ/H27Ati4/D7VgcMNgNWTFYcNtIe5Q9W26
	 6j0tnuR0J/hprUb2wLog74nRXX9ZK4nQDlhgrUus5thb1S3YpERCYfqbDgQUR4rC84i9w
	 CiCQiou+3GZYanQK8ttpXBaOniR0s9bFXETrA3+Vz2QyTHXGUi7CO7Xrpnr2bHECoS1H0
	 6w18YILhD4OW6FIcUj9rUp45WvR4OoTXS4qm500dR/fn4GG0H5XmvxkePF9Dqj8W8r1YZ
	 AsiNNHe/EkKcFhF4bJH93Szhm00fUQQZUhwtl6QmgQkp+sFrLzHGihN1PgQsvaovm7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WhpyRWeRFgLJ43L8n0HJc4UyTSiWHY8lWV6B+Vmf6Sc=;
	b=sMDMkz5KAjzHnvR3HdO5K6cC7BdUNOIXlyIJNAX6aQkxBwdR6ARRID0hIZYw4bFQlNe6
	 xzmyMByKt2YuYScZweDTuLv0e+VmZKs/dP5jOb1ZSMhMNf0aV2m2ybjn1UaNKQk6AoLNl
	 lErXAX9k6WzTuF9GdOSScSDotMysNFk2CKcqplJjUqp6W8SJ/e3xFmt3rbAJNdDSvPxFi
	 Vo006bLrsHJbfhuptjDdV8W3yvIfgR4mpC4/oqS1hnkyY2jA01UeUJNnKKLJNtXvUB8hd
	 Wo/AsULEU9Qa/4DS/d97Fg5FAZMizNVtVNRinD1VGjo3IwAswad3kAruIatIjznvWSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k+wI8Wpw;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B7F606A31A
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 06:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0B7F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k+wI8Wpw
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so8257155eec.1
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 22:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835384; x=1798440184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WhpyRWeRFgLJ43L8n0HJc4UyTSiWHY8lWV6B+Vmf6Sc=;
        b=k+wI8Wpw9M2/I9HqCbjsJnt8I5ZNLsZIwKfAB5XdSbTqOia2hBxLPkuMBcuuN36sXh
         LxAqvHuscKLc94WmFS3fkzvGCaUC5TrBgZSLCX6Znjl8LVXPsVS6Z1UtUY7WMoJYpXqU
         TITbCIcLDddNsy8OqP8WsTIs/Gw+QV7wp+JiuFyyGVEXsEwQWn/MZUIY5Wow76ld+l9f
         8xvzGkZ5xYooKXdnfAcC+MvorATskyaaiYwJv2hR7Si8LpYZwoyMiJvUClduaOcUX8hO
         P9chpsgUiaH5ezrS6ChZ4AceKubZQWnjxeLd83qjyDNUiRle8qiTfMtCJSJzvXMkrCo9
         M24Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835384; x=1798440184;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WhpyRWeRFgLJ43L8n0HJc4UyTSiWHY8lWV6B+Vmf6Sc=;
        b=Wu2YnRLbQbDNt71J0Olyggf1e7rNTCXzeOrwZz0gexXVI1U3piK8CaiHDsuc+4iBb5
         NkfwXC2wuXFM5H22JwC86iqcme3BMu89TdAEpQTtvCJf3TZ82PZabDI8PoJObzVrtILn
         RCqysirnvDcyRx1sH3hqAvyI52BqkVmzSsDfc4LorQl//RQIbRpxe2i/Qnbih91YR0Uu
         NLuyjl4Zvx337QRTl63LlSI6FOk7HaKHettUJkH977MGobFrUTve+zFbZCo/Rvlcvnbp
         I5qvR+lX8UXbAYCfvQ65LIwdQGqE05zATtCasxW6MfNh8rSOMJ9dBJujeQbN7JFqjCwQ
         bxnA==
X-Forwarded-Encrypted: i=1; AL+hErEWFFaO+GIZYo+udcgUXayAOksmROUJnhw6BdHlIX4hAtum6s4qycOprxfJkLwKm8h7e+b/0pf9EWqplCk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGI4PojfJhqGk2MDAXCYJZzCE9pIPLSPr0Cxn0RzzYPpXxGuNuS
	i12HVdbJxkm/rBhIEpj8rbkx+Uy2d4v4pehcdJHO0aGDbs5E5jS1HMcN
X-Gm-Gg: AZFdTZcOY/GuFvYkP4gmXZ/Of2jwGXbm4gRAnduVXZA6uhoQxSyUcpstUGXeAwvTP5f
	rWGWawk1Ca1tWXyaPhTAKdUcigxx6XbeZJon4mpLulD36TkhIoZPCCSj6TG8kBbg7FR2Sz/yAuj
	dDIODCFxi4Bf9Mih1HPCHO1n+sg6wLq5zqGbx+UR9o5qaAMDugdmbg9cvbaXwmlNyiki6MbdFvj
	49pavEkOCzqfdyqFit92L4ObIVb1oQTh/rpGMzIeoM+Uq0Uy7irfgU5knYWGsL3YsYDYcUqcuSa
	vFiWFhxQH0LQi4lB1KGIYJ/cDiLa6+gTVYFiWRt3JbQZ35I/JgCJ09j1mqI6+ofewgX069lwDX5
	rdICA2qe/OCyUMU8Uhyfg3jlsctm0EUBqwA2Xe/VQPs3n7fZmpwk7agPW9o8Svf0VWmAHTe2FQM
	6EPOSf+yJIuGiQLH8Hnf/qg+YE9yzvE8UgxDROb7KqlDrEDS0ckW6Dq89RjXyi8l530gdIe5WiZ
	GOp8K+qVCE/LXgccxJw4M21VOGICvzjJ8rZ3qU5KB5TZR0xsOyS6q+dF1vbqGrxcu4d+FUabG5O
	mGUPk+eXTH4YTlG1MXZrgGOPKielpWN3qI/61HwQd2aGiSSK+Jb+UnGVg+FujmU=
X-Received: by 2002:a05:7300:a14b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38a9a371586mr8665169eec.12.1797835383842;
        Sun, 20 Dec 2026 22:43:03 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.43.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:43:03 -0800 (PST)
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
Subject: [PATCH v8 06/10] crypto: acomp - Define a unit_size in struct acomp_req to enable batching mm: zswap: Set the unit size for zswap to PAGE_SIZE
Date: Sun, 20 Dec 2026 22:42:34 -0800
Message-Id: <20261221064238.7333-7-kanchanapsridhar2026@gmail.com>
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

In zswap_acomp_req_init(), after the call to
zswap_set_acomp_req_callback(), we set the unit size for zswap to
PAGE_SIZE.

      acomp_request_set_unit_size(areq->req, PAGE_SIZE);

Suggested-by: Herbert Xu <herbert@gondor.apana.org.au>
Co-developed-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 include/crypto/acompress.h          | 49 +++++++++++++++++++++++++++++
 include/crypto/internal/acompress.h |  1 +
 mm/zswap.c                          |  6 ++++
 3 files changed, 56 insertions(+)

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
index 69faa4dfa81d..e84ef2739502 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -857,6 +857,12 @@ static int zswap_acomp_req_init(struct zswap_acomp_req *areq,
 	crypto_init_wait(&areq->wait);
 	zswap_set_acomp_req_callback(areq->req, &areq->wait);
 
+	/*
+	 * This should be called after acomp_request_set_callback(),
+	 * which initializes req->unit_size to 0.
+	 */
+	acomp_request_set_unit_size(areq->req, PAGE_SIZE);
+
 	mutex_init(&areq->mutex);
 	return 0;
 }
-- 
2.39.5

