Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067073;
	b=4zT7MX4rlwQNDw95tx1LzLdAv7jDEYr3/Z1JhYKCUf3EfsgykLThz3FndeP5wT6DOFa0
	 CAsy8VZqPCHskKvKUhKjjPJmnTyUCv8IdlGZFWs2Hhhacrp020NPDc8QwSO2h1Ln6PMqa
	 jR1orJ/VmeH7GmrQ7wKTzrZa4WK7h9lUxa5Qa9diRf3LipDRzbwv6StxokHaFjVx+ip/7
	 pZXM4pJgIo5xBdNwUDRdswbcVDQ8AC96djqVOedKulGDfEwOrL/min9DbU/imwPiTgbq7
	 C+5R2zQVt8WLHnswZrkQy52R2rs8DSjMi2xSbbcYunbVjc5gAnjMXgsKGp5xWV1q2dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067073;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WqD2ygN3PCk7B2f21VeTI6zQFL/Xko2AVS1CzUo41pE=;
	b=nhP8Ol2ToxZ4StIJ2KULGZjBf/YqQCYVqXvEow58H0McwOQ0HmvZ/tZp27EG8X2Zktw/
	 vTboy0zXz17qqbO52BjcSW6g3qKML8Oqe6tuWObpXSF2B+yfJeCJHS3jOiAJaDJ7ykhHY
	 CfC80mpKWH5/hPtQDkPlzTcfvf/Y+rBgDvjXafgTF0bB/W8415BRiWIFfgXfCo/ZwJnrt
	 vWIYqCbDA6nXF1z+IF/U2p+sY1miiTmk6Js/p7+tsEDdXb6pGiPbrinybPPR/VvVqDnbp
	 tY7eR5zvJU1x2syiv/v0f/yt8iCPlDX4aljWAbwGA8moLvu2oZH1VREMUSVyQT/i5aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ncSbxQQ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE60606A31A
	for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 23:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ncSbxQQ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1411F1F000DA;
	Wed, 23 Dec 2026 23:04:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067073;
	bh=WqD2ygN3PCk7B2f21VeTI6zQFL/Xko2AVS1CzUo41pE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ncSbxQQ5HNpd0TOpth+QzIgKoX+egu+jNKCKitytxb2xvaBlDo0lrzL9ipvbThFg0
	 bJPpyp1oezYMJ4KMolMQ/I7rqtw8yRghzkYjn3jceDnt2zn0tb4NYHkQGtNyu/sWnl
	 42Ul7NYfrImUmikCjA1/V8sfGKpLS4/mQSd38Gz1jOd3SE3Lbn0BlBLsAgByADTqQR
	 LDjEPzCAbIJ2235N/dYAOrlCxRUuDrNw+7CxojUqeC7LKyOwDydwMGpvQ13YtTv+0e
	 6rfu1PnCVlxUzxq7E3qd3pdakeQ7dGZjmm0lGx3yxjGVxapLDvHWBGUFitPd7Bpnfs
	 qTjd+nXFtgTiQ==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: Ruofan Zhu <zhuzhuzhuzai@gmail.com>,
	Forest Huang <foresthhys@163.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 6/6] crypto: skcipher - Remove unused statesize, export, and import support
Date: Wed, 23 Dec 2026 15:02:18 -0800
Message-ID: <20261223230218.34649-7-ebiggers@kernel.org>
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

Commit 0ae4dcc1ebf6 ("crypto: skcipher - Add internal state support"),
commit 662ea18d089b ("crypto: skcipher - Make use of internal state"),
and commit 99bd99d3e3a7 ("crypto: algif_skcipher - Fix stream cipher
chaining") added statesize, export, and import support to skcipher.
This was an attempt to support incremental en/decryption with
length-preserving algorithms for which incremental use is possible but
the needed state is more than the IV buffer.

In practice, this was only ever wired up for ARC4, for which
crypto_{l,}skcipher support has now been removed.  This makes this code
entirely unused.  ChaCha could in theory have used this, but in practice
it was never wired up, and ChaCha has a lib/crypto/ API too.

Remove this unused code.

As a side effect, the statesize field in /proc/crypto goes away for
skcipher algorithms.  It is unlikely that anyone is depending on it,
especially given that it was 0 for everything except arc4.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 crypto/algif_skcipher.c   | 52 -----------------------------
 crypto/skcipher.c         | 38 +--------------------
 include/crypto/if_alg.h   |  2 --
 include/crypto/skcipher.h | 70 ---------------------------------------
 4 files changed, 1 insertion(+), 161 deletions(-)

diff --git a/crypto/algif_skcipher.c b/crypto/algif_skcipher.c
index cece9cf387ccd..4e9c9a947e47c 100644
--- a/crypto/algif_skcipher.c
+++ b/crypto/algif_skcipher.c
@@ -67,38 +67,6 @@ static int skcipher_sendmsg(struct socket *sock, struct msghdr *msg,
 			      crypto_skcipher_chunksize(tfm));
 }
 
-static int algif_skcipher_export(struct sock *sk, struct skcipher_request *req)
-{
-	struct alg_sock *ask = alg_sk(sk);
-	struct crypto_skcipher *tfm;
-	struct af_alg_ctx *ctx;
-	struct alg_sock *pask;
-	unsigned statesize;
-	struct sock *psk;
-	int err;
-
-	if (!(req->base.flags & CRYPTO_SKCIPHER_REQ_NOTFINAL))
-		return 0;
-
-	ctx = ask->private;
-	psk = ask->parent;
-	pask = alg_sk(psk);
-	tfm = pask->private;
-
-	statesize = crypto_skcipher_statesize(tfm);
-	ctx->state = sock_kmalloc(sk, statesize, GFP_ATOMIC);
-	if (!ctx->state)
-		return -ENOMEM;
-
-	err = crypto_skcipher_export(req, ctx->state);
-	if (err) {
-		sock_kzfree_s(sk, ctx->state, statesize);
-		ctx->state = NULL;
-	}
-
-	return err;
-}
-
 static int _skcipher_recvmsg(struct socket *sock, struct msghdr *msg,
 			     size_t ignored, int flags)
 {
@@ -110,7 +78,6 @@ static int _skcipher_recvmsg(struct socket *sock, struct msghdr *msg,
 	struct crypto_skcipher *tfm = pask->private;
 	unsigned int bs = crypto_skcipher_chunksize(tfm);
 	struct af_alg_async_req *areq;
-	unsigned cflags = 0;
 	int err = 0;
 	size_t len = 0;
 
@@ -145,8 +112,6 @@ static int _skcipher_recvmsg(struct socket *sock, struct msghdr *msg,
 			err = -EINVAL;
 			goto free;
 		}
-
-		cflags |= CRYPTO_SKCIPHER_REQ_NOTFINAL;
 	}
 
 	/*
@@ -171,18 +136,7 @@ static int _skcipher_recvmsg(struct socket *sock, struct msghdr *msg,
 	skcipher_request_set_crypt(&areq->cra_u.skcipher_req, areq->tsgl,
 				   areq->first_rsgl.sgl.sgt.sgl, len, ctx->iv);
 
-	if (ctx->state) {
-		err = crypto_skcipher_import(&areq->cra_u.skcipher_req,
-					     ctx->state);
-		sock_kzfree_s(sk, ctx->state, crypto_skcipher_statesize(tfm));
-		ctx->state = NULL;
-		if (err)
-			goto free;
-		cflags |= CRYPTO_SKCIPHER_REQ_CONT;
-	}
-
 	skcipher_request_set_callback(&areq->cra_u.skcipher_req,
-				      cflags |
 				      CRYPTO_TFM_REQ_MAY_SLEEP |
 				      CRYPTO_TFM_REQ_MAY_BACKLOG,
 				      crypto_req_done, &ctx->wait);
@@ -191,10 +145,6 @@ static int _skcipher_recvmsg(struct socket *sock, struct msghdr *msg,
 		crypto_skcipher_decrypt(&areq->cra_u.skcipher_req),
 					 &ctx->wait);
 
-	if (!err)
-		err = algif_skcipher_export(
-			sk, &areq->cra_u.skcipher_req);
-
 free:
 	af_alg_free_resources(areq);
 
@@ -366,8 +316,6 @@ static void skcipher_sock_destruct(struct sock *sk)
 
 	af_alg_pull_tsgl(sk, ctx->used, NULL);
 	sock_kzfree_s(sk, ctx->iv, crypto_skcipher_ivsize(tfm));
-	if (ctx->state)
-		sock_kzfree_s(sk, ctx->state, crypto_skcipher_statesize(tfm));
 	sock_kfree_s(sk, ctx, ctx->len);
 	af_alg_release_parent(sk);
 }
diff --git a/crypto/skcipher.c b/crypto/skcipher.c
index 21db13c23d9dd..85ffb6b6a6643 100644
--- a/crypto/skcipher.c
+++ b/crypto/skcipher.c
@@ -431,34 +431,6 @@ int crypto_skcipher_decrypt(struct skcipher_request *req)
 }
 EXPORT_SYMBOL_GPL(crypto_skcipher_decrypt);
 
-static int skcipher_noexport(struct skcipher_request *req, void *out)
-{
-	return 0;
-}
-
-static int skcipher_noimport(struct skcipher_request *req, const void *in)
-{
-	return 0;
-}
-
-int crypto_skcipher_export(struct skcipher_request *req, void *out)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct skcipher_alg *alg = crypto_skcipher_alg(tfm);
-
-	return alg->export(req, out);
-}
-EXPORT_SYMBOL_GPL(crypto_skcipher_export);
-
-int crypto_skcipher_import(struct skcipher_request *req, const void *in)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	struct skcipher_alg *alg = crypto_skcipher_alg(tfm);
-
-	return alg->import(req, in);
-}
-EXPORT_SYMBOL_GPL(crypto_skcipher_import);
-
 static void crypto_skcipher_exit_tfm(struct crypto_tfm *tfm)
 {
 	struct crypto_skcipher *skcipher = __crypto_skcipher_cast(tfm);
@@ -507,7 +479,6 @@ static void __maybe_unused crypto_skcipher_show(struct seq_file *m,
 	seq_printf(m, "ivsize       : %u\n", skcipher->ivsize);
 	seq_printf(m, "chunksize    : %u\n", skcipher->chunksize);
 	seq_printf(m, "walksize     : %u\n", skcipher->walksize);
-	seq_printf(m, "statesize    : %u\n", skcipher->statesize);
 }
 
 static int __maybe_unused crypto_skcipher_report(
@@ -597,8 +568,7 @@ static int skcipher_prepare_alg(struct skcipher_alg *alg)
 	struct crypto_alg *base = &alg->base;
 
 	if (alg->ivsize > PAGE_SIZE / 8 || alg->chunksize > PAGE_SIZE / 8 ||
-	    alg->walksize > PAGE_SIZE / 8 || alg->statesize > PAGE_SIZE / 2 ||
-	    (alg->ivsize + alg->statesize) > PAGE_SIZE / 2)
+	    alg->walksize > PAGE_SIZE / 8)
 		return -EINVAL;
 
 	if (!alg->chunksize)
@@ -606,12 +576,6 @@ static int skcipher_prepare_alg(struct skcipher_alg *alg)
 	if (!alg->walksize)
 		alg->walksize = alg->chunksize;
 
-	if (!alg->statesize) {
-		alg->import = skcipher_noimport;
-		alg->export = skcipher_noexport;
-	} else if (!(alg->import && alg->export))
-		return -EINVAL;
-
 	base->cra_type = &crypto_skcipher_type;
 	base->cra_flags &= ~CRYPTO_ALG_TYPE_MASK;
 	base->cra_flags |= CRYPTO_ALG_TYPE_SKCIPHER;
diff --git a/include/crypto/if_alg.h b/include/crypto/if_alg.h
index ac2e3365f2e2d..9dcfa04d11e60 100644
--- a/include/crypto/if_alg.h
+++ b/include/crypto/if_alg.h
@@ -120,7 +120,6 @@ struct af_alg_async_req {
  *
  * @tsgl_list:		Link to TX SGL
  * @iv:			IV for cipher operation
- * @state:		Existing state for continuing operation
  * @aead_assoclen:	Length of AAD for AEAD cipher operations
  * @wait:		For waiting for completion of async crypto ops
  * @used:		TX bytes sent to kernel. This variable is used to
@@ -143,7 +142,6 @@ struct af_alg_ctx {
 	struct list_head tsgl_list;
 
 	void *iv;
-	void *state;
 	size_t aead_assoclen;
 
 	struct crypto_wait wait;
diff --git a/include/crypto/skcipher.h b/include/crypto/skcipher.h
index d12fc2b0f5b02..79043406f7670 100644
--- a/include/crypto/skcipher.h
+++ b/include/crypto/skcipher.h
@@ -15,11 +15,6 @@
 #include <linux/string.h>
 #include <linux/types.h>
 
-/* Set this bit if the skcipher operation is a continuation. */
-#define CRYPTO_SKCIPHER_REQ_CONT	0x00000001
-/* Set this bit if the skcipher operation is not final. */
-#define CRYPTO_SKCIPHER_REQ_NOTFINAL	0x00000002
-
 struct scatterlist;
 
 /**
@@ -89,17 +84,6 @@ struct crypto_sync_skcipher {
  *	     be called in parallel with the same transformation object.
  * @decrypt: Decrypt a single block. This is a reverse counterpart to @encrypt
  *	     and the conditions are exactly the same.
- * @export: Export partial state of the transformation. This function dumps the
- *	    entire state of the ongoing transformation into a provided block of
- *	    data so it can be @import 'ed back later on. This is useful in case
- *	    you want to save partial result of the transformation after
- *	    processing certain amount of data and reload this partial result
- *	    multiple times later on for multiple re-use. No data processing
- *	    happens at this point.
- * @import: Import partial state of the transformation. This function loads the
- *	    entire state of the ongoing transformation from a provided block of
- *	    data so the transformation can continue from this point onward. No
- *	    data processing happens at this point.
  * @init: Initialize the cryptographic transformation object. This function
  *	  is used to initialize the cryptographic transformation object.
  *	  This function is called only once at the instantiation time, right
@@ -118,7 +102,6 @@ struct crypto_sync_skcipher {
  * @walksize: Equal to the chunk size except in cases where the algorithm is
  * 	      considerably more efficient if it can operate on multiple chunks
  * 	      in parallel. Should be a multiple of chunksize.
- * @statesize: Size of the internal state for the algorithm.
  * @base: Definition of a generic crypto algorithm.
  *
  * All fields except @ivsize are mandatory and must be filled.
@@ -128,8 +111,6 @@ struct skcipher_alg {
 	              unsigned int keylen);
 	int (*encrypt)(struct skcipher_request *req);
 	int (*decrypt)(struct skcipher_request *req);
-	int (*export)(struct skcipher_request *req, void *out);
-	int (*import)(struct skcipher_request *req, const void *in);
 	int (*init)(struct crypto_skcipher *tfm);
 	void (*exit)(struct crypto_skcipher *tfm);
 
@@ -138,7 +119,6 @@ struct skcipher_alg {
 	unsigned int ivsize;
 	unsigned int chunksize;
 	unsigned int walksize;
-	unsigned int statesize;
 
 	struct crypto_alg base;
 };
@@ -319,23 +299,6 @@ static inline unsigned int crypto_skcipher_chunksize(
 	return crypto_skcipher_alg(tfm)->chunksize;
 }
 
-/**
- * crypto_skcipher_statesize() - obtain state size
- * @tfm: cipher handle
- *
- * Some algorithms cannot be chained with the IV alone.  They carry
- * internal state which must be replicated if data is to be processed
- * incrementally.  The size of that state can be obtained with this
- * function.
- *
- * Return: state size in bytes
- */
-static inline unsigned int crypto_skcipher_statesize(
-	struct crypto_skcipher *tfm)
-{
-	return crypto_skcipher_alg(tfm)->statesize;
-}
-
 static inline unsigned int crypto_sync_skcipher_blocksize(
 	struct crypto_sync_skcipher *tfm)
 {
@@ -469,39 +432,6 @@ int crypto_skcipher_encrypt(struct skcipher_request *req);
  */
 int crypto_skcipher_decrypt(struct skcipher_request *req);
 
-/**
- * crypto_skcipher_export() - export partial state
- * @req: reference to the skcipher_request handle that holds all information
- *	 needed to perform the operation
- * @out: output buffer of sufficient size that can hold the state
- *
- * Export partial state of the transformation. This function dumps the
- * entire state of the ongoing transformation into a provided block of
- * data so it can be @import 'ed back later on. This is useful in case
- * you want to save partial result of the transformation after
- * processing certain amount of data and reload this partial result
- * multiple times later on for multiple re-use. No data processing
- * happens at this point.
- *
- * Return: 0 if the cipher operation was successful; < 0 if an error occurred
- */
-int crypto_skcipher_export(struct skcipher_request *req, void *out);
-
-/**
- * crypto_skcipher_import() - import partial state
- * @req: reference to the skcipher_request handle that holds all information
- *	 needed to perform the operation
- * @in: buffer holding the state
- *
- * Import partial state of the transformation. This function loads the
- * entire state of the ongoing transformation from a provided block of
- * data so the transformation can continue from this point onward. No
- * data processing happens at this point.
- *
- * Return: 0 if the cipher operation was successful; < 0 if an error occurred
- */
-int crypto_skcipher_import(struct skcipher_request *req, const void *in);
-
 /**
  * DOC: Symmetric Key Cipher Request Handle
  *
-- 
2.98.0

