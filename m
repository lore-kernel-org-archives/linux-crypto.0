Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711843;
	b=BSLnfVBr8d/M0Lw7msXg8Nu1k7Ur9EYyikvWW2HNGfXURuVNtiaxTnkE4I5QYYgGa44p
	 Tqtut8GnjkML1PqHunUygG5KRPtErfJkau4wr5Y7Vp4B6xCE8vtGRHaIBawPIXPr+zkjy
	 CIBKJzBcHxeFa9pJy9WWTRZVAHgccrKLkzFE35vJSSwurGxwF8K3or45i/cWGl19WaLwq
	 RMf9HbwbhfS6wszmIdeaadbdqlSklCsgmhGXSIiFB/kPytOBqHv3+Y2iy4DRY2WhbzzY5
	 G2UCTAEvq4fYIBehJyjoIJdfqqcj9J7uF+Do5N6aBoy44XpLomrJS5KlHP2L9gOdPhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
	b=nkU5LYjiNKqh+xS2qQxmEddwZsOj6uYx2JGjOpsVOwI96aOjgap1vg3MOomBSJeAoahd
	 70pC38c7DSQB6SlMFe3oxFDJPAkXncCa5DpCzVd5q2l4pKS6T7QW5kjEPCv1hS2S3iof4
	 e5I2XtP25tjT/i+7wppGDSayTL1T8jQT29hf5qZYDtMJwPeJAp5HtxAlVY+Hrtcqjf14i
	 t4JGtrZxwR+BVa8ax615cCI7QsSLlbUFhwevjLsjxPcRfTuXumIzrW2QXTlbrwoLTBjjy
	 +9N15Uy6mZi9ZLC5/hWPXWnDc3jNtafN2qqynlRQjNEaI7x6RMyleSDgpolz62+Z7+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M72c7Nz1;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 139AC606A684
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 06:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 139AC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M72c7Nz1
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38431138772so5898241eec.1
        for <linux-crypto@vger.kernel.org>; Mon, 07 Dec 2026 22:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711842; x=1797316642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
        b=M72c7Nz1fBzm/95iThsX0fMhGhSZ876k9WDQA/xSYnEzhq3io1a8EcmBHVpS+V4M3f
         sshWkWnSzAvYfg09/XvtabFj1mh6ps/bGkO5tT3Ijsgw64mt8/IPTRB6PeFyABbzOCJE
         b4hRGgTdbGjNAQ5+QjiQq1g3UTVbL+2OsxoAYAXqt6Rm6fJJ21m1OhHSkcK18J3jxesC
         SmjcshoMik0PyxtOXUPbZwg1WFhQ9Z7n4jaOsZVnc/x/kdIahl5xHdJihSIIy3OUebDX
         pE8kVAlE4RYpOvZQrXeqCI67uRTpxvBCPuGvJgp3xbUe4wPhrzIJbZWfvi9OQGuGjYtz
         gg8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711842; x=1797316642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
        b=sPrUSZFwIfjmc/5XLiNefXoIHA42LTn+vXYE0SIY8dfmbrfG0tZChbHRTIUxlDPcxu
         /8aTlJDLeDFJvujhRU3tVaaxvQcOdbe4HCYOJAvzLJRlQIHRMEsldvVOsUE/jM/O/SiM
         AVafRNOkiAIR4TIL0y0HG5maE+6xkUZz5zy1vp0yNxGACVVUXDiLwcHi/ehGkbO/N5z0
         A6HiMhH7nxh+WY7vFf+GfXulk/CkqTTfbN8ts+BQKgX/czJY17d8/GQdqb+fGlb9qsR3
         wiVkLKZu2diNwQOHchB5RprSebiIOAx1nt52pawNcJpb4tSNYmPPcgXWxnxD/FEg5r3+
         AT6w==
X-Forwarded-Encrypted: i=1; AL+hErHJ/KKpt7wNTWMwG9KKlmPCJmBrDzX/NjSYVjCw2k1/AEUTYIL5gxEu5rHYttUOb98OWx3GRP4qXtFfwWY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPNAnGUYF8TdkskXWShWo0Dc8SvdJvPyS4vmWRilcPMQmJD7aC
	AcIK21U+zVulbagcmZ8q1SiChXVDoUg8qZzCJAfzvFFpL1XnLSPbVt2D
X-Gm-Gg: AZFdTZd48vKpacp/qrMVgmyBQ1neQ76OZe5m1hnadjw/9QdfJd+X1CnNzX9nav/N399
	cJzKc8BCQ9ViqdAHu/a3l2XaJY7yAE/U5lfjk2fIZ0jIMZOmgo2XoqQQYILH3j63JBzkdpAr6En
	Q9coqBY3oFo8AMqi89F9P6TgkfrkDGYnWHw6IkY48oZ9Mob5Y/ALSPzbG7d1asayjiRq+Mvm8e7
	3Vrm2kTv33077EQmDknNUD9vLvEUf85NEXPqMoykR4i8mAKeDVCmq+jU4C8OOYGQ1WuunNa4ppO
	wo4PA5yt2xyMMX27co5UVVV+EO85B7wmJ2Y0zT29tR0qtGy5EtSVnauI9ZaSWxZMbgD4jSRi9c4
	Shdc2wtMBEk307cAM6ZRVjR6d+XkIqAmta+grtL+9q0iDs8H88Zegl0AC1IgIIPGBjuxw94TJk6
	C3uXcFRvqAN4v+LxYrJWHJVxv9k1mzWgeAnwX+4DE7zI6LKSu7561ISSmA1nB+7ItjCEos3sAIo
	5KJnifXtS83fh8iyv+2f1N7oTteWEG43xBavKRMuqP4mKIWYI1nRMiZP7EIQEdp50nrf5wORp19
	D8aTddEG3b8ywen0BeG5KcPvNz2jmK4CYSvFgUZb0A==
X-Received: by 2002:a05:7300:599f:b0:368:7c2d:a612 with SMTP id 5a478bee46e88-387521552e5mr12183482eec.10.1796711842319;
        Mon, 07 Dec 2026 22:37:22 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm5068867eec.10.2026.12.07.22.37.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:37:21 -0800 (PST)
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
Subject: [PATCH v6 2/8] crypto: acomp - Add bit to indicate segmentation support
Date: Mon,  7 Dec 2026 22:37:08 -0800
Message-Id: <20261208063714.20814-3-kanchanapsridhar2026@gmail.com>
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

