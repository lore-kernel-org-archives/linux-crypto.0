Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711842;
	b=p7ZpaLdKGBOJno7gz+OMO4TomDxy2hFEaLzplcynzF+0k2oAXWsfPH/qWLpZVIXO4XWY
	 nF0/BZ6ZQ10qWRv952m7fHJ2tWZIVAOIsay7TGfflMt4RXWZdBDyEYS58NF5Yr0F7wA6/
	 epvv9nC+PGKQU/r7UyXyw55r+hiPQ2dZFAaJYuQS7rwP/ktLapPy3uCiznevd3BmIIufM
	 7iC870sqADTmhImMD0atvExEg89T0rtTGoi0f16bIxbxPCCkj2ymkhB+HpahGWa/MNWrN
	 3RYLdeWkpkBiR1WAhnFi49L2N5gDZsMUSdOcwle2bMsOITj5YghcqS2o7u/0p+VVAbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v+ywejj4cj87PiFiBNf8Qv6H+WvPB653T4HWDJa+qjw=;
	b=P3LOTdbKZjSTcV22FYT52OUe8TebnFT8H4MC52hu3X2T1+51D1wTDwfwZ2ZUa0dglJh/
	 jievnCAmnETMFokoJPRMJ8XnYoayzuRlOEhGlA7JxyCK3VFKn8lSaLeYmfqL5A1vYKbDm
	 mkxDnhPidNMiH3hnMYX8bay2jdhtPerJZ/wgScmwRum9yjAd6FcCQMi28g3Bq9yIRV3c4
	 IGQ0SRwhJv0b9i+bKHQLh98TWewtzyQbHSaI0OCnczBy4nEkdQdvUJwEV6kVdwP4jOiuJ
	 iXVy1LbRCIt1ha+2VmzHVHDiZnTUtoNjAt6gHeazvN9WDmBiTg0+ZkBpgx5OBaRagCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQ+e0nTo;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A2B606A334
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 06:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1A2B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQ+e0nTo
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387609bc451so557129eec.1
        for <linux-crypto@vger.kernel.org>; Mon, 07 Dec 2026 22:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711841; x=1797316641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v+ywejj4cj87PiFiBNf8Qv6H+WvPB653T4HWDJa+qjw=;
        b=sQ+e0nTox1p2BIyDc+DVVTlQJ0Wv0asep62BeliVSYe8SyQGuOCDrPKYnT3zM6MI+Y
         TZTSN2OjaUmRVBvDUmkWG5/dgZmHpU6Lr8114AQ8Lhe7WQu2sPtJEVQ02wgyRDJLe5ZS
         mcix7h8/88wwnTIAaoU3qy42e3hnFkdXWEoVHozirCfz/+CtIBX8VVmKGtjOeBECOyc7
         tb/dV+CLnWeuJM4T+/F9ni+OY4wmn/Fw44DqKc96ZFltu/P43vTndtjfF352yReG7lUX
         1C3yu+6A3VWaHEIhudFFZ6obWuoBbRfhDpcaHKCPtfy/Le0mOHjluZFsk5DIZMrTO6aw
         C57g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711841; x=1797316641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+ywejj4cj87PiFiBNf8Qv6H+WvPB653T4HWDJa+qjw=;
        b=YqUaqE88o08bAevR6AclQhhRocdQSdE1TOS5rrPCRUUy4fbMd1ixlUfkV7bTEHBt3P
         27/vq54xNSOuTWDHe25KGuaoXbtqc8hXgmAgddzE1VmNKwZlCmfBp+vlgrssjFMsy0Lo
         Fx8K1gQh1TGWKDoYK2yW+rYfkf358+uAGKqj95qOTjMsSxJIZOhce6E6Vwnvvxs3OiMB
         YpV5proIfYNx8uA4Ydc1Ib2Qf+SbZY28KZ0rG6i2+h2P9qyAdFekIKq+7ndpkQB+XldE
         mIuoieps6WcIFmj/aZeJELfvouLfHeuJfP56pIs3cbyBz36hHTASWww+VpB/P1sCJgBM
         /bkw==
X-Forwarded-Encrypted: i=1; AL+hErGJl7Cy2wLtGFo/0sU7LMxF6wYzor3Z6E4HmDpyryPu1I3vTOodUqmp/OXBzTUYi9SLLOIWUM1nOQHNRh8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ytCDXHdvBISuoEbzEKWXlUJDSzRaCXWie3/im1NuQw542Iaqk
	N7831CQTMFnmDRjhObvqa8TRekSWWJUaqlYUWxhWOg6QRtsubc5eBmw0
X-Gm-Gg: AZFdTZewb12XC9DzXRlOpMN67McB9lE6oP8SlMDkIxYYUmoRQVWO6PJi2gdNK39Djks
	zkmfpj3KW/k4F9QP1W7rjNFCk3fmJhr5DCg23yNRERmbWf2P+t+jJRafv4eqKJbNkZnGQzKz86X
	WXesmwrONEmmPNxtxl20LYA2q7aDZ1EnoVCup/LT3/WERjJeAgSd/RMFWmGkXPOAhDLXAFdYYCr
	rER57gyta0/biV3O5zTg6iQvR7vQ572flqIUfE7kue4RCXPOHHeMxxJbF7dUNU5pLot5aDdHbvI
	1QQdFXlHaZU9RDrZoEbpQsLeE/MezvMDx6IOpPgufi/KinZc5JoKBYQEqtwgbH0Napes2wVWxK3
	avezRWlXj3GibDBLquW+8h+ZzchSlNtbZqyxC8ANjB90QSGdMrXp1p7hsXn87nBETYYhMAuTFUK
	YAIs+IQatxgmBbLC5cEKf1J1JyTzPddxKwu/cfuwo7WPbRJvrygMo1ll8EOn1NrXYW9243hpfqB
	ay33i7X7VhGFChLd0vxoKW4E02nfTLaeU4NeabXd0pLCckQHOmXr+edn08lDoxxSAdvLdJXDoK4
	1OlXbWL3SOfAQScewHm6bK1UrDFxamvO5vcHQBX1gg==
X-Received: by 2002:a05:693c:830d:b0:387:174a:3905 with SMTP id 5a478bee46e88-389abec49a8mr1723998eec.9.1796711840843;
        Mon, 07 Dec 2026 22:37:20 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm5068867eec.10.2026.12.07.22.37.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:37:20 -0800 (PST)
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
Subject: [PATCH v6 1/8] crypto: acomp - Define a unit_size in struct acomp_req to enable batching mm: zswap: Set the unit size for zswap to PAGE_SIZE
Date: Mon,  7 Dec 2026 22:37:07 -0800
Message-Id: <20261208063714.20814-2-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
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

An acomp_alg can implement batching by using the @req->unit_size to
break down the SG lists passed in via @req->dst and/or @req->src, to
submit individual @req->slen/@req->unit_size compress jobs or
@req->dlen/@req->unit_size decompress jobs, for batch compression and
batch decompression respectively.

In case of batch compression, the folio's pages for the batch can be
retrieved from the @req->src scatterlist by using a struct sg_page_iter
after determining the number of pages as @req->slen/@req->unit_size.

Please note that acomp_request_set_callback() sets the @req->unit_size
to 0.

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
 include/crypto/acompress.h | 49 ++++++++++++++++++++++++++++++++++++++
 mm/zswap.c                 |  6 +++++
 2 files changed, 55 insertions(+)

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
diff --git a/mm/zswap.c b/mm/zswap.c
index 811e240d71c8..1def7fdcd800 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -829,6 +829,12 @@ static int zswap_acomp_req_init(struct zswap_acomp_req *areq,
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

