Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067071;
	b=5i9HBWjbXMaHZ6CP7EPBML827DANvAEpqvBBrDLKF0QVa+oSoEMuF3i2yEOEJ1+1doqb
	 2zhKfeQSXO3WKutnxMtt7wY4iZDv+Bz90QGR7Wom4ru4XSWbOBxjHk7B2ko8ba3w5IpYo
	 pIaCPOjk+VqGj39zvhVTyQ5zcuhGsn0Yh2CeUyevUdwWpTgLpjX+7RCtvKW7z75ciTz4K
	 3jCqk3XNvz0s55BbM3HxIsVDR+Q0CxzYkq1agQV6SyyVj4EkgXTKzpCqRKlH/gyCntPxg
	 rV8bXEQm0hsTxd6LVQzPFulsVg+kPkxKzO1Fcr+/PVmmWJJ1W4yfavJqIfH4X4hT2vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067071;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KW5d0Qwf3e9lXjxkZOTUQlfc5e12uLYTzAB1MLWDq0A=;
	b=mIFormUvG92d0YpsavThhINqM8TumWRN+Oj5QnjSazvv/BiY5HFPgAwYTIDxp9gnBki5
	 bRn37IJ49BXWR/O8vQPj/RRviOR75S7dNE2WQIt0ltzUfqiUbp0X88gHZsvaS1A0/RXAi
	 Ry5U9JAiEDuEInJXoZ2FE2gvwiM/pnvnDGxk5QiLyIkktMrNmU2wQyBpgMpPADCOfJ764
	 oiZFdQBNqSw7v/tM3bZd8RYa2rnp58G9sBhn3MzrsnP/TsVyCFpBeyHNLoFqDl5wAFlQ+
	 V1Dk6i5IOkwljaOwCXO2fFkvbru+LW/2z5G8f/xRLZ0pHTXE2yW713hbhWy5MjFKF5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KNgJ/cMa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83F05606A31F
	for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 23:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNgJ/cMa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A4711F000DA;
	Wed, 23 Dec 2026 23:04:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067071;
	bh=KW5d0Qwf3e9lXjxkZOTUQlfc5e12uLYTzAB1MLWDq0A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KNgJ/cMaBkWwp/MZmPv7SlJRsfnW+zm1zftqVpc3Qc4UzNPyGwpABELFyP53ezn+w
	 04pR/K9cX9K7vXcgAC1rp0AC0BdERFrjzbrRPBvmCe9chfQ4tiCgNvAsUxEYAc23Au
	 8PI1JJIOZnph5dkpVj6siD7kOV6WcuMNV0G/o2ed7WIKcLz69bFumjhMr5DdDDpZbL
	 hW9O2hJWKt93Xm3P15OP0qlDUM9vzbY448XGQH+KwHeRHFtAxEr8d6e4CoR9DRMSCC
	 y+rHq5xedz+CBusZkQSeON/Tz8R3JuDwevVwclZwRtzH1ylx1tNaCOVWrWKWeY/8sp
	 pFy6lQNS22IdQ==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: Ruofan Zhu <zhuzhuzhuzai@gmail.com>,
	Forest Huang <foresthhys@163.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 1/6] crypto: cbc - Convert from lskcipher back to skcipher
Date: Wed, 23 Dec 2026 15:02:13 -0800
Message-ID: <20261223230218.34649-2-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223230218.34649-1-ebiggers@kernel.org>
References: <20261223230218.34649-1-ebiggers@kernel.org>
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

lskcipher has existed for three years but never really got going.  The
only implementations of it have been arc4 (now removed) and the ecb and
cbc templates.  testmgr.c has never tested lskcipher directly, and it's
had quite a few bugs.  The lskcipher API is also unused; BPF crypto used
it for a while but now just uses lib/crypto/ instead.

It isn't worth keeping the ~1300 lines of unused lskcipher code around,
especially given the redundancy with lib/crypto/.

As a prerequisite for removing it, update the cbc template to expose an
"skcipher" algorithm instead of an "lskcipher" algorithm.  That is,
revert the changes to cbc.c from commit 705b52fef3c7 ("crypto: cbc -
Convert from skcipher to lskcipher"), commit 0ae4dcc1ebf6 ("crypto:
skcipher - Add internal state support"), and commit 69fba378edca
("crypto: cbc - Ensure statesize is zero").

Make a couple minor non-functional cleanups: add some missing 'const',
and update the in-place en/decryption functions to explicitly write to
the "destination" rather than the "source" (they are the same thing for
in-place, but it is poor practice to write to the "source").

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 crypto/cbc.c | 182 ++++++++++++++++++++++++++++++---------------------
 1 file changed, 109 insertions(+), 73 deletions(-)

diff --git a/crypto/cbc.c b/crypto/cbc.c
index ed3df62467652..c2fee1060ac70 100644
--- a/crypto/cbc.c
+++ b/crypto/cbc.c
@@ -5,6 +5,8 @@
  * Copyright (c) 2006-2016 Herbert Xu <herbert@gondor.apana.org.au>
  */
 
+#include <crypto/algapi.h>
+#include <crypto/internal/cipher.h>
 #include <crypto/internal/skcipher.h>
 #include <linux/err.h>
 #include <linux/init.h>
@@ -12,72 +14,99 @@
 #include <linux/log2.h>
 #include <linux/module.h>
 
-static int crypto_cbc_encrypt_segment(struct crypto_lskcipher *tfm,
-				      const u8 *src, u8 *dst, unsigned nbytes,
-				      u8 *iv)
+static int crypto_cbc_encrypt_segment(struct skcipher_walk *walk,
+				      struct crypto_skcipher *skcipher)
 {
-	unsigned int bsize = crypto_lskcipher_blocksize(tfm);
+	unsigned int bsize = crypto_skcipher_blocksize(skcipher);
+	void (*fn)(struct crypto_tfm *, u8 *, const u8 *);
+	unsigned int nbytes = walk->nbytes;
+	const u8 *src = walk->src.virt.addr;
+	u8 *dst = walk->dst.virt.addr;
+	struct crypto_cipher *cipher;
+	struct crypto_tfm *tfm;
+	u8 *iv = walk->iv;
+
+	cipher = skcipher_cipher_simple(skcipher);
+	tfm = crypto_cipher_tfm(cipher);
+	fn = crypto_cipher_alg(cipher)->cia_encrypt;
 
-	for (; nbytes >= bsize; src += bsize, dst += bsize, nbytes -= bsize) {
+	do {
 		crypto_xor(iv, src, bsize);
-		crypto_lskcipher_encrypt(tfm, iv, dst, bsize, NULL);
+		fn(tfm, dst, iv);
 		memcpy(iv, dst, bsize);
-	}
+
+		src += bsize;
+		dst += bsize;
+	} while ((nbytes -= bsize) >= bsize);
 
 	return nbytes;
 }
 
-static int crypto_cbc_encrypt_inplace(struct crypto_lskcipher *tfm,
-				      u8 *src, unsigned nbytes, u8 *oiv)
+static int crypto_cbc_encrypt_inplace(struct skcipher_walk *walk,
+				      struct crypto_skcipher *skcipher)
 {
-	unsigned int bsize = crypto_lskcipher_blocksize(tfm);
-	u8 *iv = oiv;
-
-	if (nbytes < bsize)
-		goto out;
+	unsigned int bsize = crypto_skcipher_blocksize(skcipher);
+	void (*fn)(struct crypto_tfm *, u8 *, const u8 *);
+	unsigned int nbytes = walk->nbytes;
+	u8 *data = walk->dst.virt.addr;
+	struct crypto_cipher *cipher;
+	struct crypto_tfm *tfm;
+	u8 *iv = walk->iv;
+
+	cipher = skcipher_cipher_simple(skcipher);
+	tfm = crypto_cipher_tfm(cipher);
+	fn = crypto_cipher_alg(cipher)->cia_encrypt;
 
 	do {
-		crypto_xor(src, iv, bsize);
-		crypto_lskcipher_encrypt(tfm, src, src, bsize, NULL);
-		iv = src;
+		crypto_xor(data, iv, bsize);
+		fn(tfm, data, data);
+		iv = data;
 
-		src += bsize;
+		data += bsize;
 	} while ((nbytes -= bsize) >= bsize);
 
-	memcpy(oiv, iv, bsize);
+	memcpy(walk->iv, iv, bsize);
 
-out:
 	return nbytes;
 }
 
-static int crypto_cbc_encrypt(struct crypto_lskcipher *tfm, const u8 *src,
-			      u8 *dst, unsigned len, u8 *iv, u32 flags)
+static int crypto_cbc_encrypt(struct skcipher_request *req)
 {
-	struct crypto_lskcipher **ctx = crypto_lskcipher_ctx(tfm);
-	bool final = flags & CRYPTO_LSKCIPHER_FLAG_FINAL;
-	struct crypto_lskcipher *cipher = *ctx;
-	int rem;
+	struct crypto_skcipher *skcipher = crypto_skcipher_reqtfm(req);
+	struct skcipher_walk walk;
+	int err;
 
-	if (src == dst)
-		rem = crypto_cbc_encrypt_inplace(cipher, dst, len, iv);
-	else
-		rem = crypto_cbc_encrypt_segment(cipher, src, dst, len, iv);
+	err = skcipher_walk_virt(&walk, req, false);
 
-	return rem && final ? -EINVAL : rem;
+	while (walk.nbytes) {
+		if (walk.src.virt.addr == walk.dst.virt.addr)
+			err = crypto_cbc_encrypt_inplace(&walk, skcipher);
+		else
+			err = crypto_cbc_encrypt_segment(&walk, skcipher);
+		err = skcipher_walk_done(&walk, err);
+	}
+
+	return err;
 }
 
-static int crypto_cbc_decrypt_segment(struct crypto_lskcipher *tfm,
-				      const u8 *src, u8 *dst, unsigned nbytes,
-				      u8 *oiv)
+static int crypto_cbc_decrypt_segment(struct skcipher_walk *walk,
+				      struct crypto_skcipher *skcipher)
 {
-	unsigned int bsize = crypto_lskcipher_blocksize(tfm);
-	const u8 *iv = oiv;
-
-	if (nbytes < bsize)
-		goto out;
+	unsigned int bsize = crypto_skcipher_blocksize(skcipher);
+	void (*fn)(struct crypto_tfm *, u8 *, const u8 *);
+	unsigned int nbytes = walk->nbytes;
+	const u8 *src = walk->src.virt.addr;
+	u8 *dst = walk->dst.virt.addr;
+	struct crypto_cipher *cipher;
+	struct crypto_tfm *tfm;
+	const u8 *iv = walk->iv;
+
+	cipher = skcipher_cipher_simple(skcipher);
+	tfm = crypto_cipher_tfm(cipher);
+	fn = crypto_cipher_alg(cipher)->cia_decrypt;
 
 	do {
-		crypto_lskcipher_decrypt(tfm, src, dst, bsize, NULL);
+		fn(tfm, dst, src);
 		crypto_xor(dst, iv, bsize);
 		iv = src;
 
@@ -85,76 +114,83 @@ static int crypto_cbc_decrypt_segment(struct crypto_lskcipher *tfm,
 		dst += bsize;
 	} while ((nbytes -= bsize) >= bsize);
 
-	memcpy(oiv, iv, bsize);
+	memcpy(walk->iv, iv, bsize);
 
-out:
 	return nbytes;
 }
 
-static int crypto_cbc_decrypt_inplace(struct crypto_lskcipher *tfm,
-				      u8 *src, unsigned nbytes, u8 *iv)
+static int crypto_cbc_decrypt_inplace(struct skcipher_walk *walk,
+				      struct crypto_skcipher *skcipher)
 {
-	unsigned int bsize = crypto_lskcipher_blocksize(tfm);
+	unsigned int bsize = crypto_skcipher_blocksize(skcipher);
+	void (*fn)(struct crypto_tfm *, u8 *, const u8 *);
+	unsigned int nbytes = walk->nbytes;
+	u8 *data = walk->dst.virt.addr;
 	u8 last_iv[MAX_CIPHER_BLOCKSIZE];
+	struct crypto_cipher *cipher;
+	struct crypto_tfm *tfm;
 
-	if (nbytes < bsize)
-		goto out;
+	cipher = skcipher_cipher_simple(skcipher);
+	tfm = crypto_cipher_tfm(cipher);
+	fn = crypto_cipher_alg(cipher)->cia_decrypt;
 
 	/* Start of the last block. */
-	src += nbytes - (nbytes & (bsize - 1)) - bsize;
-	memcpy(last_iv, src, bsize);
+	data += nbytes - (nbytes & (bsize - 1)) - bsize;
+	memcpy(last_iv, data, bsize);
 
 	for (;;) {
-		crypto_lskcipher_decrypt(tfm, src, src, bsize, NULL);
+		fn(tfm, data, data);
 		if ((nbytes -= bsize) < bsize)
 			break;
-		crypto_xor(src, src - bsize, bsize);
-		src -= bsize;
+		crypto_xor(data, data - bsize, bsize);
+		data -= bsize;
 	}
 
-	crypto_xor(src, iv, bsize);
-	memcpy(iv, last_iv, bsize);
+	crypto_xor(data, walk->iv, bsize);
+	memcpy(walk->iv, last_iv, bsize);
 
-out:
 	return nbytes;
 }
 
-static int crypto_cbc_decrypt(struct crypto_lskcipher *tfm, const u8 *src,
-			      u8 *dst, unsigned len, u8 *iv, u32 flags)
+static int crypto_cbc_decrypt(struct skcipher_request *req)
 {
-	struct crypto_lskcipher **ctx = crypto_lskcipher_ctx(tfm);
-	bool final = flags & CRYPTO_LSKCIPHER_FLAG_FINAL;
-	struct crypto_lskcipher *cipher = *ctx;
-	int rem;
+	struct crypto_skcipher *skcipher = crypto_skcipher_reqtfm(req);
+	struct skcipher_walk walk;
+	int err;
+
+	err = skcipher_walk_virt(&walk, req, false);
 
-	if (src == dst)
-		rem = crypto_cbc_decrypt_inplace(cipher, dst, len, iv);
-	else
-		rem = crypto_cbc_decrypt_segment(cipher, src, dst, len, iv);
+	while (walk.nbytes) {
+		if (walk.src.virt.addr == walk.dst.virt.addr)
+			err = crypto_cbc_decrypt_inplace(&walk, skcipher);
+		else
+			err = crypto_cbc_decrypt_segment(&walk, skcipher);
+		err = skcipher_walk_done(&walk, err);
+	}
 
-	return rem && final ? -EINVAL : rem;
+	return err;
 }
 
 static int crypto_cbc_create(struct crypto_template *tmpl, struct rtattr **tb)
 {
-	struct lskcipher_instance *inst;
+	struct skcipher_instance *inst;
+	struct crypto_alg *alg;
 	int err;
 
-	inst = lskcipher_alloc_instance_simple(tmpl, tb);
+	inst = skcipher_alloc_instance_simple(tmpl, tb);
 	if (IS_ERR(inst))
 		return PTR_ERR(inst);
 
-	err = -EINVAL;
-	if (!is_power_of_2(inst->alg.co.base.cra_blocksize))
-		goto out_free_inst;
+	alg = skcipher_ialg_simple(inst);
 
-	if (inst->alg.co.statesize)
+	err = -EINVAL;
+	if (!is_power_of_2(alg->cra_blocksize))
 		goto out_free_inst;
 
 	inst->alg.encrypt = crypto_cbc_encrypt;
 	inst->alg.decrypt = crypto_cbc_decrypt;
 
-	err = lskcipher_register_instance(tmpl, inst);
+	err = skcipher_register_instance(tmpl, inst);
 	if (err) {
 out_free_inst:
 		inst->free(inst);
-- 
2.98.0

