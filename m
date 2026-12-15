Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324154;
	b=hEObUK6ibqnBnDdKieKAG1ybpnMH1kHHUkX75GTW0B3bD9lZ1RNTnvcTVvd032F5bkpp
	 WRZGlsLUSXKguKLI5jp7Gideu85rRXq3hg3+hSx4hEQV3AgSNZ9LDRTdAWzfCTSQ+OyJy
	 jkFZxFptAkAhUDlzTYnt/clK8FOyNTYMtDNCrhEvn4u0FDuqXe+0z3wHZBEI9O8BVhFAW
	 CKfoOju5YjPLqJThBuImmoWdjgqddV+zFA9DdKWkIa90+UI/N0aMba7a5NEgCnZWKwvTi
	 OsEepRZxbAi+v0c4Vwrr/TgGP9Lrjw+fbSJ84DgSUenKbCiBdDro3VPJYVDTk3S777w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
	b=prOdPaT0dYEaxkQT2g4r05fgOaa0+U/jwsK1HF/meOU97a6yYkeGyMhuTvLE4dpP2Id7
	 CyFnKuyHHi4OywMbsj13DCIOWrmclclQ5Mfmm25+mrqmnZ8XE0UpAPP6cxvEUNfeHMoI1
	 PokDxL4Dwu5PKdT6G9ZKXGYpmsUdpcu3z3e1BScrWFYEZLGcJ2D3sQdycsK4UGwR/yrzy
	 43hDfYT+rw7kk4TMP7rYan5bv/bKRymGy+iAi0biTNIpTC6ob1Jp70yKWw2Im5D3qypcA
	 rTjkBGOoOvzvtHIMilcQI+lvMdANr6OLoWVMjrTJ4nJR8u33sy5GXk+awZ+n9331M6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRQZheTx;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B14AA606A6B3
	for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 08:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B14AA606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRQZheTx
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-15ea896ddc8so640400c88.0
        for <linux-crypto@vger.kernel.org>; Tue, 15 Dec 2026 00:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324153; x=1797928953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
        b=nRQZheTxIpwFT9juM/0mHZUZArxEKdKRiDBq6C7sZxv5apsIvlrnyIphAdO5mtxha5
         GaT4EBd/cNKPU4OUKe9dx+icT4O9CFTO5zo3leqew5ZMG3TUoIU2/LS2S/d0bTGhnLM9
         y/mAqYtvmMyQalV5NO4+EeEG6ZiZqPVoC5x2+wzfPE8w/IwZqGGOp4po9EcAxFFZbs3B
         Aen/ICyftUPLTcrfcI54dMzTEohbdknGigijhrPgQ2vKvjv6FdEW2Z08tzYlYRvSboV/
         PqgWUd1caoPBsWxg/e9cYLt1Kuitq9mpB13fGbmWec5PlwMUhrhDEpUNEKTThm3E9W4l
         XUVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324153; x=1797928953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
        b=O9n08V9jk+lnUGLQPp0s8nTewLoh5qbf3DHXDJWTqiLPRhPvVA0PfFq7Za151urHHN
         cUwkLfOso9cwq6v2jpIch2GxaOvqTSDSDa+73Q6lAvvoqZSgyFq5XX88fVJY6doE2g0D
         nd1LHwWOcrCox0ExbUo90jn132fULXKLpLXLvtqOuhsmu8XeaX7Ovumpd/+Y8ozRk9SL
         0Z8uvENbBtyyHZm69sWVGjI0UYD9rjFIjjRdZLB1DnCKHGWxYrNrQvlswuJcNrIy5dK1
         KAj2WHp3d6WvCdj88Rq097Snwgo0bSwTSnbZ5ZU7GCHNGM6oANfEZHZf8qGjnnh1drA+
         t6EQ==
X-Forwarded-Encrypted: i=1; AL+hErHPMnHt8Zl2/ksouYFqncLG8h8uq7MaMiHCu4kCpjc5Fp8YM+io7dPD4x+M8rzfcBNtn1ZzwCON/FicnqQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/EsD6n2fgkuWsqUAecLWxyUvgjZ8qnJ66DooEb5PotJ3kYXp9r
	NR/1oQXmzCC3C84PfyDYJRYi/WDt24UuyzquDfAGoGMJt+WtOj/LLkjJ
X-Gm-Gg: AZFdTZeOQdShAW8n4QwIC3O8MNLcWv8JmtSWyt2sXTrTMh9BQqNWnprr0oyju7vpCqz
	MbsjyP631yq9iA6fgPb0dpn3N/W5tk+IGRnvnHk54soxh7XlD+ZDBLYNXcZrJ1bmI3Vq2Bz+/Jo
	rf4PsB2wxfXvO/u8vLnxykpk0PvbLf75rQ60qRIShwoG4tJeS17p5/jNDaWLamUFaLkOd18+E0d
	pCc3AZ4NvjW9d+enezPm/yc/d3dflgn4WzCN1IuzdyS3aETg/0MW/UdhNcruyoXsURqdMl2z2sj
	B4riyaJN2XWIAFd/kHRedMQfKgkYHlPMJMc5qH+ofHqbLz8DoiFsvwv4i+VcxwQ1gh9lmuLb716
	zABEe2+PrAXN+Z4H2pC9P3vOGb4+JALb/9+gsIpBeXQGvDdhuzu7o3RnzYQn83Hvoe/Bmg00uNB
	lUBH+0UpaWqmhT/OR2lccQQQnk8/Vm38GdqKny4j4Y1jkLxIiZ74leO5xrjlUaaqPnbedeX8+O9
	GfqGQ19rfysR1CSieTH+n8y/upxSut7DDxBuiLrWzYF9x1U2nN603ygkDPZXH0GpQXn6qN/mJWT
	CVUgdSNYyDAZRThs5iRTlQ6C5JlzlTnzw8WDLl/FOA==
X-Received: by 2002:a05:701a:cbe2:10b0:1b5:dc3:209b with SMTP id a92af1059eb24-1b6252bb8e4mr6773861c88.22.1797324152808;
        Tue, 15 Dec 2026 00:42:32 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:32 -0800 (PST)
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
Subject: [PATCH v7 07/10] crypto: acomp - Add bit to indicate segmentation support
Date: Tue, 15 Dec 2026 00:42:13 -0800
Message-Id: <20261215084216.426-8-kanchanapsridhar2026@gmail.com>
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

