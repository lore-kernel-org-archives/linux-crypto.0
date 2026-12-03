Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796314746;
	b=kyQEysS4Tf7Gr2XWJ/bMed/Pt6o31HpM+72VCFB3dDX96AHpjnICUwRsufItUxOrnf4y
	 Con84KaG1ymhZaIYSXdpl2mFJjsCuu+CcjZjaU8PfGZ5DSgm9+ctUeD9QaOdokCAPCHzi
	 zanW773Hx/s0gELZYj9lneJ5e6ybO0nXtqvLUuRO1GA3MPFMimcI8Ds9IKWKiAmlgK07V
	 wXn364Lv9S9QoiPJdJEztHeswkzD2+LgFb2Qp/Cllklz6R9/QBXOenX56n0YPX2NIQ6f1
	 nq3AMK1Q8BfNiTHNUlnuOs+8ubsYnAYMhYQL5vOp/20ZvgCYT1n448mJdNCwy8hVQ4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314746;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=iPqA8VbAbqUzeiBJJFsC1K3vDCTP2H+n4TK0Jr6pEOI=;
	b=h2wiqGtvAXzvY+Gk30vCfKg/PnASf2iXtRg1sU0gWxvnm+XVUXNNLHQW+fFbh2WdnvCD
	 pXeUbZcSmxr34+W9KRwZmAylLsIvrEXBZh8sZA5TouK7Bfn2SwNSeG3UpKZ3p/VnWzHqa
	 k04voCjF0U3WN7Ft/ecF4YRaIrVxUYJVbCJasWCBHSzlFjfY4aNqFgukPU3w6gJyA/Rw4
	 bak4Psv7yBo/SUMuKeHE80jDEeM0iH56FdmjJx5f0pUoyugHaQJKVk+42zrAEheoeA8CQ
	 /mJ9WQ9U140A24hCSDFRFB7qvs6wVyiRvZcLR5AaL/+IN7LYYopVK6iE/pdaZdIHK2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b="ZFpAdAY/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211CB606A338;
	Thu,  3 Dec 2026 16:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 211CB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=ZFpAdAY/
ARC-Seal: i=1; a=rsa-sha256; t=1796314734; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=DjJzjRCnxvvBH3FrsVWh1gdFMRIDK/SD8qGrcBhNACYjSap36NQAxdRUw/j9gkyVXt3SKdDuoPaeUI4KcvIVm8X8qx4i2lB43uKwhhUZ+Q9/T+eDJdX2taDYiCFkDcwU03gGeITrn2qPNmXvMCVE1VFQ0jJGuHzX7nbJMh+cREk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796314734; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=iPqA8VbAbqUzeiBJJFsC1K3vDCTP2H+n4TK0Jr6pEOI=; 
	b=ESzeJ3+BTsddAX7PXCY5uEgOkN/Es1bkkGO/TSTW8zFP1zGiTDMxro/RrEIIyntnVK6UORxqciql5iqON9SwLqti0tAhpNR60FW8DFL6z9cFHbbm1JnL61psfEhVF1l52VD3puORDSUvtKtq4QNJBp5PpNQKd2SSkmnwaCnGya4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=ZFpAdAY/ilWmumUvwU07Q18x42+bQfR5snHBv3hEL+ujnXIS5TS8fCfcVB7k5a8NZ6zB6kSclDNhxDJBW7t6so1ArV9LTr5OVhttsMudHW0jq4gUajCpAc2IJtAcV+6rU8SMHJCGFy+xsOIfWREB0hI6tSb1njU5XhAcyjROv2w=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=iPqA8VbAbqUzeiBJJFsC1K3vDCTP2H+n4TK0Jr6pEOI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796314731810954.1209358453336;
	Thu, 3 Dec 2026 08:18:51 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Biggers <ebiggers@kernel.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] crypto: chacha - Consolidate XChaCha initialization
Date: Thu,  3 Dec 2026 08:18:49 -0800
Message-ID: <20261203161849.85971-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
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
X-ZohoMailClient: External

XChaCha initialization is repeated in three places. Each one derives a
subkey with HChaCha from the key and the first 16 bytes of the nonce,
then builds the ChaCha state from that subkey and the last 8 bytes of
the nonce.

Add xchacha_init() to <crypto/chacha.h> and use it in all three. No
functional change.

Signed-off-by: Laveesh Bansal <laveeshb@laveeshbansal.com>
---

Notes:

1. This depends on the adiantum patches. I am sending it now so it can
   be reviewed while they wait. I can resend once they are applied.

2. I tested on arm64, x86_64 and s390x (all under QEMU).
   The selftests and KUnit pass. The output of chacha20,
   xchacha20 and xchacha12 is the same as before.

I used an LLM for research, the initial code, tests and a review
pass. I made the final code changes and went through them myself.

 crypto/adiantum.c             | 25 +++----------------------
 crypto/chacha.c               | 30 +++++++++++-------------------
 include/crypto/chacha.h       | 23 +++++++++++++++++++++++
 lib/crypto/chacha20poly1305.c | 21 +++++----------------
 4 files changed, 42 insertions(+), 57 deletions(-)

diff --git a/crypto/adiantum.c b/crypto/adiantum.c
index 5ee65c8ae1fdb..93abfe32e913c 100644
--- a/crypto/adiantum.c
+++ b/crypto/adiantum.c
@@ -40,7 +40,6 @@
  * needing to derive per-file keys.  So instead we use two blocks, or 32 bytes.
  */
 #define TWEAK_SIZE		32
-#define XCHACHA_NONCE_SIZE	24
 
 struct adiantum_tfm_ctx {
 	struct aes_key aes;
@@ -74,24 +73,6 @@ struct nhpoly1305_ctx {
 	__le64 nh_hash[NH_NUM_PASSES];
 };
 
-/* Initialize @state for XChaCha, starting at stream position 0. */
-static void adiantum_xchacha_init(struct chacha_state *state,
-				  const u32 key[CHACHA_KEY_WORDS], int nrounds,
-				  const u8 nonce[XCHACHA_NONCE_SIZE])
-{
-	u32 subkey[HCHACHA_OUT_WORDS];
-	u8 real_iv[CHACHA_IV_SIZE] = {};
-
-	chacha_init(state, key, nonce);
-	hchacha_block(state, subkey, nrounds);
-
-	memcpy(&real_iv[8], nonce + 16, 8);
-
-	chacha_init(state, subkey, real_iv);
-
-	memzero_explicit(subkey, sizeof(subkey));
-}
-
 /*
  * Given the XChaCha stream key K_S, derive the block cipher key K_E and the
  * hash key K_H as follows:
@@ -118,7 +99,7 @@ static int adiantum_setkey(struct crypto_skcipher *tfm,
 
 	/* Derive the subkeys */
 	memset(tctx->derived_keys, 0, sizeof(tctx->derived_keys));
-	adiantum_xchacha_init(&state, tctx->stream_key, nrounds, nonce);
+	xchacha_init(&state, tctx->stream_key, nonce, nrounds);
 	chacha_crypt(&state, tctx->derived_keys, tctx->derived_keys,
 		     sizeof(tctx->derived_keys), nrounds);
 	chacha_zeroize_state(&state);
@@ -488,8 +469,8 @@ static int adiantum_crypt(struct skcipher_request *req, bool enc)
 		if (round_up(stream_len, CHACHA_BLOCK_SIZE) <= req->cryptlen)
 			stream_len = round_up(stream_len, CHACHA_BLOCK_SIZE);
 
-		adiantum_xchacha_init(&state, tctx->stream_key, tctx->nrounds,
-				      rbuf.bytes);
+		xchacha_init(&state, tctx->stream_key, rbuf.bytes,
+			     tctx->nrounds);
 		adiantum_stream_xor(&state, tctx->nrounds, src, dst,
 				    stream_len);
 		chacha_zeroize_state(&state);
diff --git a/crypto/chacha.c b/crypto/chacha.c
index ec16d5a33f3cd..de6c991c3c7e4 100644
--- a/crypto/chacha.c
+++ b/crypto/chacha.c
@@ -46,25 +46,21 @@ static int chacha12_setkey(struct crypto_skcipher *tfm,
 }
 
 static int chacha_stream_xor(struct skcipher_request *req,
-			     const struct chacha_ctx *ctx,
-			     const u8 iv[CHACHA_IV_SIZE])
+			     struct chacha_state *state, int nrounds)
 {
 	struct skcipher_walk walk;
-	struct chacha_state state;
 	int err;
 
 	err = skcipher_walk_virt(&walk, req, false);
 
-	chacha_init(&state, ctx->key, iv);
-
 	while (walk.nbytes > 0) {
 		unsigned int nbytes = walk.nbytes;
 
 		if (nbytes < walk.total)
 			nbytes = round_down(nbytes, CHACHA_BLOCK_SIZE);
 
-		chacha_crypt(&state, walk.dst.virt.addr, walk.src.virt.addr,
-			     nbytes, ctx->nrounds);
+		chacha_crypt(state, walk.dst.virt.addr, walk.src.virt.addr,
+			     nbytes, nrounds);
 		err = skcipher_walk_done(&walk, walk.nbytes - nbytes);
 	}
 
@@ -75,29 +71,25 @@ static int crypto_chacha_crypt(struct skcipher_request *req)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
 	const struct chacha_ctx *ctx = crypto_skcipher_ctx(tfm);
+	struct chacha_state state;
 
-	return chacha_stream_xor(req, ctx, req->iv);
+	chacha_init(&state, ctx->key, req->iv);
+	return chacha_stream_xor(req, &state, ctx->nrounds);
 }
 
 static int crypto_xchacha_crypt(struct skcipher_request *req)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
 	const struct chacha_ctx *ctx = crypto_skcipher_ctx(tfm);
-	struct chacha_ctx subctx;
 	struct chacha_state state;
-	u8 real_iv[16];
 
-	/* Compute the subkey given the original key and first 128 nonce bits */
-	chacha_init(&state, ctx->key, req->iv);
-	hchacha_block(&state, subctx.key, ctx->nrounds);
-	subctx.nrounds = ctx->nrounds;
+	xchacha_init(&state, ctx->key, req->iv, ctx->nrounds);
 
-	/* Build the real IV */
-	memcpy(&real_iv[0], req->iv + 24, 8); /* stream position */
-	memcpy(&real_iv[8], req->iv + 16, 8); /* remaining 64 nonce bits */
+	/* The stream position comes after the 192-bit nonce in the IV */
+	state.x[12] = get_unaligned_le32(req->iv + 24);
+	state.x[13] = get_unaligned_le32(req->iv + 28);
 
-	/* Generate the stream and XOR it with the data */
-	return chacha_stream_xor(req, &subctx, real_iv);
+	return chacha_stream_xor(req, &state, ctx->nrounds);
 }
 
 static struct skcipher_alg algs[] = {
diff --git a/include/crypto/chacha.h b/include/crypto/chacha.h
index bacf253781d52..10071d7b03043 100644
--- a/include/crypto/chacha.h
+++ b/include/crypto/chacha.h
@@ -32,6 +32,7 @@
 
 /* 192-bit nonce, then 64-bit stream position */
 #define XCHACHA_IV_SIZE		32
+#define XCHACHA_NONCE_SIZE	24
 
 struct chacha_state {
 	u32 x[CHACHA_STATE_WORDS];
@@ -85,6 +86,28 @@ static inline void chacha_init(struct chacha_state *state,
 	state->x[15] = get_unaligned_le32(iv + 12);
 }
 
+/*
+ * Initialize @state for XChaCha with the given key and 192-bit nonce,
+ * starting at stream position 0.
+ */
+static inline void xchacha_init(struct chacha_state *state,
+				const u32 key[at_least CHACHA_KEY_WORDS],
+				const u8 nonce[at_least XCHACHA_NONCE_SIZE],
+				int nrounds)
+{
+	u32 subkey[HCHACHA_OUT_WORDS];
+	u8 iv[CHACHA_IV_SIZE] = {};
+
+	/* Compute the subkey given the original key and first 128 nonce bits */
+	chacha_init(state, key, nonce);
+	hchacha_block(state, subkey, nrounds);
+
+	memcpy(&iv[8], nonce + 16, 8);
+	chacha_init(state, subkey, iv);
+
+	memzero_explicit(subkey, sizeof(subkey));
+}
+
 void chacha_crypt(struct chacha_state *state, u8 *dst, const u8 *src,
 		  size_t bytes, int nrounds);
 
diff --git a/lib/crypto/chacha20poly1305.c b/lib/crypto/chacha20poly1305.c
index c3995ac8acb7c..20b6eadcda996 100644
--- a/lib/crypto/chacha20poly1305.c
+++ b/lib/crypto/chacha20poly1305.c
@@ -30,25 +30,14 @@ static void chacha_load_key(u32 *k, const u8 *in)
 	k[7] = get_unaligned_le32(in + 28);
 }
 
-static void xchacha_init(struct chacha_state *chacha_state,
-			 const u8 *key, const u8 *nonce)
+static void xchacha20_init(struct chacha_state *chacha_state,
+			   const u8 *key, const u8 *nonce)
 {
 	u32 k[CHACHA_KEY_WORDS];
-	u8 iv[CHACHA_IV_SIZE];
-
-	memset(iv, 0, 8);
-	memcpy(iv + 8, nonce + 16, 8);
 
 	chacha_load_key(k, key);
-
-	/* Compute the subkey given the original key and first 128 nonce bits */
-	chacha_init(chacha_state, k, nonce);
-	hchacha_block(chacha_state, k, 20);
-
-	chacha_init(chacha_state, k, iv);
-
+	xchacha_init(chacha_state, k, nonce, 20);
 	memzero_explicit(k, sizeof(k));
-	memzero_explicit(iv, sizeof(iv));
 }
 
 static void
@@ -116,7 +105,7 @@ void xchacha20poly1305_encrypt(u8 *dst, const u8 *src, const size_t src_len,
 {
 	struct chacha_state chacha_state;
 
-	xchacha_init(&chacha_state, key, nonce);
+	xchacha20_init(&chacha_state, key, nonce);
 	__chacha20poly1305_encrypt(dst, src, src_len, ad, ad_len,
 				   &chacha_state);
 }
@@ -203,7 +192,7 @@ bool xchacha20poly1305_decrypt(u8 *dst, const u8 *src, const size_t src_len,
 	if (unlikely(src_len < POLY1305_DIGEST_SIZE))
 		return false;
 
-	xchacha_init(&chacha_state, key, nonce);
+	xchacha20_init(&chacha_state, key, nonce);
 	return __chacha20poly1305_decrypt(dst, src, src_len, ad, ad_len,
 					  &chacha_state);
 }

base-commit: e1ec0b1e859b0f2261d64b3db95991c2da627af4
prerequisite-patch-id: 5268ec1436ad909487f950765a39a0cc6eac0c6a
prerequisite-patch-id: 0edefdce5d51065803ab84e3492634dcb9e0e53e
prerequisite-patch-id: 3b15e1e9837e10fe9a471cb5ef16e9f1d9d2f022
prerequisite-patch-id: c8aef1697a5fb33adb332f5a8fb27e6ee538969d
-- 
2.43.0

