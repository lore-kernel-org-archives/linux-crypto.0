Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835388;
	b=fzJBGIIRkWG5BBPPLZzMohZ9uy/uu+KTvIRW1EFc3V1AjkXVXr2LhsStaDbxXjXg/7St
	 0GYK9Nb3ajgh7H9ZPX8I4mwOX4KPGXk+l94XFUmJwhagD22B30Ytw3RJSh1aJtbuxUiCT
	 lsHvGPjdz9vO2GvJzNN0vEqKcet+X5F4pJnstJ9DifMXcQiXNuEsDbPCCwDaEf/R+Y9AU
	 +0BWz72z0FwDXAENrHAyr2pKydX5TYKNf/l75K/TmUzqleMZlXMt1uVj5G1kjGoCoMdEy
	 6MNEX++xbUBfmO1ctyenlhF10u+eL5gpQP33WJjEqOhwB6uAPQfPQD1N1Z6/wvAHrDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tuTefogznjrnQd2testtSkpn2GBv8upbSoYECFw+zgA=;
	b=GociWscbR+KCb5oBXCesH60V/iR9Bm8BmyEX6y6CZjmcVSGQpwT6Bsj58f7WGgEocGeK
	 bbVbjYdSAiNs4ka1uz+G6ofGhWdM+9MM/Q4MdYN4du1aFzOFdpUBPAnf8bk3qcHXJvHDR
	 6+KcB7gVM/iELe393MDvNXJj834gXHpugxiU8/Ypp5/tb5lAQUNOgDt12QIUWgC7qdTTq
	 sarcETuVfZerUJ83Xk5LzFHr2J3Bze29CFXeCtmYnnha5xMU4cFzUE/+VSwyYertkNDf7
	 hG8iLE8HBqSp/ri7OAI6LPiziUW6iMfToVz/ZgIEp3OVEZ98rwfG3JYOUJLxh3uNcyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gvK8BwXe;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A27C8606A688
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 06:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A27C8606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gvK8BwXe
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso1932090eec.1
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 22:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835387; x=1798440187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tuTefogznjrnQd2testtSkpn2GBv8upbSoYECFw+zgA=;
        b=gvK8BwXestFlIJtZdVSdvrmsWbayeNkE7KuvtnLBhccPv9RhZBBIwGrfCN/k2+ST5J
         6ZgNnGxISDqlm5wXvyO2AJu9dSGDLRZStSd11JWk8zZGen6xrCsK0upwMmKPonwq2qJw
         OV2VkE5U6gDSx9gKqxk/Y/7ZHs4VuGDA91OPcMOCAYcat1uzKDIBJRMBAHWPYlFKo0G3
         jTMWUpHW4TutpAyZ61m+tX8jU4CTxZxVuBj5Yvp1P2FIkt1d0fqD1AlhzCdNKVHn+V8V
         L6iJCVF2KhL4kb/vgW6KRAHHfsCH+DV8jFjtpl6kwxZxyy+Y69Q4MUciKCRs51l5o0uC
         0etA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835387; x=1798440187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tuTefogznjrnQd2testtSkpn2GBv8upbSoYECFw+zgA=;
        b=exNKn82fMzu+O/GwZ1XH7Aauh5lHJDnfvPeUbRCOvcnDu5iJCTAEARQsjYryt5Vvvk
         mtBRRiPry55TewgnYP2MbiMINpdAkv7hMeigBwed+pvowJfQ1eKyHZoyfRJ2iCcy7L+Y
         YrmMcfNcTTQBlzO2AMLDpO4i8Ojc0JBL4iXYqgo/4L2E4MhJ00kXdYyhcldEjI1iIOEh
         fqSD69IFN6LPazy3ybvq/fan8eGhpcHIJwysQ9XITrAy/3hxhb5ukAxbQeS2n7Ban4yV
         sr1fmrmFrot5QfZx9COmeP03w9Cse9K7ApADnxEImJtPDUTzfo+IcMKoPGHpz5HZczQa
         IfZw==
X-Forwarded-Encrypted: i=1; AL+hErH8zgTCvZE6RaHyRjWosjhMftQmzWCZHokkzJzM8TawXLfduMG3SWe3rXKls+nQ8EY3+IBkymMHIhrQ8l4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE21P8uq3kMZmLgFjiz4S4Ncp+SzQGN/X7SxAiJns4Ymv2wknZy
	HOCPFiMBTL/lYYznsXkoOnsEojO+BwRP+PTDUsW4M8+CyqCXqIVY3ySn
X-Gm-Gg: AZFdTZdtcbnx6ZilSW5k7MMGxdEmZHfs72sENnIwMJ9c+iZevKYsrtE9jzWstMl/urx
	jef6z8r0hBH6GZNr93EZqxVaKErT2l3MU1yeRPJIaXM0+kgBoDGAse/xbgabBFHduT5DXMDSG6u
	piCyXGj1i3BXurZYPA9A09iJaxGY9tVQ2dh0iTa2KeRAvF+/pdpueUZuTCdfGoIJzDdRQ+LfsT9
	QILwtYd3/oAnGpMcY2tsiLNIWyguidkMrZgST9Zag2EATL9sPGcpOcWht3lZEbIB35BdXFYqC5j
	Otd62UIsQm7JlaEg/LfQC7VHkvLLplg5sVO6aWLJVNQi1Mml24SXWyoB4mhB6VKb6ncEsPrIh1c
	S+J5noALOlB4IEywN6rkWiaPxG/hmCPZ5bMdQKpZ0fCpmK/eDIkwVc0A6jJE2td0h4FIFwxriku
	cUzrwpeAf8U49eFfhiWGyWznrla3Lo5iKN0zRwi+92u8O5oH38hTNSXRpvoGZg7zaImN7I33mgP
	1D7w6LIIi/oUjKvxAe8HnB+/gVrgn81Vy7UsYnj6rAvZpCG/gjmtvy+um5RHdvlR2tPEzsmkyCW
	t2zZD13RNIiahmS1CkJUKVeaqQ5FJ4E/049xrpeKcE6Sdpdkmb9CBVMeLezBLWI=
X-Received: by 2002:a05:7300:6d06:b0:38a:b962:e61a with SMTP id 5a478bee46e88-38ab962e6abmr3413104eec.4.1797835386753;
        Sun, 20 Dec 2026 22:43:06 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.43.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:43:06 -0800 (PST)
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
Subject: [PATCH v8 08/10] crypto: acomp - Add trivial segmentation wrapper
Date: Sun, 20 Dec 2026 22:42:36 -0800
Message-Id: <20261221064238.7333-9-kanchanapsridhar2026@gmail.com>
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

Important notes about req->unit_size / crypto_acomp_compress():

1) When req->unit_size != 0, every destination SG entry covering
   req->slen must back a buffer of at least req->unit_size bytes.

2) crypto_acomp_compress() owns sg->length (initializing it to
   req->unit_size on entry and writing per-unit output lengths or
   negative errnos on completion).

Co-developed-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 crypto/acompress.c                  | 67 +++++++++++++++++++++++++++--
 include/crypto/acompress.h          |  5 ++-
 include/crypto/internal/acompress.h |  4 +-
 include/linux/crypto.h              |  2 +-
 4 files changed, 70 insertions(+), 8 deletions(-)

diff --git a/crypto/acompress.c b/crypto/acompress.c
index c8b4b8589769..738e7fcdc955 100644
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
+	if (req->unit_size && acomp_request_issg(req) && req->dst)
+		req->dst->length = unlikely(err) ? err : req->dlen;
+
 	return err;
 }
 
@@ -269,20 +277,68 @@ static int acomp_do_req_chain(struct acomp_req *req, bool comp)
 	acomp_save_req(req, acomp_reqchain_done);
 
 	err = acomp_do_one_req(req, comp);
-	if (err == -EBUSY || err == -EINPROGRESS)
+	if (unlikely(err == -EBUSY || err == -EINPROGRESS))
 		return err;
 
 	return acomp_reqchain_finish(req, err);
 }
 
+static inline int crypto_acomp_init_dst_lengths(struct acomp_req *req)
+{
+	struct scatterlist *sg = req->dst;
+	unsigned int rem = req->slen;
+
+	while (sg && rem) {
+		sg->length = req->unit_size;
+		rem -= min(rem, req->unit_size);
+		sg = sg_next(sg);
+	}
+
+	return unlikely(rem) ? -EINVAL : 0;
+}
+
 int crypto_acomp_compress(struct acomp_req *req)
 {
 	struct crypto_acomp *tfm = crypto_acomp_reqtfm(req);
 
+	if (likely(req->unit_size && (req->unit_size == req->slen) &&
+		   acomp_request_issg(req) && req->dst &&
+		   !crypto_acomp_req_seg(tfm) && !acomp_is_async(tfm))) {
+		int err;
+
+		req->dst->length = req->unit_size;
+		err = tfm->compress(req);
+		req->dst->length = unlikely(err) ? err : req->dlen;
+		return err;
+	}
+
+	if (unlikely(req->unit_size && (acomp_request_isvirt(req) || !req->dst)))
+		return -EINVAL;
+
 	if (acomp_req_on_stack(req) && acomp_is_async(tfm))
 		return -EAGAIN;
+
+	if (req->unit_size && acomp_request_issg(req)) {
+		int err = crypto_acomp_init_dst_lengths(req);
+
+		if (unlikely(err))
+			return err;
+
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
@@ -293,8 +349,13 @@ int crypto_acomp_decompress(struct acomp_req *req)
 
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
index 3020b670ce00..cb1da5e8dc6a 100644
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

