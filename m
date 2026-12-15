Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324156;
	b=l1morlXayiKl+mSV3O4gqV1nl/4QpMkm9SI+JgcRzeWS5DWK10xZ53u84Fn66wUyI4of
	 sDKV6sndAAoMpZXI8xi/RPCnXzgQdcRA67ZQIW6c+imzaxMy9Hhde+1g4LJifBmjPIko8
	 ezvpJ1FYb/ACi8FfqmSJDTFtrT9Ssp1GyUfFutE3wpaznZIWU6EyGrrSMSO4LVhzeOFAD
	 K0NnwV2ZdmDdaDjs4V2D+GSpyMiE88J19jD+qaRLTR6jhJUUZYAfWtQqGfyJhOT+X70Eq
	 BnchW0WtDXMfpypO0LumycqaLc1ce8yIh3zAI4yGye9jX2/JOGx39xOw38oJl6Txyzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GiYDn3sZYTSDSyZ6fno0T03d18bZeGAdlLOj2WaFdYQ=;
	b=qQ25AvwfwDt0bzVGW+xNGg1hEDNTNToqZl+WmkLyNZZbS6AZAKsHyFWqd1ly+izY0UXf
	 qEYZfXZbNS6FRRabbRW4GRc27JqAIG8eQZBP4cugMRaj0GG5cRQlhdgX/USP2jcvkpdQC
	 tauaF6ONGbAuLgtA2UFyyZh3NDoM03ideChQImvYjtGul36JjJPWbSs3FVo9OCucB0QrW
	 sL9xsAAppaI80P1TXS0zqZlEomp8ie3c5lPCn9w7nkvh+XuXeZeE7PqXdH5MUHInCR+IB
	 RfFw05ADciDdGIcr/+cPFARRAe2t29oYAAnZ8x1G0PCNeIplPYn7oqunwXi4zHye5Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+aUrcJt;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64360606A68E
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 08:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64360606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+aUrcJt
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38699cf08dfso702354eec.1
        for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 00:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324155; x=1797928955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GiYDn3sZYTSDSyZ6fno0T03d18bZeGAdlLOj2WaFdYQ=;
        b=i+aUrcJtgPxTWgMnnQdECaKOa2VewXvECJeiYk2Ef6c3qTjQlI2d0VIUhkVYP16vxv
         EwfmT4RMpFW85G/cxPlNzWtpiKezehtQzNcPign+ywdI58cA/VSqV04w6dP5Mwh3fNb/
         o8eqJOptBOYzdT7MqlO/gYk1m6jl+mPGJagCgm2N1cbiD9DFxfErXgmbQ0q0CZo7oGD+
         cnLZW5F8TBZmlhl1UnZiHL7SY98w5er88tCVKbwBFLRxfZ3TXSDivzs8wpIPD7yJkHLw
         C60jRqf45z6Y8SeRlrsgRjiUggnuj3k7cFO5VOQmUhXfb4wxBEdnwNrnB0/MZXK567ui
         fJvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324155; x=1797928955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GiYDn3sZYTSDSyZ6fno0T03d18bZeGAdlLOj2WaFdYQ=;
        b=Oqqt7kNjFft9Y2YdbLffvOLYLLVa/ODUpYvtUWYqqpkLlhY/Pv+pXSZrwMSTudKfjH
         D3tIxy9C1fxAgUYKMUnaDMwPUCgFdoNLwh9IDOu3mpY0HYouEyZMxhURaaUvTYbZ1AMh
         LxcXkiaiHsfBCj11ZeYTGTx8zAGygagx0pLiu/s56UBOnWAwX2F7Gzp9TwAvRhw5tGiw
         GT10UU22yzB9ZIFaRmc9Hubt0ilEk2h8jjpi0S2PQFkcde7oEywbGD6JCpKtcStKL2Fs
         nlaFI7F5tQwRSdX2lZ0s7IJWhBBFoeU8esSBvXimHJ5GlCrx+Gp8EN6ZEirIVFv2OSLS
         kTGg==
X-Forwarded-Encrypted: i=1; AL+hErGs0TlBylkndk9ClCSkPSYBSlG8YYhHKwtEYvUgMo57vRYIdYSaZZsvchg2EUmGrlxywc3nEtRNP0qNIe8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qB+DBULSmddHgb66ynJHncofzC8MYGs/0xiLg3eYtBxfPguVF
	edbXBP29qC6Sf0Va8PO3r9Hh+9LdpjReJo383STL9Ly9mQNMTxrFSVSI
X-Gm-Gg: AZFdTZd/0iWmDsrmq7hUePfABhNXpJHIiGWzHAZgLM6jxBr87MwpKY/MKYoaDgl0V+k
	QLTRT7WTD4/A5ym2ymNjrdqI/GrjGkjEEQmlo1aRlt7p43xhBTc0Q9d8caqmu6+bbS1PhRBpoWY
	fsGmRVqEnQdNtUXYFtNDEgHMl6t0RHcVhSbirctDHtNOuWQKHaRUwOq2L6bspESUnLHmSD0OYK8
	qOzElHnwtGgTNIGSmi4KE+SUFYqbvFabRVRIL6pgh4O2sj0h2FuwY57hEfNJkALvoA+DOu1CWpg
	B1CATPUT6tY6fPAO+AKokn1OFDbamxXlU6XqziYx4P/WRoO0ghzHy4iKC4zmyWW8yIkmA9FpTRu
	rIDjXMdsYCZABfJ0BnHeCgYHoDgye/Q8kEr4HzOObAwJokUGTfZx/TOham6aHbMcnII6pHhhxQ1
	bQbYn0u6xnPTuzNAPd4Au6MbKbXMlW05uGDuDXicVkzrJRY3jB1o3LvIEDA878R/zFQUPJ18/UR
	ZhNHtfdVUU5Vl2l7Zm3XE1kNsgUL773BWT6btcfRB87PUgFy58kwEr0jM0zLm/v7EdTAjElBZ+6
	KqyVDNHV+AhDzuhuskhK3x3pUCjlRm3unYbgyJ6UEw==
X-Received: by 2002:a05:7300:6da8:b0:386:b26b:d67a with SMTP id 5a478bee46e88-389fc90ad5dmr9707516eec.12.1797324155387;
        Tue, 15 Dec 2026 00:42:35 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:34 -0800 (PST)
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
Subject: [PATCH v7 09/10] crypto: acomp - Add API to get a compression algorithm's batch-size
Date: Tue, 15 Dec 2026 00:42:15 -0800
Message-Id: <20261215084216.426-10-kanchanapsridhar2026@gmail.com>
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

This commit adds a @batch_size data member to struct acomp_alg.

An acomp_alg compression algorithm that supports batching of
compressions must register segmentation support and provide a
@batch_size greater than 1, representing the maximum batch-size that the
compressor supports, so that kernel users of crypto_acomp, such as
zswap, can allocate resources for submitting multiple compress jobs that
can be batched, and invoke batching of compressions.

The new crypto_acomp_batch_size() API queries the crypto_acomp's
acomp_alg for the batch-size. If the acomp_alg has registered a
@batch_size greater than 1, this is returned. If not, a default of "1"
is returned.

zswap can invoke crypto_acomp_batch_size() to query the maximum number
of requests that can be batch compressed. Based on this, zswap
can use the minimum of any zswap-specific upper limits for batch-size
and the compressor's max @batch_size, to allocate batching resources.

This enables zswap to compress multiple pages as a batch to improve
swapout performance and memory savings.

Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 crypto/acompress.c                  | 14 ++++++++++++++
 include/crypto/acompress.h          | 12 ++++++++++++
 include/crypto/internal/acompress.h |  3 +++
 3 files changed, 29 insertions(+)

diff --git a/crypto/acompress.c b/crypto/acompress.c
index 48826c4f7e18..4dba59098f40 100644
--- a/crypto/acompress.c
+++ b/crypto/acompress.c
@@ -339,6 +339,20 @@ int crypto_acomp_decompress(struct acomp_req *req)
 }
 EXPORT_SYMBOL_GPL(crypto_acomp_decompress);
 
+unsigned int crypto_acomp_batch_size(struct crypto_acomp *tfm)
+{
+	if (crypto_acomp_req_seg(tfm) &&
+	    crypto_comp_alg_common(tfm)->base.cra_type == &crypto_acomp_type) {
+		struct acomp_alg *alg = crypto_acomp_alg(tfm);
+
+		if (alg->batch_size > 1)
+			return alg->batch_size;
+	}
+
+	return 1;
+}
+EXPORT_SYMBOL_GPL(crypto_acomp_batch_size);
+
 void comp_prepare_alg(struct comp_alg_common *alg)
 {
 	struct crypto_alg *base = &alg->base;
diff --git a/include/crypto/acompress.h b/include/crypto/acompress.h
index 93fa02ce818b..3ce4704dc879 100644
--- a/include/crypto/acompress.h
+++ b/include/crypto/acompress.h
@@ -593,6 +593,18 @@ int crypto_acomp_compress(struct acomp_req *req);
  */
 int crypto_acomp_decompress(struct acomp_req *req);
 
+/**
+ * crypto_acomp_batch_size() -- Get the algorithm's batch size
+ *
+ * Function returns the algorithm's batch size for batching operations
+ *
+ * @tfm:	ACOMPRESS tfm handle allocated with crypto_alloc_acomp()
+ *
+ * Return:	@tfm's acomp_alg's @batch_size, if it has defined a
+ *		@batch_size greater than 1; else return 1.
+ */
+unsigned int crypto_acomp_batch_size(struct crypto_acomp *tfm);
+
 static inline struct acomp_req *acomp_request_on_stack_init(
 	char *buf, struct crypto_acomp *tfm)
 {
diff --git a/include/crypto/internal/acompress.h b/include/crypto/internal/acompress.h
index 0c0d3fc8a9fc..2d4d302d1b3f 100644
--- a/include/crypto/internal/acompress.h
+++ b/include/crypto/internal/acompress.h
@@ -28,6 +28,8 @@
  *
  * @compress:	Function performs a compress operation
  * @decompress:	Function performs a de-compress operation
+ * @batch_size:	Maximum batch-size for batching compress/decompress
+ *		operations.
  * @init:	Initialize the cryptographic transformation object.
  *		This function is used to initialize the cryptographic
  *		transformation object. This function is called only once at
@@ -47,6 +49,7 @@
 struct acomp_alg {
 	int (*compress)(struct acomp_req *req);
 	int (*decompress)(struct acomp_req *req);
+	unsigned int batch_size;
 	int (*init)(struct crypto_acomp *tfm);
 	void (*exit)(struct crypto_acomp *tfm);
 
-- 
2.39.5

