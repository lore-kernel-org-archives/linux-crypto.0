Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798203129;
	b=j7Fbnc5+3nkbRv5jdo/fp7GjLHEffYo4cCpUe6wsurxd9kKCHluiFmOInWXZWXIsIYcG
	 P6CPq76hWs7on7lpXISf2UBTczSngm7XBAb+W5VErGBsw2XVpuC92EhV81c0DmCXbj61L
	 MMzszdn3libTrW5PpIP6xCelY1gmCpOTZD+WzIfH29vIRrn18T5EQbkqCuoyF613Sp72q
	 9sW16Xdgp8N32fZKD4SWs+VYL0KL19j7cKHCVZOiryef3lSfmXnOV13SYAylMnKin7oOP
	 YW2BKnh//wNYuQpru+aVWmaLirnLSsy8bAOy35u+p5tdbrJROxAPCemU2CwTcQi8lUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798203129;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YB55iAyOaETaHJEy2zCNEKtd9JhiORafdxeZ0VPN3rc=;
	b=eecECz9x/2HmMC88Wc1GLN2WtVFVGeb5qiZnAY+RXn/OFyyav8DiWfBRdXY/QO20mu9g
	 TVbj0YLUBRJ+UaG9W8xY57OmNiVZBEnunWGyp/86w3zTc00Q6CThBQov+Quk1PHGC3SAL
	 P/N1vu6y6aeFv9C3wOYSFmTdT1o8pRJBaOHfUFNtxWoCfeBZo9zvn72RZi7+HYCRYfs64
	 k6kT84nxQTxFmP2HNleaiybidr1xsa0jjxy6FKHjAq3OGjGl67qrItLZuASRF+ABipweF
	 VPTfGXxDtMF0CKwNzb7OFKOlZ2Y9IyefZwNFvM5T7HDeQZaF5icJ4+zN/GWOmYwrHCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=lPfUqYx9;
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 947B0606A320;
	Fri, 25 Dec 2026 12:52:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 947B0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=lPfUqYx9
Received: from email.seznam.cz
	by smtpc-mxd-6d8fb8bb44-lmf29
	(smtpc-mxd-6d8fb8bb44-lmf29 [2a02:598:96:8a00::1200:713])
	id 3178391dcf8c8bb731f6b705;
	Fri, 25 Dec 2026 13:51:36 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798203096; bh=YB55iAyOaETaHJEy2zCNEKtd9JhiORafdxeZ0VPN3rc=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=lPfUqYx93EGa7OyD3G+f0ADIkwcR0viAOjE8g8eAemOdkPiZLIwpgXOMGJBukQn74
	 m0oxNYz7Nl4iO9flKYB5hz9EEsRRfYxGTjFuSxKqnNTmchSjvBbtp/ysemtTDcAp3y
	 EfJxoYeHjSAnVGB8FfkTN00xibVb/qvKljVu8yhByzPR5vlPBnU5NBlJbL3XumokKw
	 KNfMBWrL3EaO8HaoJ2L2QxqH/wSLODvDyUfwJZn7I7y+l8zbF9EvoIlUy7fzi70xGf
	 Ke3s1JTpRrcnlj8QdJ/2YAZAeggl1ZzfEC/nMOAsuNwVCnDGJ8VubzUAnpayNvI18y
	 bd0lz1SYx4Gig==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-bx6cb (szn-email-smtpd/2.1.9) with ESMTPSA
	id cdfbe1d9-2802-48db-9177-5fc07adff6da;
	Fri, 25 Dec 2026 13:51:30 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Tomas Paukrt <tomaspaukrt@email.cz>,
	Eric Biggers <ebiggers@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Radu Solea <radu.solea@nxp.com>,
	Franck LENORMAND <franck.lenormand@nxp.com>,
	Leonard Crestez <cdleonard@gmail.com>,
	Marek Vasut <marex@denx.de>,
	linux-crypto@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/6] crypto: mxs-dcp - Remove the broken hashes
Date: Fri, 25 Dec 2026 13:48:32 +0100
Message-ID: <20261225124926.3025114-2-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225124926.3025114-1-tomaspaukrt@email.cz>
References: <20261225124926.3025114-1-tomaspaukrt@email.cz>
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

The state of a hash is kept in the hardware and in the context of the
transform, and partial blocks are collected in a bounce buffer that is
shared by all requests. The hashes of concurrent requests are therefore
mixed up, and the driver returns wrong digests without any error. This
includes digest(), if the requests use the same transform: with a thread
and a timer hashing at the same time, about 1 % of the digests were
wrong on i.MX6ULL.

Moreover, update(), final() and digest() take a mutex even in atomic
context, and export() and import() do not carry the state of the hash.

This cannot be fixed by a small patch, so remove the hashes. The
software implementations (CRYPTO_SHA1 and CRYPTO_SHA256) are used
instead, so they have to be enabled if the hashes are needed.

Suggested-by: Eric Biggers <ebiggers@kernel.org>
Fixes: 15b59e7c3733 ("crypto: mxs - Add Freescale MXS DCP driver")
Cc: stable@vger.kernel.org # v6.12+: e06ab2e9fb09: crypto: mxs-dcp - Fix softirq locking and completion
Cc: stable@vger.kernel.org # v6.12+: fbdcf4044e21: crypto: mxs-dcp - initialize queues before requesting IRQs
Cc: stable@vger.kernel.org # v6.12+
Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
---
 drivers/crypto/Kconfig   |   1 -
 drivers/crypto/mxs-dcp.c | 454 +--------------------------------------
 2 files changed, 3 insertions(+), 452 deletions(-)

diff --git a/drivers/crypto/Kconfig b/drivers/crypto/Kconfig
index 62322731e3c7..ffadde5f0e40 100644
--- a/drivers/crypto/Kconfig
+++ b/drivers/crypto/Kconfig
@@ -470,7 +470,6 @@ config CRYPTO_DEV_MXS_DCP
 	select CRYPTO_ECB
 	select CRYPTO_AES
 	select CRYPTO_SKCIPHER
-	select CRYPTO_HASH
 	help
 	  The Freescale i.MX23/i.MX28 has SHA1/SHA256 and AES128 CBC/ECB
 	  co-processor on the die.
diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index b0e21aaeaac0..ac021eccf051 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -18,32 +18,14 @@
 #include <soc/fsl/dcp.h>
 
 #include <crypto/aes.h>
-#include <crypto/sha1.h>
-#include <crypto/sha2.h>
-#include <crypto/internal/hash.h>
 #include <crypto/internal/skcipher.h>
 #include <crypto/scatterwalk.h>
 
 #define DCP_MAX_CHANS	4
 #define DCP_BUF_SZ	PAGE_SIZE
-#define DCP_SHA_PAY_SZ  64
 
 #define DCP_ALIGNMENT	64
 
-/*
- * Null hashes to align with hw behavior on imx6sl and ull
- * these are flipped for consistency with hw output
- */
-static const uint8_t sha1_null_hash[] =
-	"\x09\x07\xd8\xaf\x90\x18\x60\x95\xef\xbf"
-	"\x55\x32\x0d\x4b\x6b\x5e\xee\xa3\x39\xda";
-
-static const uint8_t sha256_null_hash[] =
-	"\x55\xb8\x52\x78\x1b\x99\x95\xa4"
-	"\x4c\x93\x9b\x64\xe4\x41\xae\x27"
-	"\x24\xb9\x6f\x99\xc8\xf4\xfb\x9a"
-	"\x14\x1c\xfc\x98\x42\xc4\xb0\xe3";
-
 /* DCP DMA descriptor. */
 struct dcp_dma_desc {
 	uint32_t	next_cmd_addr;
@@ -60,8 +42,6 @@ struct dcp_dma_desc {
 struct dcp_coherent_block {
 	uint8_t			aes_in_buf[DCP_BUF_SZ];
 	uint8_t			aes_out_buf[DCP_BUF_SZ];
-	uint8_t			sha_in_buf[DCP_BUF_SZ];
-	uint8_t			sha_out_buf[DCP_SHA_PAY_SZ];
 
 	uint8_t			aes_key[2 * AES_KEYSIZE_128];
 
@@ -84,7 +64,6 @@ struct dcp {
 };
 
 enum dcp_chan {
-	DCP_CHAN_HASH_SHA	= 0,
 	DCP_CHAN_CRYPTO		= 2,
 };
 
@@ -93,11 +72,6 @@ struct dcp_async_ctx {
 	enum dcp_chan	chan;
 	uint32_t	fill;
 
-	/* SHA Hash-specific context */
-	struct mutex			mutex;
-	uint32_t			alg;
-	unsigned int			hot:1;
-
 	/* Crypto-specific context */
 	struct crypto_skcipher		*fallback;
 	unsigned int			key_len;
@@ -111,16 +85,6 @@ struct dcp_aes_req_ctx {
 	struct skcipher_request fallback_req;	// keep at the end
 };
 
-struct dcp_sha_req_ctx {
-	unsigned int	init:1;
-	unsigned int	fini:1;
-};
-
-struct dcp_export_state {
-	struct dcp_sha_req_ctx req_ctx;
-	struct dcp_async_ctx async_ctx;
-};
-
 /*
  * There can even be only one instance of the MXS DCP due to the
  * design of Linux Crypto API.
@@ -601,322 +565,6 @@ static int mxs_dcp_paes_init_tfm(struct crypto_skcipher *tfm)
 	return 0;
 }
 
-/*
- * Hashing (SHA1/SHA256)
- */
-static int mxs_dcp_run_sha(struct ahash_request *req)
-{
-	struct dcp *sdcp = global_sdcp;
-	int ret;
-
-	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
-	struct dcp_async_ctx *actx = crypto_ahash_ctx(tfm);
-	struct dcp_sha_req_ctx *rctx = ahash_request_ctx(req);
-	struct dcp_dma_desc *desc = &sdcp->coh->desc[actx->chan];
-
-	dma_addr_t digest_phys = 0;
-	dma_addr_t buf_phys = dma_map_single(sdcp->dev, sdcp->coh->sha_in_buf,
-					     DCP_BUF_SZ, DMA_TO_DEVICE);
-
-	ret = dma_mapping_error(sdcp->dev, buf_phys);
-	if (ret)
-		return ret;
-
-	/* Fill in the DMA descriptor. */
-	desc->control0 = MXS_DCP_CONTROL0_DECR_SEMAPHORE |
-		    MXS_DCP_CONTROL0_INTERRUPT |
-		    MXS_DCP_CONTROL0_ENABLE_HASH;
-	if (rctx->init)
-		desc->control0 |= MXS_DCP_CONTROL0_HASH_INIT;
-
-	desc->control1 = actx->alg;
-	desc->next_cmd_addr = 0;
-	desc->source = buf_phys;
-	desc->destination = 0;
-	desc->size = actx->fill;
-	desc->payload = 0;
-	desc->status = 0;
-
-	/*
-	 * Align driver with hw behavior when generating null hashes
-	 */
-	if (rctx->init && rctx->fini && desc->size == 0) {
-		struct hash_alg_common *halg = crypto_hash_alg_common(tfm);
-		const uint8_t *sha_buf =
-			(actx->alg == MXS_DCP_CONTROL1_HASH_SELECT_SHA1) ?
-			sha1_null_hash : sha256_null_hash;
-		memcpy(sdcp->coh->sha_out_buf, sha_buf, halg->digestsize);
-		ret = 0;
-		goto done_run;
-	}
-
-	/* Set HASH_TERM bit for last transfer block. */
-	if (rctx->fini) {
-		digest_phys = dma_map_single(sdcp->dev, sdcp->coh->sha_out_buf,
-					     DCP_SHA_PAY_SZ, DMA_FROM_DEVICE);
-		ret = dma_mapping_error(sdcp->dev, digest_phys);
-		if (ret)
-			goto done_run;
-
-		desc->control0 |= MXS_DCP_CONTROL0_HASH_TERM;
-		desc->payload = digest_phys;
-	}
-
-	ret = mxs_dcp_start_dma(actx);
-
-	if (rctx->fini)
-		dma_unmap_single(sdcp->dev, digest_phys, DCP_SHA_PAY_SZ,
-				 DMA_FROM_DEVICE);
-
-done_run:
-	dma_unmap_single(sdcp->dev, buf_phys, DCP_BUF_SZ, DMA_TO_DEVICE);
-
-	return ret;
-}
-
-static int dcp_sha_req_to_buf(struct crypto_async_request *arq)
-{
-	struct dcp *sdcp = global_sdcp;
-
-	struct ahash_request *req = ahash_request_cast(arq);
-	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
-	struct dcp_async_ctx *actx = crypto_ahash_ctx(tfm);
-	struct dcp_sha_req_ctx *rctx = ahash_request_ctx(req);
-	struct hash_alg_common *halg = crypto_hash_alg_common(tfm);
-
-	uint8_t *in_buf = sdcp->coh->sha_in_buf;
-	uint8_t *out_buf = sdcp->coh->sha_out_buf;
-
-	struct scatterlist *src;
-
-	unsigned int i, len, clen, oft = 0;
-	int ret;
-
-	int fin = rctx->fini;
-	if (fin)
-		rctx->fini = 0;
-
-	src = req->src;
-	len = req->nbytes;
-
-	while (len) {
-		if (actx->fill + len > DCP_BUF_SZ)
-			clen = DCP_BUF_SZ - actx->fill;
-		else
-			clen = len;
-
-		scatterwalk_map_and_copy(in_buf + actx->fill, src, oft, clen,
-					 0);
-
-		len -= clen;
-		oft += clen;
-		actx->fill += clen;
-
-		/*
-		 * If we filled the buffer and still have some
-		 * more data, submit the buffer.
-		 */
-		if (len && actx->fill == DCP_BUF_SZ) {
-			ret = mxs_dcp_run_sha(req);
-			if (ret)
-				return ret;
-			actx->fill = 0;
-			rctx->init = 0;
-		}
-	}
-
-	if (fin) {
-		rctx->fini = 1;
-
-		/* Submit whatever is left. */
-		if (!req->result)
-			return -EINVAL;
-
-		ret = mxs_dcp_run_sha(req);
-		if (ret)
-			return ret;
-
-		actx->fill = 0;
-
-		/* For some reason the result is flipped */
-		for (i = 0; i < halg->digestsize; i++)
-			req->result[i] = out_buf[halg->digestsize - i - 1];
-	}
-
-	return 0;
-}
-
-static int dcp_chan_thread_sha(void *data)
-{
-	struct dcp *sdcp = global_sdcp;
-	const int chan = DCP_CHAN_HASH_SHA;
-
-	struct crypto_async_request *backlog;
-	struct crypto_async_request *arq;
-	int ret;
-
-	while (!kthread_should_stop()) {
-		set_current_state(TASK_INTERRUPTIBLE);
-
-		spin_lock_bh(&sdcp->lock[chan]);
-		backlog = crypto_get_backlog(&sdcp->queue[chan]);
-		arq = crypto_dequeue_request(&sdcp->queue[chan]);
-		spin_unlock_bh(&sdcp->lock[chan]);
-
-		if (!backlog && !arq) {
-			schedule();
-			continue;
-		}
-
-		set_current_state(TASK_RUNNING);
-
-		if (backlog) {
-			local_bh_disable();
-			crypto_request_complete(backlog, -EINPROGRESS);
-			local_bh_enable();
-		}
-
-		if (arq) {
-			ret = dcp_sha_req_to_buf(arq);
-			local_bh_disable();
-			crypto_request_complete(arq, ret);
-			local_bh_enable();
-		}
-	}
-
-	return 0;
-}
-
-static int dcp_sha_init(struct ahash_request *req)
-{
-	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
-	struct dcp_async_ctx *actx = crypto_ahash_ctx(tfm);
-
-	struct hash_alg_common *halg = crypto_hash_alg_common(tfm);
-
-	/*
-	 * Start hashing session. The code below only inits the
-	 * hashing session context, nothing more.
-	 */
-	memset(actx, 0, sizeof(*actx));
-
-	if (strcmp(halg->base.cra_name, "sha1") == 0)
-		actx->alg = MXS_DCP_CONTROL1_HASH_SELECT_SHA1;
-	else
-		actx->alg = MXS_DCP_CONTROL1_HASH_SELECT_SHA256;
-
-	actx->fill = 0;
-	actx->hot = 0;
-	actx->chan = DCP_CHAN_HASH_SHA;
-
-	mutex_init(&actx->mutex);
-
-	return 0;
-}
-
-static int dcp_sha_update_fx(struct ahash_request *req, int fini)
-{
-	struct dcp *sdcp = global_sdcp;
-
-	struct dcp_sha_req_ctx *rctx = ahash_request_ctx(req);
-	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
-	struct dcp_async_ctx *actx = crypto_ahash_ctx(tfm);
-
-	int ret;
-
-	/*
-	 * Ignore requests that have no data in them and are not
-	 * the trailing requests in the stream of requests.
-	 */
-	if (!req->nbytes && !fini)
-		return 0;
-
-	mutex_lock(&actx->mutex);
-
-	rctx->fini = fini;
-
-	if (!actx->hot) {
-		actx->hot = 1;
-		rctx->init = 1;
-	}
-
-	spin_lock_bh(&sdcp->lock[actx->chan]);
-	ret = crypto_enqueue_request(&sdcp->queue[actx->chan], &req->base);
-	spin_unlock_bh(&sdcp->lock[actx->chan]);
-
-	wake_up_process(sdcp->thread[actx->chan]);
-	mutex_unlock(&actx->mutex);
-
-	return ret;
-}
-
-static int dcp_sha_update(struct ahash_request *req)
-{
-	return dcp_sha_update_fx(req, 0);
-}
-
-static int dcp_sha_final(struct ahash_request *req)
-{
-	ahash_request_set_crypt(req, NULL, req->result, 0);
-	req->nbytes = 0;
-	return dcp_sha_update_fx(req, 1);
-}
-
-static int dcp_sha_finup(struct ahash_request *req)
-{
-	return dcp_sha_update_fx(req, 1);
-}
-
-static int dcp_sha_digest(struct ahash_request *req)
-{
-	int ret;
-
-	ret = dcp_sha_init(req);
-	if (ret)
-		return ret;
-
-	return dcp_sha_finup(req);
-}
-
-static int dcp_sha_import(struct ahash_request *req, const void *in)
-{
-	struct dcp_sha_req_ctx *rctx = ahash_request_ctx(req);
-	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
-	struct dcp_async_ctx *actx = crypto_ahash_ctx(tfm);
-	const struct dcp_export_state *export = in;
-
-	memset(rctx, 0, sizeof(struct dcp_sha_req_ctx));
-	memset(actx, 0, sizeof(struct dcp_async_ctx));
-	memcpy(rctx, &export->req_ctx, sizeof(struct dcp_sha_req_ctx));
-	memcpy(actx, &export->async_ctx, sizeof(struct dcp_async_ctx));
-
-	return 0;
-}
-
-static int dcp_sha_export(struct ahash_request *req, void *out)
-{
-	struct dcp_sha_req_ctx *rctx_state = ahash_request_ctx(req);
-	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
-	struct dcp_async_ctx *actx_state = crypto_ahash_ctx(tfm);
-	struct dcp_export_state *export = out;
-
-	memcpy(&export->req_ctx, rctx_state, sizeof(struct dcp_sha_req_ctx));
-	memcpy(&export->async_ctx, actx_state, sizeof(struct dcp_async_ctx));
-
-	return 0;
-}
-
-static int dcp_sha_cra_init(struct crypto_tfm *tfm)
-{
-	crypto_ahash_set_reqsize(__crypto_ahash_cast(tfm),
-				 sizeof(struct dcp_sha_req_ctx));
-	return 0;
-}
-
-static void dcp_sha_cra_exit(struct crypto_tfm *tfm)
-{
-}
-
 /* AES 128 ECB and AES 128 CBC */
 static struct skcipher_alg dcp_aes_algs[] = {
 	{
@@ -992,58 +640,6 @@ static struct skcipher_alg dcp_aes_algs[] = {
 	},
 };
 
-/* SHA1 */
-static struct ahash_alg dcp_sha1_alg = {
-	.init	= dcp_sha_init,
-	.update	= dcp_sha_update,
-	.final	= dcp_sha_final,
-	.finup	= dcp_sha_finup,
-	.digest	= dcp_sha_digest,
-	.import = dcp_sha_import,
-	.export = dcp_sha_export,
-	.halg	= {
-		.digestsize	= SHA1_DIGEST_SIZE,
-		.statesize	= sizeof(struct dcp_export_state),
-		.base		= {
-			.cra_name		= "sha1",
-			.cra_driver_name	= "sha1-dcp",
-			.cra_priority		= 400,
-			.cra_flags		= CRYPTO_ALG_ASYNC,
-			.cra_blocksize		= SHA1_BLOCK_SIZE,
-			.cra_ctxsize		= sizeof(struct dcp_async_ctx),
-			.cra_module		= THIS_MODULE,
-			.cra_init		= dcp_sha_cra_init,
-			.cra_exit		= dcp_sha_cra_exit,
-		},
-	},
-};
-
-/* SHA256 */
-static struct ahash_alg dcp_sha256_alg = {
-	.init	= dcp_sha_init,
-	.update	= dcp_sha_update,
-	.final	= dcp_sha_final,
-	.finup	= dcp_sha_finup,
-	.digest	= dcp_sha_digest,
-	.import = dcp_sha_import,
-	.export = dcp_sha_export,
-	.halg	= {
-		.digestsize	= SHA256_DIGEST_SIZE,
-		.statesize	= sizeof(struct dcp_export_state),
-		.base		= {
-			.cra_name		= "sha256",
-			.cra_driver_name	= "sha256-dcp",
-			.cra_priority		= 400,
-			.cra_flags		= CRYPTO_ALG_ASYNC,
-			.cra_blocksize		= SHA256_BLOCK_SIZE,
-			.cra_ctxsize		= sizeof(struct dcp_async_ctx),
-			.cra_module		= THIS_MODULE,
-			.cra_init		= dcp_sha_cra_init,
-			.cra_exit		= dcp_sha_cra_exit,
-		},
-	},
-};
-
 static irqreturn_t mxs_dcp_irq(int irq, void *context)
 {
 	struct dcp *sdcp = context;
@@ -1157,21 +753,13 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, sdcp);
 
-	/* Create the SHA and AES handler threads. */
-	sdcp->thread[DCP_CHAN_HASH_SHA] = kthread_run(dcp_chan_thread_sha,
-						      NULL, "mxs_dcp_chan/sha");
-	if (IS_ERR(sdcp->thread[DCP_CHAN_HASH_SHA])) {
-		dev_err(dev, "Error starting SHA thread!\n");
-		ret = PTR_ERR(sdcp->thread[DCP_CHAN_HASH_SHA]);
-		return ret;
-	}
-
+	/* Create the AES handler thread. */
 	sdcp->thread[DCP_CHAN_CRYPTO] = kthread_run(dcp_chan_thread_aes,
 						    NULL, "mxs_dcp_chan/aes");
 	if (IS_ERR(sdcp->thread[DCP_CHAN_CRYPTO])) {
-		dev_err(dev, "Error starting SHA thread!\n");
+		dev_err(dev, "Error starting AES thread!\n");
 		ret = PTR_ERR(sdcp->thread[DCP_CHAN_CRYPTO]);
-		goto err_destroy_sha_thread;
+		return ret;
 	}
 
 	/* Register the various crypto algorithms. */
@@ -1187,40 +775,11 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 		}
 	}
 
-	if (sdcp->caps & MXS_DCP_CAPABILITY1_SHA1) {
-		ret = crypto_register_ahash(&dcp_sha1_alg);
-		if (ret) {
-			dev_err(dev, "Failed to register %s hash!\n",
-				dcp_sha1_alg.halg.base.cra_name);
-			goto err_unregister_aes;
-		}
-	}
-
-	if (sdcp->caps & MXS_DCP_CAPABILITY1_SHA256) {
-		ret = crypto_register_ahash(&dcp_sha256_alg);
-		if (ret) {
-			dev_err(dev, "Failed to register %s hash!\n",
-				dcp_sha256_alg.halg.base.cra_name);
-			goto err_unregister_sha1;
-		}
-	}
-
 	return 0;
 
-err_unregister_sha1:
-	if (sdcp->caps & MXS_DCP_CAPABILITY1_SHA1)
-		crypto_unregister_ahash(&dcp_sha1_alg);
-
-err_unregister_aes:
-	if (sdcp->caps & MXS_DCP_CAPABILITY1_AES128)
-		crypto_unregister_skciphers(dcp_aes_algs, ARRAY_SIZE(dcp_aes_algs));
-
 err_destroy_aes_thread:
 	kthread_stop(sdcp->thread[DCP_CHAN_CRYPTO]);
 
-err_destroy_sha_thread:
-	kthread_stop(sdcp->thread[DCP_CHAN_HASH_SHA]);
-
 	return ret;
 }
 
@@ -1228,16 +787,9 @@ static void mxs_dcp_remove(struct platform_device *pdev)
 {
 	struct dcp *sdcp = platform_get_drvdata(pdev);
 
-	if (sdcp->caps & MXS_DCP_CAPABILITY1_SHA256)
-		crypto_unregister_ahash(&dcp_sha256_alg);
-
-	if (sdcp->caps & MXS_DCP_CAPABILITY1_SHA1)
-		crypto_unregister_ahash(&dcp_sha1_alg);
-
 	if (sdcp->caps & MXS_DCP_CAPABILITY1_AES128)
 		crypto_unregister_skciphers(dcp_aes_algs, ARRAY_SIZE(dcp_aes_algs));
 
-	kthread_stop(sdcp->thread[DCP_CHAN_HASH_SHA]);
 	kthread_stop(sdcp->thread[DCP_CHAN_CRYPTO]);
 
 	platform_set_drvdata(pdev, NULL);
-- 
2.43.0

