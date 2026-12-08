Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711845;
	b=aI3naDndkyxf5v+7YEs9kiwS8QcBLZkrzDd3Qpap5QhDzeCnuLyoIb6bMH789xm7eH3g
	 v93qhWZDJmmcYw6AtOmK/HUIWj46To1wCwVpddcm1VYRQH7ffR55pfGINIOZhEMrI26Xs
	 w27cJVl/bd7IOymNwQg2B4Z69K7W3dPlQkU09ZwET1jz5SocxI69ylDMOJrDcnvuKmgVv
	 rTKPbvSAGwdnx8HZY78T3dt6Y3v9HH01VB2cL+icjsoOfrwMQc15CuwEIcVwkxRFxxWHL
	 x8Fny0uT3HgRyqcP9Tet0G+oZXmXPtDmBkXnLUnu/RPeKuCWCiBTuKxSAgojg4iGVcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M9OJiTW+TcLmkpHuyJe/IsEUEPLW/RgXmwEOWO+VOqc=;
	b=4Oekw6h4fmxwBkB0etYsBrRs4aURB9uzDUmX/99rdiExHX8bxfGYdwZWrtA68y1itgof
	 vSi3VFB1MqxriTPlylnfPQQweKcB3JXx0Hhkr3jEtOh09Y+KRVv8lBArGvv+2+B0/2mtP
	 l9DBGsBh71VO52ye+0oj8ehgMeWDdat8RB3iThREP4plEu3kMrrcSb9nVSPWvR4kwukgj
	 GMcbqDcDJM15QAv1exaSFHbxd3DkLmmHOFSbEJF7W4X/u2DMpDwNa+fbKBwZeTZ/pxsir
	 XcPucc3E+1KXVJE4qXrauYcUqYj8w3UM1WNYvqHhBsfINp5fgoDApMLrInDtc+Vwh8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unh2TOlN;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2700606A31D
	for <linux-crypto@vger.kernel.org>; Tue,  8 Dec 2026 06:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2700606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unh2TOlN
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-389b2887035so246595eec.1
        for <linux-crypto@vger.kernel.org>; Mon, 07 Dec 2026 22:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711844; x=1797316644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M9OJiTW+TcLmkpHuyJe/IsEUEPLW/RgXmwEOWO+VOqc=;
        b=unh2TOlNtqpsLOZO+uEyYA5AGN7xOvwVqa32NTcHAMwgxgLozh1fKZS6c0SUKSfEjs
         l4FUd5ay0PSeFmyzMc1+dzNo6fCb/Zl/UGMYcVxt37ZmiMtfaS6BuKeyuIA3pfWtHgRy
         OMQdw49qK61FKkzS3E6KZTnQm0hhJBmDYY0yRibVy2AbTY1un3tgoW6bPXq4AtyIyO4K
         PDf5fp2XqultzRNvh1XRU2vSHCCGUi5CYpd6vc1Ayes8RRov2WNwXfKU1YtOieuZWrwW
         1iHGLjvplTfenPox5sXpPyQxMIH3p/BH+w2W+v78nn+/fn2+iF4OiJt/hloXUIxi2AIM
         ll0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711844; x=1797316644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M9OJiTW+TcLmkpHuyJe/IsEUEPLW/RgXmwEOWO+VOqc=;
        b=qV62XVqPuIEG0TaLfE6NdKca22X9/gpM7HUXDoqIV/q66/AyCG/wkXUVBM8cTtclwH
         HIlRfWCe6RqyR1XVxjAs1DAQ8AJd8OfuywbSj3Q+Ly6H+5UKHXOJiX5vXpuw1+mntnIs
         58yBk76mNoHd5vGAfarxWu+50MSWaGr4uf4Y5vsNoKo5NRhSERw31vPo99Zbr7k2KcRu
         ncZcrEkgUADbsi/5AzgXycYL7zvMmvMGgWgzGixk0wYIzOcwD7NR2Kct/c3XPuHXNaHX
         PB0zyWigcZdU6a6PbzbwGcNMEFVn9h3dp9YOt/VH2qOu3OvS5pb9rKBLaFa0sIdjx88M
         gokw==
X-Forwarded-Encrypted: i=1; AL+hErHPNtl+RS6yLdcyr0YT/hGrCJfTLCOr+XzI9AcouzHkRE3pGnWjhDknpzdPlTszWa9a7ol4YhIq5aPTMM0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8O9QnCfphx0jQlU+11szgQS+MRVSX1RUKJq7OE3/GK5KL2gg1P
	uGt/3btrYhrjnRd5NkjjyJkNHftWg6qO2NpnkHWCjyL3zdJVJCmBfTkX90NRU/MP
X-Gm-Gg: AZFdTZdTEsjNHp94q8kBcz2IHPCFwtsPAt3P2X7RM3gLNFWPwhCZC1lKMoYuhzD/CYv
	uDTUO6jcwzJH48JaHl52G2MwMG9CXP6rgSAgi1v3P0bIFqkFY6KOk7Q0qNW5saQI9DgmbNfud+N
	p7E+nSSsD/7IH8C9cJTany4D0ikmSKYv4N6A99Fq9LMTx2k+kHE3ipSSLIttzFwf2YZFDPypuBO
	E9NSf37LO0TNUO1qO0mIRa8h8WIq6poZr/XYqHGqK6KhKjSmPh6gBE7mPTrC7sLSqVxq59G080S
	f85WbqhrhYntHjHtgr78x3v3XYkuy0Av06pMrSGAyyVXLR91cBnxoxZfocFTBmJAvF+OYqMLvhG
	LaLooEGbf92cbx4Nq+oFQy70shifTmfSBT0XWY1g65uJH4i+63XZl/CtsNI9H5slgxs7YDvxx6+
	Y45S0kJ806rAsMvvHNBkAcYAQzPwzdUdmTuOIfbPtLyfs30Y+3dF5bW+dt3JIQMX8qOE4dYwowC
	trS7jadxgqZyiBBWfyW/ZJ9WPZbRThYEGK25UBusoepv6MDWdd/DGa6yhi7Mkb2CZ0yS/le6MEW
	v+bmMrbZkUsXZdq7/hCX4pd5gPz9dV17Zl/J7U7+5g==
X-Received: by 2002:a05:7301:d811:b0:386:9d31:2d18 with SMTP id 5a478bee46e88-38751e4df27mr11791102eec.0.1796711843881;
        Mon, 07 Dec 2026 22:37:23 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm5068867eec.10.2026.12.07.22.37.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:37:23 -0800 (PST)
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
Subject: [PATCH v6 3/8] crypto: acomp - Add trivial segmentation wrapper
Date: Mon,  7 Dec 2026 22:37:09 -0800
Message-Id: <20261208063714.20814-4-kanchanapsridhar2026@gmail.com>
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

This patch provides a wrapper for existing algorithms so that they can
accept a single segment while returning the compressed length or error
through the dst SG list length.

This trivial segmentation wrapper only supports compression with a
segment count of exactly one. The first user zswap will invoke
compression with only one segment at a time.

Having this wrapper means that the same calling convention can
be used for all algorithms, regardless of segmentation support.

To gain latency in the zswap_store() hot path impacted by this patch:

1) The most common code path is invoked first in
   crypto_acomp_compress().

2) The helper functions used in (1) are made __always_inline.

Co-developed-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 crypto/acompress.c                  | 46 +++++++++++++++++++++++++++--
 include/crypto/acompress.h          |  5 ++--
 include/crypto/internal/acompress.h |  4 +--
 include/linux/crypto.h              |  2 +-
 4 files changed, 49 insertions(+), 8 deletions(-)

diff --git a/crypto/acompress.c b/crypto/acompress.c
index c8b4b8589769..3a2bc42b4284 100644
--- a/crypto/acompress.c
+++ b/crypto/acompress.c
@@ -166,14 +166,18 @@ static void acomp_save_req(struct acomp_req *req, crypto_completion_t cplt)
 
 	state->compl = req->base.complete;
 	state->data = req->base.data;
+	state->unit_size = req->unit_size;
+
 	req->base.complete = cplt;
 	req->base.data = req;
+	req->unit_size = 0;
 }
 
 static void acomp_restore_req(struct acomp_req *req)
 {
 	req->base.complete = req->chain.compl;
 	req->base.data = req->chain.data;
+	req->unit_size = req->chain.unit_size;
 }
 
 static void acomp_reqchain_virt(struct acomp_req *req)
@@ -242,6 +246,10 @@ static int acomp_reqchain_finish(struct acomp_req *req, int err)
 {
 	acomp_reqchain_virt(req);
 	acomp_restore_req(req);
+
+	if (req->unit_size)
+		req->dst->length = unlikely(err) ? err : req->dlen;
+
 	return err;
 }
 
@@ -269,7 +277,7 @@ static int acomp_do_req_chain(struct acomp_req *req, bool comp)
 	acomp_save_req(req, acomp_reqchain_done);
 
 	err = acomp_do_one_req(req, comp);
-	if (err == -EBUSY || err == -EINPROGRESS)
+	if (unlikely(err == -EBUSY || err == -EINPROGRESS))
 		return err;
 
 	return acomp_reqchain_finish(req, err);
@@ -279,10 +287,37 @@ int crypto_acomp_compress(struct acomp_req *req)
 {
 	struct crypto_acomp *tfm = crypto_acomp_reqtfm(req);
 
+	if (likely(req->unit_size && (req->unit_size == req->slen) &&
+		   acomp_request_issg(req) &&
+		   !crypto_acomp_req_seg(tfm) && !acomp_is_async(tfm))) {
+		int err = tfm->compress(req);
+
+		req->dst->length = unlikely(err) ? err : req->dlen;
+		return err;
+	}
+
+	if (unlikely(req->unit_size && acomp_request_dst_isvirt(req)))
+		return -EINVAL;
+
 	if (acomp_req_on_stack(req) && acomp_is_async(tfm))
 		return -EAGAIN;
+
+	if (req->unit_size && acomp_request_issg(req)) {
+		if (crypto_acomp_req_seg(tfm))
+			return tfm->compress(req);
+
+		if (unlikely(req->slen > req->unit_size))
+			return -ENOSYS;
+
+		return acomp_do_req_chain(req, true);
+	}
+
+	if (unlikely(req->unit_size && (req->slen > req->unit_size)))
+		return -ENOSYS;
+
 	if (crypto_acomp_req_virt(tfm) || acomp_request_issg(req))
-		return crypto_acomp_reqtfm(req)->compress(req);
+		return tfm->compress(req);
+
 	return acomp_do_req_chain(req, true);
 }
 EXPORT_SYMBOL_GPL(crypto_acomp_compress);
@@ -293,8 +328,13 @@ int crypto_acomp_decompress(struct acomp_req *req)
 
 	if (acomp_req_on_stack(req) && acomp_is_async(tfm))
 		return -EAGAIN;
+
 	if (crypto_acomp_req_virt(tfm) || acomp_request_issg(req))
-		return crypto_acomp_reqtfm(req)->decompress(req);
+		return tfm->decompress(req);
+
+	if (unlikely(req->unit_size))
+		return -ENOSYS;
+
 	return acomp_do_req_chain(req, false);
 }
 EXPORT_SYMBOL_GPL(crypto_acomp_decompress);
diff --git a/include/crypto/acompress.h b/include/crypto/acompress.h
index 6462fc46f4ec..93fa02ce818b 100644
--- a/include/crypto/acompress.h
+++ b/include/crypto/acompress.h
@@ -67,6 +67,7 @@ struct acomp_req_chain {
 		struct folio *dfolio;
 	};
 	u32 flags;
+	u32 unit_size;
 };
 
 /**
@@ -199,7 +200,7 @@ static inline void acomp_request_set_tfm(struct acomp_req *req,
 	crypto_request_set_tfm(&req->base, crypto_acomp_tfm(tfm));
 }
 
-static inline bool acomp_is_async(struct crypto_acomp *tfm)
+static __always_inline bool acomp_is_async(struct crypto_acomp *tfm)
 {
 	return crypto_comp_alg_common(tfm)->base.cra_flags &
 	       CRYPTO_ALG_ASYNC;
@@ -294,7 +295,7 @@ static inline void *acomp_request_extra(struct acomp_req *req)
 	return (void *)((char *)req + len);
 }
 
-static inline bool acomp_req_on_stack(struct acomp_req *req)
+static __always_inline bool acomp_req_on_stack(struct acomp_req *req)
 {
 	return crypto_req_on_stack(&req->base);
 }
diff --git a/include/crypto/internal/acompress.h b/include/crypto/internal/acompress.h
index 93ae59623f13..0c0d3fc8a9fc 100644
--- a/include/crypto/internal/acompress.h
+++ b/include/crypto/internal/acompress.h
@@ -146,7 +146,7 @@ void crypto_unregister_acomp(struct acomp_alg *alg);
 int crypto_register_acomps(struct acomp_alg *algs, int count);
 void crypto_unregister_acomps(struct acomp_alg *algs, int count);
 
-static inline bool acomp_request_issg(struct acomp_req *req)
+static __always_inline bool acomp_request_issg(struct acomp_req *req)
 {
 	return !(req->base.flags & (CRYPTO_ACOMP_REQ_SRC_VIRT |
 				    CRYPTO_ACOMP_REQ_DST_VIRT));
@@ -189,7 +189,7 @@ static inline bool crypto_acomp_req_virt(struct crypto_acomp *tfm)
 	return crypto_tfm_req_virt(&tfm->base);
 }
 
-static inline bool crypto_acomp_req_seg(struct crypto_acomp *tfm)
+static __always_inline bool crypto_acomp_req_seg(struct crypto_acomp *tfm)
 {
 	return crypto_tfm_req_seg(&tfm->base);
 }
diff --git a/include/linux/crypto.h b/include/linux/crypto.h
index 78c699ac3f82..0628b62e4946 100644
--- a/include/linux/crypto.h
+++ b/include/linux/crypto.h
@@ -492,7 +492,7 @@ static inline bool crypto_tfm_is_async(struct crypto_tfm *tfm)
 	return tfm->__crt_alg->cra_flags & CRYPTO_ALG_ASYNC;
 }
 
-static inline bool crypto_req_on_stack(struct crypto_async_request *req)
+static __always_inline bool crypto_req_on_stack(struct crypto_async_request *req)
 {
 	return req->flags & CRYPTO_TFM_REQ_ON_STACK;
 }
-- 
2.39.5

