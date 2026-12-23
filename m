Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007153;
	b=EqXoYPsGgNSftOdBa/Hp2gLG+3PvI/i30LoXTysQ0BETUKguqM5lbUMuQvkbnajvL5zZ
	 SXj9If2jRf9i5CYwziWOSa65ivQdIfvYuIfa4DOTl0j2ENb4ffIMzzlvnizwnvFO5/pUy
	 gvwAN/HAmg5gVBZmCUYt99sOm8LVEH9SsNG1kVZTbiQBHoap5Qlwu8H4RfbESmzOLboaq
	 PyeD67w0yNXki9wa4NceHa3wKnZ+8YgxRhVR14hdH1q//p1ErLUhgGJk90ML9ztAmk5SK
	 DKYSl0ONd46KJRDODCOhQjgYp4SbnkXAkZCF2FkPyaq8iGH79xAPH4tVBrPOn25F5Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007153;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3G27CxHyVyBE0uaVra4KCcDx0diou33v1r1HmNiNwk0=;
	b=mRssc7p2u/UleLV7PPX7xcxLpDmB0S4ZAbbL6bmw893MIBvSF2H3i3nZjppMr202gujK
	 6MboAwFWzQAMQmEWktTTRHddf/6zU0pMTangcYmnovm418tpj6yqiTcwiNvKfxBoVX7mr
	 bHy7E8Xxre4hmiO1nYSNTmSP5zKRxoZCvSznrzJLUYM/JDzb+dcFprR8poY6G08Gjx2cr
	 RVFglyj0wmC64xsO+p4miH9YPdJdZkk/k2113sKsvx1PZxITh1lhFJ4hetvlvWWtIpvld
	 2YRGLAnzEuNiGPxdCccpBOD/WKFM1P/5+0B7uEcQd4SErXhgGmubX9CgYB7ILlLR10Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S90YInGc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 209ED606A31A;
	Wed, 23 Dec 2026 06:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S90YInGc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E07E1F000D9;
	Wed, 23 Dec 2026 06:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798007152;
	bh=3G27CxHyVyBE0uaVra4KCcDx0diou33v1r1HmNiNwk0=;
	h=From:To:Cc:Subject:Date;
	b=S90YInGcjkfw1FbVpjW0ENmi0b5Ph5Oi4lQcv/TTDRKVIIjQAYQtWMkzEqBDjI47P
	 mFGCZIBNXaSABZMmMHVwdvUOMISmc156oi3wAcJpyCf5/uQvN8sMctceUKaeS+d/0+
	 w9udU63/mcidWI8CqN455JlhdFeQzDA7df9uHlYymsGDkjWE3btlHfW6hbNGcr5+A6
	 /3nQ/jfs6MLnWJiUU21taPs5hyQXQNbI4Vr8qaH8OXwhKbFCX5up6C+PgHB2QA6Gvx
	 8xoTzaDxnjHHrr66EpOu7zDSF9C4GIXrkOGKYskblE12Km12bplJasPMxU/mtmdpUr
	 qRvyvXTx74Qtg==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: Neal Liu <neal_liu@aspeedtech.com>,
	linux-aspeed@lists.ozlabs.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Tan Siewert <tan.siewert@9elements.com>,
	Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] crypto: aspeed/hash - Remove broken software fallback
Date: Tue, 22 Dec 2026 22:24:46 -0800
Message-ID: <20261223062446.186411-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.56.1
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

Ever since it was added in commit 508712228696 ("crypto: aspeed/hash -
Add fallback"), aspeed_ahash_fallback() has been broken in multiple
ways:

- It passes big-endian state words directly to
  crypto_ahash_import_core(), which expects CPU-endian state words.
  Except for COMPILE_TEST, the aspeed driver is buildable only for
  little-endian systems.  Thus all computed hashes are incorrect.

- On non-finup requests, it drops any trailing partial block.  That
  again causes incorrect hashes.

- For SHA-1, it exports 32 bytes of IV instead of 20, misaligning the
  byte count.  That again causes incorrect hashes.

- It returns 0 without calling crypto_finalize_hash_request(), so as
  soon as this fallback code is invoked the crypto_engine hangs.  Thus
  any further hash requests sent to this driver hang too, until the
  system is rebooted.  It also leaves CRYPTO_FLAGS_BUSY set.

So, if anyone were to actually execute this code, not only would the
hash values be incorrect but also the driver would hang completely.

Fortunately, this is reached only if a DMA mapping error occurs.  But
for the same reason it is untested and effectively untestable.

Just remove this code, and make aspeed_ahash_do_request() handle errors
by clearing CRYPTO_FLAGS_BUSY and finalizing the request with the error
via crypto_finalize_hash_request().  Returning errors isn't ideal
either, but it's the only practical option here.

Fixes: 508712228696 ("crypto: aspeed/hash - Add fallback")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---

This patch is targeting crypto/master

 drivers/crypto/aspeed/aspeed-hace-hash.c | 34 +++++-------------------
 1 file changed, 6 insertions(+), 28 deletions(-)

diff --git a/drivers/crypto/aspeed/aspeed-hace-hash.c b/drivers/crypto/aspeed/aspeed-hace-hash.c
index 6f0d03cfbefcd..f57bb85671ef5 100644
--- a/drivers/crypto/aspeed/aspeed-hace-hash.c
+++ b/drivers/crypto/aspeed/aspeed-hace-hash.c
@@ -429,32 +429,6 @@ static int aspeed_hace_hash_handle_queue(struct aspeed_hace_dev *hace_dev,
 			hace_dev->crypt_engine_hash, req);
 }
 
-static noinline int aspeed_ahash_fallback(struct ahash_request *req)
-{
-	struct aspeed_sham_reqctx *rctx = ahash_request_ctx(req);
-	HASH_FBREQ_ON_STACK(fbreq, req);
-	u8 *state = rctx->buffer;
-	struct scatterlist sg[2];
-	struct scatterlist *ssg;
-	int ret;
-
-	ssg = scatterwalk_ffwd(sg, req->src, rctx->offset);
-	ahash_request_set_crypt(fbreq, ssg, req->result,
-				rctx->total - rctx->offset);
-
-	ret = aspeed_sham_export(req, state) ?:
-	      crypto_ahash_import_core(fbreq, state);
-
-	if (rctx->flags & SHA_FLAGS_FINUP)
-		ret = ret ?: crypto_ahash_finup(fbreq);
-	else
-		ret = ret ?: crypto_ahash_update(fbreq) ?:
-			     crypto_ahash_export_core(fbreq, state) ?:
-			     aspeed_sham_import(req, state);
-	HASH_REQUEST_ZERO(fbreq);
-	return ret;
-}
-
 static int aspeed_ahash_do_request(struct crypto_engine *engine, void *areq)
 {
 	struct ahash_request *req = ahash_request_cast(areq);
@@ -468,8 +442,12 @@ static int aspeed_ahash_do_request(struct crypto_engine *engine, void *areq)
 	hash_engine->flags |= CRYPTO_FLAGS_BUSY;
 
 	ret = aspeed_ahash_req_update(hace_dev);
-	if (ret != -EINPROGRESS)
-		return aspeed_ahash_fallback(req);
+	if (ret != -EINPROGRESS) {
+		hash_engine->flags &= ~CRYPTO_FLAGS_BUSY;
+		local_bh_disable();
+		crypto_finalize_hash_request(engine, req, ret);
+		local_bh_enable();
+	}
 
 	return 0;
 }

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.56.1

