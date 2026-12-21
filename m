Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835389;
	b=tZ+PcFFWcMOpDUYjtcuCDhVqvko0Z8RZuT2ajzVm2ilJd0qvjs3r7MVeGdvfg1XijDct
	 rva3sXYzDiqAVqNtuUpSBXDTXTeyOIVuz3/7OwL6Ibz3zJrkF10pQ4qxwMa88Ia3gkbH0
	 rVijVdbx+m7QHmddosBgx+DYKjzlgAxX9I1W9CvF1Cnb5bHHYCKnfwJVerkvX6jHwUHZh
	 iZ7nNYlQ2sk7E2hIkaGn0lQeRjhutXHLoWAUEF9+9SwhHJ9N7BTKcmyEvb/iuz8RGFUkN
	 mSKCVubkUDI/oxFcl2vGQCDQYDCf25uE0UkhkycjV4QWeSHJqQgZ1kW0sKHcMw5db0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SDEoWiTJavwjzhLyZQjp2DXGx3slf1R47Bgq4MfachY=;
	b=n0zehLaUDHTjhNUXSSaE7LiLWy6ECbO8lvDUvCymwf9Et0Fn/wJh6jSzaVPVqvIJ7U2I
	 TJVSN7g71QTBsju6v4knqrl4iE7FniE3nnXisbBuHLlX7t1p5w8gIq+XnXj8BvNCo2a+7
	 iaixCR2j2DrAhwDXR2bKBYDQR6MlHgVw0zvuG3kvGwd7H6sfBJPJtRbljY89D5wsxzRVQ
	 llH2iZqO7e/TtYhelrjfHvJsrPuFr1wK5GgnTPLetm9lcpmCUr24isKsR0t3rzNkuNUdl
	 n7q89cmQbaUwz6zuHi0jNKhFtESaR6CDSDnCiKVBwyQ+lmiLMU7m+EDvfXn4ZKQLywg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vBSm0Gow;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CBD606A336
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 06:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08CBD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vBSm0Gow
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso1932116eec.1
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 22:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835388; x=1798440188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SDEoWiTJavwjzhLyZQjp2DXGx3slf1R47Bgq4MfachY=;
        b=vBSm0GowwVZHGFbZl4ugDNpoTqxqWeIqT9GXJIyFLaNKqOS8xqGYzWYEqLIzGC35o3
         XchEqhlXAX+5mDdVWMrGQCZmX7fG1QCrThkBRco+HgDzu0s0baZuel3W+BnbrItUZ+0H
         xw89JjS3IKxOHYWNyL4enzapw6x4wJDw1vKnaLfyjTKcqmqfxr2A+IjMxZl90XDrcktC
         kHIk2bxBJkMC1XFaFJnsbqNaeNNoAOFnm6B4HbSynGgATUd93Uv5+MlUO8NluzKEOtOG
         u+/kum6pIvD3fqf8cyuSpT6ubXAmu38eHu/KHUQzm970aiaPiVJybT55cpT+UpE/th/t
         S4Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835388; x=1798440188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SDEoWiTJavwjzhLyZQjp2DXGx3slf1R47Bgq4MfachY=;
        b=METbM1bKPi1xkYjBZXjetQk6id+aGlpp+M3fGM2kE5Pvg5rDwMJD4izEAhk+E57A5c
         9kEC0YanfFk5on/OnGTBMJjODrEvg7rkWCnxzp8Qk7aQX9/3nrANYEx0O1UvNFSjI04G
         n8zQuU7MNzBdpYXtYUIOY7pkQ0nPomONLYMsKacYcTiFSMFF3qsnJFAAibZjbUhYDYb7
         /cp5A4CAmrdbL59P9AQSbnYtt8xhefo5e8MGaOeU5UWxu47gYXCsSZYaZBhVJWXsCqpt
         3v4dNUPMJpGxHDzjCFssehg2oViiKtwEzs0q7E91Gh0/twZkYosqId2bH0+aBU6ELGSb
         K4sw==
X-Forwarded-Encrypted: i=1; AL+hErFxbQFXE9dO9lctOTyTQHHrgypwx46Bgxx8CeXHwOLM7JAeCnlk55xd9TTDEZYl1C/RrMMzRhTQ/k/yxcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3wE/FaodcpKSmvdTHzr8XAZve8gHL7F2OjpNCw9k1ncCdOpm2
	cw9qzPMoAjgirMmwvVDNVGzSgaCxzQWn+clPGjF19AHcf9OQX4IutrIZ
X-Gm-Gg: AZFdTZcWytfdgITZEuU9pcmxnSbRsJOb9fMvMpWOwowh3l18qUonshPydQsN34wEZAc
	Abz/ah604jBpH95c/wvr4WbNfTQbSZo3kf1570I7WKlSMaoBbQKIZYYWm6wAVg5vTHAM9TwsLRl
	1FK1NAKKZh50lYdUy3Afq61bO72pcsDyi8eA39PldvRG0WT/Wy/Q7BpQ7ZTUIp5Gu1n3y2+7hO0
	TRwmHnVJUlwaEgKBwRW6jZm5QOozcBmvUhJVNgPA7/1mNpSreQrwhHneHWyqbTrCVGFSOrZi5pG
	6qh1wkaeuhw4P6H6dau5A+8YqV/N90AOTqhks7LfP/2AB99iOKHIjPOYknhapjlcxSaG5s6STIh
	EASlBTgQCHbyj8dHNVU/zrlKbe2pFkAE6+V8E9g3cCTfNN2g1ZMIAeLxuXGOCiltdNhgLpl8YKj
	sYPbaR0MkT1PUlxn9K70/fG0U5h4ls2G/kYoETfZgMvBzSczMEZjBEYvVPbTnq1KXFxrVIaR4vk
	2v0n+U6o5bnk9S/WUrw45gyzJSuIBw0+gT0S8diKvFIES/6e7fSCbLVtmwORqEbdPbioktfMKm7
	1F6mAJtmgrZJ3kO0sWGV67rsjz66SIuXS8/4Rle8vNivh7hk+Z1uyssZ+Paln1c=
X-Received: by 2002:a05:7300:4307:b0:38a:c0ac:7432 with SMTP id 5a478bee46e88-38ac0ac7606mr2668163eec.19.1797835388095;
        Sun, 20 Dec 2026 22:43:08 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.43.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:43:07 -0800 (PST)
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
Subject: [PATCH v8 09/10] crypto: acomp - Add API to get a compression algorithm's batch-size
Date: Sun, 20 Dec 2026 22:42:37 -0800
Message-Id: <20261221064238.7333-10-kanchanapsridhar2026@gmail.com>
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
index 738e7fcdc955..a471ef782507 100644
--- a/crypto/acompress.c
+++ b/crypto/acompress.c
@@ -360,6 +360,20 @@ int crypto_acomp_decompress(struct acomp_req *req)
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
index cb1da5e8dc6a..b75060ab09df 100644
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

