Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103446;
	b=2IVQty+IlE7zndJsN+rKy+HmMRKlpQzRHzM1dtbJvK8bnkGKt/BINdHHH6Er411nC4XX
	 7N43Murgk+W7Jq3VHsKMp7mTAHf/aXpdZsW1mx+1ndvhDTF1nd2Qucras2+w5MJvsuoGg
	 TWuf0dQ4EdylXcHDH+ZX0qA4qUcYKJUGFuaJcws/qgou4ZXd15JIzQBMx/aJPWWBZRKjW
	 Uv7ZjKzE9NLkdTSA0nO5V9f5Yva8/UZ7Bz/D2Tf/Pjda/CKsv1DnMX9JFX2GUZPA2Cbg8
	 rBlNoZrnRQUwJyuvzI6HcpUB6o8PgCGOjfaO4yY9BbJ9KKZ8vq5Os+ePUQG86GqRTJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
	b=chH084Prk8QGHweZdHRuVtgI6+wkCfGknFLycx+hU91nTjRa8w25hNQatyDEffGRS6H9
	 18HvNpYEr6fg7gbza4ykEiNx8QPMwqNDgLtLytVlWYQZs1uYd0Y7ByzTRV+/64MzQ8Qch
	 IdPUx6YutmqggaGly9TH7NunRM1yjU8s8Ur+rf98cKTzGS9PHFpjw7Tcg1oPOX0TqlB3N
	 Bf+214qp7sZgd0qHfqVj5TmYqcRPY1QcS4KUX2dizn+dqJ/OJ+zsFWi2e/fxo4RIXfDSs
	 F2vvmTwTis6ZfNLDsANbKAywsuG0ixN1Poim1/U0QMANpgQySwA5jgDcfSjIb7G4I7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bl2D5mSP;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46250606A33E
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 05:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46250606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bl2D5mSP
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so17299755c88.0
        for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 21:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796103445; x=1796708245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
        b=Bl2D5mSPDVQrH3/Fmg5sIQlBzE06zfgVKZHVXUmF3qA58g17kHiTC1SBf9N5axps10
         oiRl0R9LOch+psu5Vn08oIdoCdhFZfuFM1+EVWPCV3r2OnKYjIWpXgNQ7cUh6IdsvW3v
         P5Qfh3GqS61qeajvKOvbZ4YRbpnKmJfw2SKw3k0sYJarb3uOCfCfBKZ10XjeHmmMyS2Q
         5R9hwpbE8aTE8A6F1ozXNEBmVorr6+gFaGR0PfixT/rzv4loHuC5T2fy7/QH+kCHc/66
         Rs6XZeQTEfID+wvsdZ5ACguSZn6H7cX8PyMvVL4dcGLint1pz8SizUEwHbJHP546PhNl
         KI+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796103445; x=1796708245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
        b=I6/1c0VtENPu5ymNi7lFmNcF72wqC1iRYX91bZL4ogMnBMQM7txHK5O022A0Dh4ULX
         JlyMin+6oBbHRS5xo5y4vx5WzV5ErMs6yCKdqmJkqLhsGPyaz5VhVFlQkH9jf8EqFkO4
         DiotMc8x2zB0KySXYLqRUf7FqxFBzbNIaFMjN9Wz3TDqZFghgipyMSsFWkBnzRsQGO4d
         GlT9mX2DLWb2I6339BMiTWHTeGR5qK+4JBLmHl06ZJHOmCK8SmL2dr4YpmlEfoYWRbcF
         35weZTGwF7w91yGYTgfJCOIVm317kYmjhMloYfSifdi8nlkqWXUq3q7A9qcPESkUKRV6
         /iXA==
X-Forwarded-Encrypted: i=1; AL+hErF+OWG0A5F3FO0UUZ/jtTMhAaecS/nObr4lbABjhyOIzh1W1+keMMnQiLEi6CT9n68DrzOCKSos9gn/GEk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cotjhzkACbhAaJw8SIAEacO4gdYVGxLBeRCAASNC/5aiS+rZh
	ESNMDzsscXdX6K4lEtlexBo9kIOo6S8wYPjLFQ4ck9hJ8bCGtuFN2e5i
X-Gm-Gg: AZFdTZf0opCz4Ro7ZFpPPh0l7Jkj2dmQNPEC2OWwNvx9xr4g2GS4rTCsUsPVBdceEkK
	kOCRDD39Q+mKx9hL//YWL4a0EOHq5hgp6kZ8IDPmwW0MflNJoD8uSfUMYKbwvnla5xKBbWw1rJY
	Hbj+QZ9/7zxjvXuhW6AzyBbqEBLUSv/pVhcZYghG3T+cnaGH6TtOXFThhQpZFCMuoR52CtEiOgZ
	EN30UV74CfAPpuWjfozqFk3tKWnF9Cv+FAAirfWWryfvZoVxrXlCiz4HQcuQK1nchJNcL1J0JYb
	Mmd1zgzIhHiyjdJKpINsSFJ/rGsETsX9d+6FwStY/h5osiPDc7Ct32IVBUDKipTkgkATSDfMswZ
	DiShBByRB/4Cei7/ibbr8DakmrFTNzsD8ueR2gc7wsi1NvFf6IMFX6YBGaj4biQ0/GQmHu+0eeD
	vKoi7hZ6J8wSy1DFLOeRTxCGJU5hCIFloRNnzJKFRtb8KainfDFlLsUx5SLmEoVGT9y676PluhN
	H5fNe56thLYnDYRWwvfA2Lov2gWvmmN5/QuqzU8utfO4JXNGNzxdV/GbBx2AJTAKEoVMgQhPfuV
	4MhVqmmCjxe0D5EZnT+HE50qio0V4R3GWT/FhtY2Sw==
X-Received: by 2002:a05:7022:62b:b0:14d:3c0c:79e9 with SMTP id a92af1059eb24-1b55686d67fmr47456389c88.11.1796103445276;
        Mon, 30 Nov 2026 21:37:25 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm81183292c88.1.2026.11.30.21.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:37:24 -0800 (PST)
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
Subject: [PATCH v5 2/9] crypto: acomp - Add bit to indicate segmentation support.
Date: Mon, 30 Nov 2026 21:37:04 -0800
Message-Id: <20261201053711.8090-3-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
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

This patch adds segmentation support for compression.

Add a bit to the crypto_alg flags to indicate support for segmentation.
Also add a helper for acomp to test whether a given tfm supports
segmentation.

Co-developed-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 include/crypto/algapi.h             | 5 +++++
 include/crypto/internal/acompress.h | 5 +++++
 include/linux/crypto.h              | 3 +++
 3 files changed, 13 insertions(+)

diff --git a/include/crypto/algapi.h b/include/crypto/algapi.h
index 05deea9dac5e..7d406cfe5751 100644
--- a/include/crypto/algapi.h
+++ b/include/crypto/algapi.h
@@ -280,6 +280,11 @@ static inline bool crypto_tfm_req_virt(struct crypto_tfm *tfm)
 	return tfm->__crt_alg->cra_flags & CRYPTO_ALG_REQ_VIRT;
 }
 
+static inline bool crypto_tfm_req_seg(struct crypto_tfm *tfm)
+{
+	return tfm->__crt_alg->cra_flags & CRYPTO_ALG_REQ_SEG;
+}
+
 static inline u32 crypto_request_flags(struct crypto_async_request *req)
 {
 	return req->flags & ~CRYPTO_TFM_REQ_ON_STACK;
diff --git a/include/crypto/internal/acompress.h b/include/crypto/internal/acompress.h
index 9cd37df32dc4..93ae59623f13 100644
--- a/include/crypto/internal/acompress.h
+++ b/include/crypto/internal/acompress.h
@@ -189,6 +189,11 @@ static inline bool crypto_acomp_req_virt(struct crypto_acomp *tfm)
 	return crypto_tfm_req_virt(&tfm->base);
 }
 
+static inline bool crypto_acomp_req_seg(struct crypto_acomp *tfm)
+{
+	return crypto_tfm_req_seg(&tfm->base);
+}
+
 void crypto_acomp_free_streams(struct crypto_acomp_streams *s);
 int crypto_acomp_alloc_streams(struct crypto_acomp_streams *s);
 
diff --git a/include/linux/crypto.h b/include/linux/crypto.h
index b7c97f1c47c9..78c699ac3f82 100644
--- a/include/linux/crypto.h
+++ b/include/linux/crypto.h
@@ -139,6 +139,9 @@
 /* Set if the algorithm cannot have a fallback (e.g., phmac). */
 #define CRYPTO_ALG_NO_FALLBACK		0x00080000
 
+/* Set if the algorithm supports segmentation. */
+#define CRYPTO_ALG_REQ_SEG		0x00100000
+
 /* The high bits 0xff000000 are reserved for type-specific flags. */
 
 /*
-- 
2.39.5

