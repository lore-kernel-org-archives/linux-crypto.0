Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370574;
	b=WRsvORTTi9cbBluPhF0ndiclnxHJisrHY5v1NxWT8MBl0EuwcBgs0JSF2ifW081fRY0U
	 YfK/2Ry1FWWLZiNNpXj4qJqj8q9KATLw8cVxiKWr1/vowjU1L8OA9Zw1LASMBlZR5AtPR
	 GDNTHHhRLW0KCyyzn4cZRBnudvgL9YB8AqOgFzawFD3Ythyr2tdWY/Pzqp4NY6szEWxT+
	 6ijAv5Vj8J//79qSAUg0Ipqh91ANnbD2iFinjgaPAldfeDkZIo8X4D33i5qUgL08HLODx
	 fm9pzPHUBqjGUWuHZbFwmw+XFqz6PA+rFE8CB7BEos8OmyoM4+LIbQR5xTabh7TrftA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hXZL9q87JBeEBWzxpYsR0EQsG1s5Y6YU4HNjLRPE+fE=;
	b=bg6piVDlWHS063N2ox58fvj5h5GiCTqfQsSG4NNtUXd/Wtf5MfSriWZSNHxY3QIxsg1O
	 bnXBW/SZgTbySLgf68G6oFEF+9uG0N5n6+bWbUCxNcWmScJJlezLXHqR3Rt60GnrL78YF
	 DDCYp2pzI0J3zREG4tpY8bdhIFoj6UXHLfJf52gruj5qAx/a+/k+zvnSczaSKC60+W8gi
	 2UE6rl8olJsm5ItizskFOBRe1eRkMWWWRMqrDbeG4qL+QGu4RnZ9rJrrm7ys/2xH2Yi2G
	 s/dPzBstj1+fRFg6nlKvi5za12WC1gkjj8ae3zXt09eMmUozGpT71Syoob+J3kda+wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olPMoH8u;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9AF6606A33E
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 11:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9AF6606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olPMoH8u
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38d03109f4cso198240eec.0
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 03:22:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370573; x=1798975373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hXZL9q87JBeEBWzxpYsR0EQsG1s5Y6YU4HNjLRPE+fE=;
        b=olPMoH8uof02ifaqOI8S0COTjUeJ+Hw9cyv50ugA3p32k93QlEsN9PtnXzVkq3ywmG
         qC3qIchhV0xtCDm7hIuDO3+MW4JdP/kyVOTjBWZe6GENLreYZcKHRwA77b30aDps2XzZ
         4SYN4xBX3jy9UJrI7G0ucHgPRQhRpOSa2C4Cu92fudwXoreq0u82qI8n8i8A45lReFoo
         y10kjddmJDKyGhkZPz5X1lgwrEnWG9aiWwTm5d06ENbWnM7Sh2+U8+p3872Ldyat+NkF
         Hp5TSYtndUdTtjfURqYoctNDl4l7egONHLns4GK/4hqDKXy04KjTk7K1pvi4Rw7nexQp
         vWYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370573; x=1798975373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hXZL9q87JBeEBWzxpYsR0EQsG1s5Y6YU4HNjLRPE+fE=;
        b=hdyQ6vOov9REOzoWqGwE+0dhMBkwn3B6Un5DswtCqvG3vcRbLG2WfLlHZKsOHhgtSu
         8a5sVM4Ua3UZe8FcU8SXaH6t5t6LipY02iLdR5PgqjKDNauWBh8iZ1I9YRRopTsmyDvp
         WlG/WSpafqoCMU2RpGEau0Nh0e6573R8BUHKE6KF6QzvzYtCD3hb9pk6yqJphDkoTNgZ
         PaoEX5ICiTfyrNjZ/onDDh2KbNdvOnZNjWZJc7eb3jrcLf2HhULobhiuf0+72m2JcIZ7
         tdJ1RixczKjnsY6GD9aBOsTqz8o4XqppPz9U/zN7JVPC2qeD4EeNhYhjfuKzZV7tmrhv
         xayg==
X-Forwarded-Encrypted: i=1; AL+hErHykyzxCtyz4UC3UvB54MVe+2vlfNFLdlK5SL04GgYCwZKekg4BNVpoiVOa9t7SFWP+ZzKJsfe7OHCUD6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtyX6l1aDpaAdboX8qw5TnGHUezd7nSvq1++cqf2sXNKGvfxuw
	z/WarDEoDysPyYU3oFaZoB/oHXkItwVsPmxut676Mmt/0PgGeZR2Y+Hk
X-Gm-Gg: AZFdTZf/m+YxgOaQkx1vVcaa71gJXNSpcU4V4ot3M2LWnGaq6Qs64ISXp+D+I+t4tFO
	g3OGshQZwTmVbzDoj0g2ZNHCgfFQKjAigaTcHIzMGv8drmZPYG4pNdawd2IOYs9fkAag4ZO+R8m
	FXNeGopvgdqxGjXyLZj1rir6t/a9ItlrCTAoR5zSuZS/62S1sEnKeId6y6Irnht5uO+Tz5vsR1h
	WgZ47TZXZiO4VWyaWTfiESniyDQKFYKOew5oBUkw3N3nlb7GEmoYqo6ORTcNSFk507mvqzwD9Ne
	lvLxNgk2KBAbwkUOZ23YpSyNrVqyp/LHgwk+GCMpWOQV0pogfP3Vsv4mJqsI2o3l1Y2ZtXyitEc
	0d4DMq42oz0m/cuxwpvkJk+NZwEADbuE/2RsbQ57P0yIs8Iu+/WXrkYftCfmr3VfVlVkS+OOtyc
	Q4Oldwfewl43KHt5htkTVi26PpcVNs6SqU/Z/wCfCnUJyvRFWzfZTSe8tp42nFbS83/zSE6eEC9
	rL76dyHfT1EDUfZdJrqL3zL/aCTUFXLOtwT/uveyEgRyJCSORAJzzXAPhgXVhb+oePdBBzk7kiU
	4+BupQZQnL/Ca9hSfnTR1GbKQrRFnWUID4cA5D3QlDVwKFMks+HtmZM+LQjDsNk=
X-Received: by 2002:a05:7300:dc05:b0:38a:37a4:c403 with SMTP id 5a478bee46e88-38b18206227mr25358988eec.8.1798370572822;
        Sun, 27 Dec 2026 03:22:52 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:52 -0800 (PST)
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
Subject: [PATCH v9 09/10] crypto: acomp - Add API to get a compression algorithm's batch-size
Date: Sun, 27 Dec 2026 03:22:24 -0800
Message-Id: <20261227112225.32140-10-kanchanapsridhar2026@gmail.com>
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
index 0eaffe6dd066..bfbc38de0ce5 100644
--- a/include/crypto/acompress.h
+++ b/include/crypto/acompress.h
@@ -606,6 +606,18 @@ int crypto_acomp_compress(struct acomp_req *req);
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

