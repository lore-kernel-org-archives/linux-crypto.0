Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370572;
	b=SZPACEjRJnAP+jIlgTt/MU9qCMF8MQtEkpfYtWVYL/GvZ3uGKncRuioOjMlRZJa1WtzU
	 B1wD79+ra5RvEclvCettLRxaqx9CWUuoN+V2rpE6dePcBNRObLcxHF0Fa6B/nie9neHWp
	 fCLsj0WrTCyP0rUxcqbkPeEejkNs/EiCl7nIKToLoBEvf5WNtPGCmF0/jTTdKJgmrdeUv
	 /nFOU09tiAbejcAeW2OIHljFjMhAAkUxS7D8czStIAUT6ZJ0/McpUvOS9MeskzwRiXj8g
	 wtWRjSJh1uyDT00/T7ViBjzsUd+SduKwELcXvBvkm0Ik+YGn3Vye1a98eZrtZ1aUmDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ToGY+TgmRzuEIyAtrK0g9hkZh1SCnMhYd3MGqF0uVLk=;
	b=AUjPf8jzt/N1x1Crh8RJPXXqiXKPtkLjHO7FC3yysO5qY+C/otnqW56fxfe03l5JyTRk
	 O4RtN099ie7H0UWdBVRq5DDQ4c4ltBoBetROFV+WccsuGtEpMoLBTCSpIZ0RCOcBepIuJ
	 BHCbiKF6qkoSMCu4gMmC5bqnJoYOfVJr4fNjH0R3YW9p4R8itF2kfRRM/yW9MERtkcD1j
	 8yG5iFqBif2SKCKrJTHtshHtwAEXHqbI2eNGErIhY7pBshfMej/tRc/vg0uJqAutkc9M2
	 ggjaXNVGO/ghLEu5gySGP9hHAogrkAzZCwoNdW6hXi8VH6QWccdhCjwKaJ45l1Z9bfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cnTCAWvJ;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38DF9606A331
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 11:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38DF9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cnTCAWvJ
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so2592601c88.0
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 03:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370571; x=1798975371; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ToGY+TgmRzuEIyAtrK0g9hkZh1SCnMhYd3MGqF0uVLk=;
        b=cnTCAWvJcY8QCLUGXjIUtVU0SYsvg5yISVaWDcw7UTJBtAZshtbt1Y66HuuV2RCiAF
         C7E8PcSknBMLTqn+vrrILVbx/WGigcLFxJ6kAPaY+M/E0q1kXcHFLY6Z6Uq46lTA49OT
         2az1499TeJ30dRYnz+wyt5Cn6bdWwbnRVl4dbEQDCZpJRMVrcmw5PnALJHTrpFgY/sTC
         W6ihHVUqKGZFa1GQwoezsEfVsghGzDi3H0lUanv8CGskD3mIW5wcd6bbfNqUZOR+i1bp
         DwbgMoTNLa5OquJGkCRyb2pLzC7nnhL19A07s33VRYmL2hnj/S5xPHIdmRXnbqhCMYpk
         SZZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370571; x=1798975371;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ToGY+TgmRzuEIyAtrK0g9hkZh1SCnMhYd3MGqF0uVLk=;
        b=BIl87F+Okk4SsEnmcQtYOwb4PT13qItUgNujx1BXIMpMYwaD3Djv2u+jUQtSkFSc35
         KADJ/M5W0cQqBX59imOC5PlV/9Uq/JoLSN69ipQWxgMRmRiPMMWzXBM9fa/jsdhiP0Cs
         GGFMi1ow+TTWYh+0cN4+sBbC2lp4DnglQwHg9tl3MicNK9+tMvemvhABsutuKTaFDDo/
         GEFXTr2HuXv0bZiHSpaBNhDBhHJYaDT41A6OHLSWh29q9SnBtqcx4dcEz5XWsIAfBHU9
         nvK165N2WC3bJbPSzwcKZH5/L4IeN7hfeOb0lAjGbYd0bQW92Z+vAGgphsqYP/xyWaGs
         PeUQ==
X-Forwarded-Encrypted: i=1; AL+hErEEBdaCWC0jZvcPWouiE1Nf+Rw1NnypbPVz2JXRij8UlBiN9FyzagUMry3G51fSg1BZGi8HJZeoHIEWrjE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxdmVfpggzKoXvMppqSYElM89rYHZWX7KtKLND27T246xopRoc
	p2hSmHchi3bNYwggyz2WMeq90NBxV5phXcFdeA+ZZekzbVdIGMqhHc+P
X-Gm-Gg: AZFdTZeyOeFh0tKWhUGrbKhpPz3FbZV7Tl2dWlR9bctIgWIiJidje0cfYlYmc45Vmyz
	iqROS2reVKhJMXhvFlCx3GGTqVAXsTn/eUPs5xP/VzDi8v33GX/zo4HsaXriILWl5B6pZ1k9yt+
	cQfAjL6WEujgzMs7hP74pqDWoMyJGTt1WCkGppGN1JUbAYcP/lenx5Cysq5+uOskhEbtzoPBL+y
	pBUuh4YUQNYJ6xRvSck5mXMu0jnMrSXPHr5n2P+wHZm+9lAnLGhPcx1JC0Bp3lQ4aZmJEs6TH4K
	HNQ06wudKzqptuFQyF+TnAzz5PbBXpgGB5IImgp96ihNBKvsWL7DiU/kexKsWlNFpuIp6EUMAuQ
	ak26Urb94/cQTv3MDkCcMCmuJI4BzkdBiiplD3OMOAo10m73TnXCj/AkOAEbtulCuD1fxQTE794
	mQuIviEVFnZEdSYw9WohFvUDFiwM8Ifv7tdB8+03o4ijRJ5vjN39/1woAzIjNVDH94FeyAamCHB
	S2Loo7ZKUpzspcGCK/F2LgI++StoSakpQrxZUpPlm9scw2aCU4evrArEj2OoX1P16YdPxjuqsiu
	vyPU79S4Fx4X4rLJqThyJgkyX9N6Pwn7Sp3Vpg67QCGMH19WKX14XBnyeQGirAY=
X-Received: by 2002:a05:7022:29c:10b0:1b7:721e:ebd0 with SMTP id a92af1059eb24-1c9b8f0d56dmr15607153c88.16.1798370571270;
        Sun, 27 Dec 2026 03:22:51 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:50 -0800 (PST)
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
Subject: [PATCH v9 08/10] crypto: acomp - Add trivial segmentation wrapper
Date: Sun, 27 Dec 2026 03:22:23 -0800
Message-Id: <20261227112225.32140-9-kanchanapsridhar2026@gmail.com>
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
 include/crypto/acompress.h          | 18 +++++++-
 include/crypto/internal/acompress.h |  4 +-
 include/linux/crypto.h              |  2 +-
 4 files changed, 83 insertions(+), 8 deletions(-)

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
index 6462fc46f4ec..0eaffe6dd066 100644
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
@@ -575,6 +576,19 @@ static inline void acomp_request_set_dst_folio(struct acomp_req *req,
  *
  * Function invokes the asynchronous compress operation
  *
+ * Important notes about @req->unit_size and @req->dst contract:
+ *
+ * 1) When @req->unit_size != 0, every destination SG entry covering
+ *    @req->slen must back a buffer of at least @req->unit_size bytes.
+ *
+ * 2) crypto_acomp_compress() owns the sg->length for each SG list "sg" in
+ *    @req->dst:
+ *    - Initializing sg->length to @req->unit_size on entry, and
+ *    - Writing per-unit output lengths or negative errnos to sg->length on
+ *      completion of compression.
+ *    - If crypto_acomp_compress() errors out before calling compression, it
+ *      can leave the sg->length-s unchanged and return a negative errno.
+ *
  * @req:	asynchronous compress request
  *
  * Return:	zero on success; error code in case of error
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
index f06441c8310d..9150c39416f4 100644
--- a/include/linux/crypto.h
+++ b/include/linux/crypto.h
@@ -491,7 +491,7 @@ static inline bool crypto_tfm_is_async(struct crypto_tfm *tfm)
 	return tfm->__crt_alg->cra_flags & CRYPTO_ALG_ASYNC;
 }
 
-static inline bool crypto_req_on_stack(struct crypto_async_request *req)
+static __always_inline bool crypto_req_on_stack(struct crypto_async_request *req)
 {
 	return req->flags & CRYPTO_TFM_REQ_ON_STACK;
 }
-- 
2.39.5

