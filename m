Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370570;
	b=lZR8QO4+xXPVC2hF6zUwQuG4WJP2FmSjGK0J29fAyltkFlLeZd8vi8tiVbYJIOBbS7E8
	 x8XXrN1rb0B2Y3VcIBmfPkXCZNaINkQDnr3cyxLxdn/gRK3zCIM1ipqZuk1RtNwYq6xR8
	 aE6/TuLtpVlWGctB9QnwwlTEwRTW6+HbIjsIusTn7EUYfFmrLwh+TImIOY/ExdKAgvmEI
	 fS6vvqIloii9/qOq4ptb0JnBioUq+OyiEKYJTVP4kRSJBmCVEyqBex6kmGxkRjgGhaVyj
	 MQVDUliGi3vOk2/L38CNFGnfVdH5+efSLgTwWJEaO47cb17nBbr4aZvZet8M0znynHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4lJUqrwd7pNpV/q+ZMr2+rIN+oapA4TcgyBEEIVMAb4=;
	b=y8nq6Jf67PlJqPRSilyHFfha/U7c2485hHSbfLNCoXFQ24dudhBL59fyTyLAlDCTNfHV
	 3aBQHHH4zX5UyPTUOc9wTdz9wlAlI4ovVYRl+xK4rPQQm49fKRPlk20t4+cDbYY9fZTsD
	 DyHeTtvitbP9HxACBEP1+rkwFSV076bDikxVpYO6K5kyv1v2iiiKCutD+FVEZvogbiyxk
	 A4pQF9D9veBORZoyjdMNudgMzFAfOP/9Cd6BDwiia79EHjedR8jtecJrJEYyRrRgdbOvh
	 a4QxYwrqUe8Z2VNhrgbIrmrAKVY3OnpSSVsC57XLE8iqrOD8eUYMWr7HIRPNtdvNF2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGGy9UGv;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85685606A339
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 11:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85685606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGGy9UGv
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a2a394335so5977145eec.1
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 03:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370570; x=1798975370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4lJUqrwd7pNpV/q+ZMr2+rIN+oapA4TcgyBEEIVMAb4=;
        b=EGGy9UGvioTgx/PTbTVYzLQnHAE9lHMEHLZ78nxVCRHmVZ1dpXGf2P2eO8JWsKoeF8
         AHUWedVjG6UY9K7FH63sOx72D4FqsI7nikUTo9ctLSPCyCAaz6JrBomkHlx5JwE6dfZJ
         Ni71dfkq8169nMtglsthOgwJbqB9atz7pD6SfS0lp6JHX2hnNfaH7ehRGmxiMlAD7Bas
         qKlrYEeO6XVhv+14dFlBY1rHiCpw6pJBPC8LipJ9be6cZYyaJsD8U7bkFhQWQvQcwy+0
         ZUA4pfpuFRP2iZGJrS7BkYxs5lJcix79LRpfovb7xRVllFIkZK3Hk+e+2yn76AI1SXsj
         y2YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370570; x=1798975370;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4lJUqrwd7pNpV/q+ZMr2+rIN+oapA4TcgyBEEIVMAb4=;
        b=AS/Dvdi6PAIjxLBUZvEoZ5ASrePFsl4B1WWKtm3jzCAOuixyxLeSPwtZcL86xPtFRM
         69TeHpe8QUMKPKj/b8m78ooL4aUHGJTDfQH207vMoXAEIw7fBAbG5BrUM9NNp/FxSN/j
         oaEX5vtTMxfNCjuIwcYNAUhTH6m4NPqiplihfhdGurHgXUxM0D4fE2JIFIVt2T5f6ISa
         nGoY3+NhLPLHgOKO8lxU+6aBWdn2DPtZuqv7j4Hml+fSv+jCTnMXv0Uxaq04ogsDm1Yf
         9bD9w417pv+9+QgYepm1KFgBCTKWNYGq4qJC9hDp67VmganNoHbdhxYerJf4Zcd2p6+c
         nsYw==
X-Forwarded-Encrypted: i=1; AL+hErFoosl+zBc+65NC0rsKoC8eNHKaX39sxA2TRuJAF7bxLxbLyPV7EmhoJW5Jsp0X85SCkUD4i8rhDzAzYFE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOoN4vtCEZ7YVb0ucuV2b2QSISHPfkcLGF8EkC6y7ItOhJyvrG
	osozUBZty2Eg1LnR4DD9s102CVex7tBXGlhmODdZIF9LEH8p8zCQ4Lhp
X-Gm-Gg: AZFdTZd2FcZGR0UC5MAmeGmd6jwapI2pXUyFSWd6yjY0+4xX/NIjfXpLUuUItCc4419
	rDN01qg7pcJ7EoRHjcq26tSjFvdfZB8uJtweRn1td7cxQbUmyedpaGzaQDHB3UaqO23aB1t9yKv
	WELIwdnlSOgR4ObVOIIma+X96mNiyKsBb7SU+xgMg3fCpgOgDy9M5jcZxxCVPBmYUYHLxuKUHNk
	JaY4VPwq0ZcmonGhLxpnYy9NzvltejAw0YzwsfVPJUEsz52Ud0oofqb5cUVwMWwVKAr4TfK2kEs
	em1o+OETEyGrLq9rCxx4Z89G5HeN6ax/lIGlCjRm/ENPnef9W0kvEaU6MP+naXnPkToRxIN0529
	2xmNY43RTB6NBnH2N6gGo1tZgh88JkbbKOQzKfdhZnCZAR/uAuwkLUmY3uLVoWdc5le9aE+gjdv
	i7RnX+pKOqkAcCIUtyAblW4m2R1VxTEc4swj2TNnvU84y35Xa85LecwBPpwyBeTPTx3M95566JN
	ZukswTAEd/nW6qD0Ov5gwvlej8KrpIXvo9teGxEuqtjgZeTdbGbIF2umc82huEAVEtkvcYG2KZM
	dggwhMqJnJ2g3xumpaToBzdGDwZ74nFBS/D9U8l9/3+AkdjFTtPL0nvuxoICEkkG8MO4wdJ+S7l
	aN5BIN3oN
X-Received: by 2002:a05:7300:5b88:b0:387:4c40:b7a0 with SMTP id 5a478bee46e88-38b182a9d4amr23274094eec.14.1798370569590;
        Sun, 27 Dec 2026 03:22:49 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:48 -0800 (PST)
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
Subject: [PATCH v9 07/10] crypto: acomp - Add bit to indicate segmentation support
Date: Sun, 27 Dec 2026 03:22:22 -0800
Message-Id: <20261227112225.32140-8-kanchanapsridhar2026@gmail.com>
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
index c50697b7052f..3020b670ce00 100644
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
index bfad00a1339c..f06441c8310d 100644
--- a/include/linux/crypto.h
+++ b/include/linux/crypto.h
@@ -138,6 +138,9 @@
 /* Set if the algorithm cannot have a fallback (e.g., phmac). */
 #define CRYPTO_ALG_NO_FALLBACK		0x00080000
 
+/* Set if the algorithm supports segmentation. */
+#define CRYPTO_ALG_REQ_SEG		0x00100000
+
 /* The high bits 0xff000000 are reserved for type-specific flags. */
 
 /*
-- 
2.39.5

