Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793278;
	b=bimrtGR3m55AkgaJdLWyhnCJiKc4VwU0H14aMJ0bsm35tsWha3QDYVCF6XTRqYz7Fm8I
	 ibJjg1OicCqxlLj4M9+BCPWoKn93fY0sts1IhrInjy9SrQAn+gwsZj94Au3mh4nPSuxaX
	 E25ih8FUUZeWQegav6379Fz5w1K3XXty2CfAlNaBxgmCy+vpKi8sJjPwOf9n5++tii2eO
	 5B8B5KtQEb4MZFxSbpFSN662xJrG1GdUfcMytUi06lPH57q0oL24td3JcE4X40NesX36R
	 uDAPstLelI3yN06C6Df4VnnMtcdL0/RoQ0h3LZ69EpU9FqmCBbkqTj/L2tmLFAOe9UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793278;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rKoK2eWqi2kLQiGlc8tI3hIYb2qCKQXx0t49Qe6UMwo=;
	b=ORkMYseIP5AARP2tzYQSBO0gNujB08eXqlgrphZfv8tFNyxAQ4Dl/4BD47Gtm0JoiCGb
	 l/ZI58tfo957T04WfSPplJd/pjiz67Xzt8Nt2Te7D84/wYgt0UQKqPPVF/lzSalTCxFSE
	 XfJrGayhreKKEYcgleyahLCl7ISfCk9+FCYpaypifMaBV3UHQCpnsqZoTWtlHqKPXcarx
	 qnO0szd5zHOFWPVkXxxFfVYR1NSt3Nm9p+hSkBVoXyX33CfxZPJhy+H94lYw+1AQaX77I
	 wU9uiE0Vvs6PmlM8b40yNnNDjMXijkJ1e2DbBEZnsNBAFboe/EMnmNIiCJxQpSTYkfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=zdocZJTk;
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234F7606A335;
	Sun, 20 Dec 2026 19:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 234F7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=zdocZJTk
Received: from email.seznam.cz
	by smtpc-mxd-64cc55b57b-lzmf6
	(smtpc-mxd-64cc55b57b-lzmf6 [2a02:598:96:8a00::1200:711])
	id 26361939d8c2ab9326b89721;
	Sun, 20 Dec 2026 20:00:43 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797793243; bh=rKoK2eWqi2kLQiGlc8tI3hIYb2qCKQXx0t49Qe6UMwo=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=zdocZJTkkqfb8npu7BzVp3ZBX9gcDhhcS1eYKOHJ7ig20Hdx7zNDt1IM6zTCtKGlJ
	 /0EFaglYswTVwq4pJJQWBjXP5bVFe01yo0V7d2QiVu4muhrEwe8qKv7RxHi7QWunjf
	 rdWxo6lSD7t6MyXZKg05gEH4igeV1N0Sf+Dno7oW6XdzxEhmumalxS2YYOhcux5Nvg
	 RrKA7wNL1u/8ZBunQz0gVInLSEw116pnNzVbmZaoe20eG1GijFxyTH3C49uQAvlvmH
	 DYvbyBm/9RSVGOSTK5lGi56bHdd7N0bpiNH7UQK3IROHS1ll/nBoz3y14bo7OH9/Ip
	 VQpwvx0jdPZiA==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-k67kg (szn-email-smtpd/2.1.9) with ESMTPSA
	id 36c68453-c578-42da-b34c-7c198830f2a6;
	Sun, 20 Dec 2026 20:00:42 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Tomas Paukrt <tomaspaukrt@email.cz>,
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
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 6/7] crypto: mxs-dcp - Keep the state of a hash in the request
Date: Sun, 20 Dec 2026 20:00:04 +0100
Message-ID: <20261220190011.313877-7-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220190011.313877-1-tomaspaukrt@email.cz>
References: <20261220190011.313877-1-tomaspaukrt@email.cz>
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
mixed up, which gives wrong digests as soon as two requests are hashed
at the same time. Moreover, update() takes a mutex even in atomic
context, and export() and import() copy the contexts of the request and
of the transform instead of the state of the hash, so neither the hmac
template nor the fallback can use them.

Enable the context switching of the hardware, which restores the context
of a channel from memory before each transfer and saves it to memory
after the transfer, and keep the state of a hash in the request. The
state is loaded to the context before each transfer and stored back
after it. The core takes care of partial blocks, and the state is
exported in the format of the generic implementation, so that the hmac
template and the software fallback can use it. This follows the
conversion of the aspeed-hace driver.

Process the hash requests like the AES requests, without a kernel
thread. The hardware cannot hash an empty message and keeps the bit
count of a message in 32 bits, so empty messages and messages of 512 MB
or more are passed to the software fallback, which takes over the state
of the hash.

As the core modifies the hash algorithms with
CRYPTO_AHASH_ALG_BLOCK_ONLY when registering them, copies of them are
registered for the device. They are registered with
CRYPTO_ALG_DUP_FIRST, so the core uses its own copies, which stay valid
until their last user is gone.

Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
---
 drivers/crypto/mxs-dcp.c | 648 +++++++++++++++++----------------------
 1 file changed, 286 insertions(+), 362 deletions(-)

diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index a3bdafd6f3bb..337e62aa4d7c 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -10,13 +10,13 @@
 #include <linux/io.h>
 #include <linux/iopoll.h>
 #include <linux/kernel.h>
-#include <linux/kthread.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/stmp_device.h>
 #include <linux/clk.h>
 #include <linux/timer.h>
+#include <linux/unaligned.h>
 #include <linux/workqueue.h>
 #include <soc/fsl/dcp.h>
 
@@ -36,20 +36,6 @@
 
 #define DCP_TIMEOUT_MS	1000
 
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
@@ -62,6 +48,19 @@ struct dcp_dma_desc {
 	uint32_t	status;
 };
 
+/*
+ * Context of a channel, which the hardware restores from memory before and
+ * saves to memory after each transfer. The words of the hash state are
+ * stored in reverse order, the length is the number of bytes hashed so far.
+ */
+struct dcp_context {
+	uint32_t	cipher[4];
+	struct_group(hash_state,
+		uint32_t	hash[8];
+		uint32_t	length;
+	);
+};
+
 /* Descriptor and payload of a transfer. */
 struct dcp_hw_slot {
 	struct dcp_dma_desc	desc;
@@ -71,10 +70,10 @@ struct dcp_hw_slot {
 /* Coherent aligned block for bounce buffering. */
 struct dcp_coherent_block {
 	uint8_t			aes_in_buf[DCP_NR_SLOTS][DCP_BUF_SZ];
-	uint8_t			sha_in_buf[DCP_BUF_SZ];
-	uint8_t			sha_out_buf[DCP_SHA_PAY_SZ];
+	uint8_t			sha_in_buf[DCP_NR_SLOTS][DCP_BUF_SZ];
 
-	struct dcp_dma_desc	desc[DCP_MAX_CHANS];
+	/* The contexts of the channels are stored in reverse order. */
+	struct dcp_context	context[DCP_MAX_CHANS];
 
 	struct dcp_hw_slot	hw[DCP_MAX_CHANS][DCP_NR_SLOTS];
 };
@@ -96,6 +95,10 @@ struct dcp;
 struct dcp_chan_ops {
 	/* Prepare the next chunk of the request in the slot. */
 	void (*prepare)(struct dcp *sdcp, struct dcp_slot *slot);
+	/* Optional, called right before the hardware starts the slot. */
+	void (*load)(struct dcp *sdcp, struct dcp_slot *slot);
+	/* Optional, called right after the hardware finished the slot. */
+	void (*save)(struct dcp *sdcp, struct dcp_slot *slot);
 	/* Process the result, return the result of the request if last. */
 	int (*finish)(struct dcp *sdcp, struct dcp_slot *slot);
 };
@@ -137,9 +140,13 @@ struct dcp {
 	int				irq[2];
 	struct work_struct		done_work;
 
-	struct completion		completion[DCP_MAX_CHANS];
-	struct task_struct		*thread[DCP_MAX_CHANS];
-	struct crypto_queue		queue[DCP_MAX_CHANS];
+	/*
+	 * The core modifies the hash algorithms when registering them. It
+	 * uses its own copies, which can outlive the device.
+	 */
+	struct ahash_alg		sha1_alg;
+	struct ahash_alg		sha256_alg;
+
 	struct clk			*dcp_clk;
 };
 
@@ -149,15 +156,6 @@ enum dcp_chan {
 };
 
 struct dcp_async_ctx {
-	/* Common context */
-	enum dcp_chan	chan;
-	uint32_t	fill;
-
-	/* SHA Hash-specific context */
-	struct mutex			mutex;
-	uint32_t			alg;
-	unsigned int			hot:1;
-
 	/* Crypto-specific context */
 	struct crypto_skcipher		*fallback;
 	unsigned int			key_len;
@@ -175,13 +173,12 @@ struct dcp_aes_req_ctx {
 };
 
 struct dcp_sha_req_ctx {
-	unsigned int	init:1;
-	unsigned int	fini:1;
-};
-
-struct dcp_export_state {
-	struct dcp_sha_req_ctx req_ctx;
-	struct dcp_async_ctx async_ctx;
+	uint32_t		state[SHA256_DIGEST_SIZE / 4];
+	uint64_t		count;
+	unsigned int		nbytes;
+	unsigned int		prepared;
+	bool			fini;
+	struct scatter_walk	walk;
 };
 
 /* Requests to complete after the lock has been released. */
@@ -205,6 +202,7 @@ static struct dcp *global_sdcp;
 #define MXS_DCP_CTRL				0x00
 #define MXS_DCP_CTRL_GATHER_RESIDUAL_WRITES	(1 << 23)
 #define MXS_DCP_CTRL_ENABLE_CONTEXT_CACHING	(1 << 22)
+#define MXS_DCP_CTRL_ENABLE_CONTEXT_SWITCHING	(1 << 21)
 
 #define MXS_DCP_STAT				0x10
 #define MXS_DCP_STAT_CLR			0x18
@@ -267,55 +265,26 @@ static void dcp_done_complete(struct dcp_done *done)
 		crypto_request_complete(done->r[i].req, done->r[i].err);
 }
 
+static struct dcp_context *dcp_chan_context(struct dcp *sdcp, int chan)
+{
+	return &sdcp->coh->context[DCP_MAX_CHANS - 1 - chan];
+}
+
 /* DMA address of a member of the coherent block. */
 static dma_addr_t dcp_phys(struct dcp *sdcp, void *p)
 {
 	return sdcp->coh_phys + ((uint8_t *)p - (uint8_t *)sdcp->coh);
 }
 
-static int mxs_dcp_start_dma(struct dcp_async_ctx *actx)
-{
-	struct dcp *sdcp = global_sdcp;
-	const int chan = actx->chan;
-	uint32_t stat;
-	unsigned long ret;
-	struct dcp_dma_desc *desc = &sdcp->coh->desc[actx->chan];
-
-	reinit_completion(&sdcp->completion[chan]);
-
-	/* Clear status register. */
-	writel(0xffffffff, sdcp->base + MXS_DCP_CH_N_STAT_CLR(chan));
-
-	/* Load the DMA descriptor. */
-	writel(dcp_phys(sdcp, desc), sdcp->base + MXS_DCP_CH_N_CMDPTR(chan));
-
-	/* Increment the semaphore to start the DMA transfer. */
-	writel(1, sdcp->base + MXS_DCP_CH_N_SEMA(chan));
-
-	ret = wait_for_completion_timeout(&sdcp->completion[chan],
-					  msecs_to_jiffies(1000));
-	if (!ret) {
-		dev_err(sdcp->dev, "Channel %i timeout (DCP_STAT=0x%08x)\n",
-			chan, readl(sdcp->base + MXS_DCP_STAT));
-		return -ETIMEDOUT;
-	}
-
-	stat = readl(sdcp->base + MXS_DCP_CH_N_STAT(chan));
-	if (stat & 0xff) {
-		dev_err(sdcp->dev, "Channel %i error (CH_STAT=0x%08x)\n",
-			chan, stat);
-		return -EINVAL;
-	}
-
-	return 0;
-}
-
 /* Start the first prepared slot, called with the lock held. */
 static void dcp_chan_start(struct dcp *sdcp, int chan)
 {
 	struct dcp_channel *ch = &sdcp->chan[chan];
 	struct dcp_slot *slot = &ch->slot[ch->first];
 
+	if (ch->ops->load)
+		ch->ops->load(sdcp, slot);
+
 	/* Load the DMA descriptor. */
 	writel(dcp_phys(sdcp, &slot->hw->desc),
 	       sdcp->base + MXS_DCP_CH_N_CMDPTR(chan));
@@ -410,6 +379,9 @@ static void dcp_chan_done(struct dcp *sdcp, int chan, struct dcp_done *done)
 	ch->first = (ch->first + 1) % DCP_NR_SLOTS;
 	ch->count--;
 
+	if (ch->ops->save)
+		ch->ops->save(sdcp, slot);
+
 	/* Keep the hardware busy while the result is processed. */
 	if (ch->count)
 		dcp_chan_start(sdcp, chan);
@@ -791,294 +763,269 @@ static int mxs_dcp_paes_init_tfm(struct crypto_skcipher *tfm)
 
 /*
  * Hashing (SHA1/SHA256)
+ *
+ * The state of the hash is kept in the request and loaded to the context of
+ * the channel before each transfer, so the hashes of several requests can be
+ * calculated at the same time and the state can be exported and imported.
+ * The core takes care of partial blocks, the hardware gets only whole blocks
+ * except for the last transfer.
  */
-static int mxs_dcp_run_sha(struct ahash_request *req)
+static unsigned int dcp_sha_words(struct ahash_request *req)
 {
-	struct dcp *sdcp = global_sdcp;
+	return crypto_ahash_digestsize(crypto_ahash_reqtfm(req)) / 4;
+}
 
-	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
-	struct dcp_async_ctx *actx = crypto_ahash_ctx(tfm);
+static void mxs_dcp_sha_prepare(struct dcp *sdcp, struct dcp_slot *slot)
+{
+	struct ahash_request *req = ahash_request_cast(slot->req);
 	struct dcp_sha_req_ctx *rctx = ahash_request_ctx(req);
-	struct dcp_dma_desc *desc = &sdcp->coh->desc[actx->chan];
+	struct dcp_dma_desc *desc = &slot->hw->desc;
+	unsigned int len;
+
+	if (!rctx->prepared && rctx->nbytes)
+		scatterwalk_start(&rctx->walk, req->src);
+
+	len = min_t(unsigned int, rctx->nbytes - rctx->prepared, DCP_BUF_SZ);
+	if (len)
+		memcpy_from_scatterwalk(slot->in_buf, &rctx->walk, len);
+
+	slot->init = !rctx->count && !rctx->prepared;
+	slot->len = len;
+	rctx->prepared += len;
+	slot->last = rctx->prepared == rctx->nbytes;
 
 	/* Fill in the DMA descriptor. */
 	desc->control0 = MXS_DCP_CONTROL0_DECR_SEMAPHORE |
 		    MXS_DCP_CONTROL0_INTERRUPT |
 		    MXS_DCP_CONTROL0_ENABLE_HASH;
-	if (rctx->init)
+	if (slot->init)
 		desc->control0 |= MXS_DCP_CONTROL0_HASH_INIT;
 
-	desc->control1 = actx->alg;
+	if (dcp_sha_words(req) == SHA1_DIGEST_SIZE / 4)
+		desc->control1 = MXS_DCP_CONTROL1_HASH_SELECT_SHA1;
+	else
+		desc->control1 = MXS_DCP_CONTROL1_HASH_SELECT_SHA256;
+
 	desc->next_cmd_addr = 0;
-	desc->source = dcp_phys(sdcp, sdcp->coh->sha_in_buf);
+	desc->source = dcp_phys(sdcp, slot->in_buf);
 	desc->destination = 0;
-	desc->size = actx->fill;
+	desc->size = len;
 	desc->payload = 0;
 	desc->status = 0;
 
-	/*
-	 * Align driver with hw behavior when generating null hashes
-	 */
-	if (rctx->init && rctx->fini && desc->size == 0) {
-		struct hash_alg_common *halg = crypto_hash_alg_common(tfm);
-		const uint8_t *sha_buf =
-			(actx->alg == MXS_DCP_CONTROL1_HASH_SELECT_SHA1) ?
-			sha1_null_hash : sha256_null_hash;
-		memcpy(sdcp->coh->sha_out_buf, sha_buf, halg->digestsize);
-		return 0;
-	}
-
 	/* Set HASH_TERM bit for last transfer block. */
-	if (rctx->fini) {
+	if (slot->last && rctx->fini) {
 		desc->control0 |= MXS_DCP_CONTROL0_HASH_TERM;
-		desc->payload = dcp_phys(sdcp, sdcp->coh->sha_out_buf);
+		desc->payload = dcp_phys(sdcp, slot->hw->payload);
 	}
-
-	return mxs_dcp_start_dma(actx);
 }
 
-static int dcp_sha_req_to_buf(struct crypto_async_request *arq)
+/*
+ * The context is in uncached memory, so it is copied at once to and from a
+ * temporary buffer.
+ */
+static void mxs_dcp_sha_load(struct dcp *sdcp, struct dcp_slot *slot)
 {
-	struct dcp *sdcp = global_sdcp;
-
-	struct ahash_request *req = ahash_request_cast(arq);
-	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
-	struct dcp_async_ctx *actx = crypto_ahash_ctx(tfm);
+	struct ahash_request *req = ahash_request_cast(slot->req);
 	struct dcp_sha_req_ctx *rctx = ahash_request_ctx(req);
-	struct hash_alg_common *halg = crypto_hash_alg_common(tfm);
+	struct dcp_context *ctx = dcp_chan_context(sdcp, DCP_CHAN_HASH_SHA);
+	unsigned int i, n = dcp_sha_words(req);
+	uint32_t hash[ARRAY_SIZE(ctx->hash) + 1];
 
-	uint8_t *in_buf = sdcp->coh->sha_in_buf;
+	if (slot->init)
+		return;
+
+	for (i = 0; i < ARRAY_SIZE(ctx->hash); i++)
+		hash[i] = i < n ? rctx->state[n - 1 - i] : 0;
+	hash[i] = rctx->count;
+	memcpy(&ctx->hash_state, hash, sizeof(ctx->hash_state));
+}
+
+static void mxs_dcp_sha_save(struct dcp *sdcp, struct dcp_slot *slot)
+{
+	struct ahash_request *req = ahash_request_cast(slot->req);
+	struct dcp_sha_req_ctx *rctx = ahash_request_ctx(req);
+	struct dcp_context *ctx = dcp_chan_context(sdcp, DCP_CHAN_HASH_SHA);
+	unsigned int i, n = dcp_sha_words(req);
+	uint32_t hash[ARRAY_SIZE(ctx->hash)];
+
+	if (slot->last && rctx->fini)
+		return;
+
+	memcpy(hash, ctx->hash, sizeof(hash));
+	for (i = 0; i < n; i++)
+		rctx->state[i] = hash[n - 1 - i];
+	rctx->count += slot->len;
+}
+
+static int mxs_dcp_sha_finish(struct dcp *sdcp, struct dcp_slot *slot)
+{
+	struct ahash_request *req = ahash_request_cast(slot->req);
+	struct dcp_sha_req_ctx *rctx = ahash_request_ctx(req);
+	unsigned int i, ds = crypto_ahash_digestsize(crypto_ahash_reqtfm(req));
 	uint8_t digest[SHA256_DIGEST_SIZE];
 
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
-		memcpy(digest, sdcp->coh->sha_out_buf, halg->digestsize);
-		for (i = 0; i < halg->digestsize; i++)
-			req->result[i] = digest[halg->digestsize - i - 1];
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
-		spin_lock_bh(&sdcp->lock);
-		backlog = crypto_get_backlog(&sdcp->queue[chan]);
-		arq = crypto_dequeue_request(&sdcp->queue[chan]);
-		spin_unlock_bh(&sdcp->lock);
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
+	if (!slot->last)
 		return 0;
 
-	mutex_lock(&actx->mutex);
+	/* Return the number of bytes left for the core. */
+	if (!rctx->fini)
+		return req->nbytes - rctx->nbytes;
 
-	rctx->fini = fini;
+	/* For some reason the result is flipped */
+	memcpy(digest, slot->hw->payload, ds);
+	for (i = 0; i < ds; i++)
+		req->result[i] = digest[ds - i - 1];
 
-	if (!actx->hot) {
-		actx->hot = 1;
-		rctx->init = 1;
-	}
-
-	spin_lock_bh(&sdcp->lock);
-	ret = crypto_enqueue_request(&sdcp->queue[actx->chan], &req->base);
-	spin_unlock_bh(&sdcp->lock);
-
-	wake_up_process(sdcp->thread[actx->chan]);
-	mutex_unlock(&actx->mutex);
-
-	return ret;
+	return 0;
 }
 
-static int dcp_sha_update(struct ahash_request *req)
+static const struct dcp_chan_ops mxs_dcp_sha_ops = {
+	.prepare	= mxs_dcp_sha_prepare,
+	.load		= mxs_dcp_sha_load,
+	.save		= mxs_dcp_sha_save,
+	.finish		= mxs_dcp_sha_finish,
+};
+
+/*
+ * The state is exported in the format of the generic implementation, so that
+ * it can be imported by the fallback.
+ */
+static unsigned int dcp_sha_count_offset(struct ahash_request *req)
 {
-	return dcp_sha_update_fx(req, 0);
+	if (dcp_sha_words(req) == SHA1_DIGEST_SIZE / 4)
+		return offsetof(struct sha1_ctx, bytecount);
+
+	return offsetof(struct __sha256_ctx, bytecount);
 }
 
-static int dcp_sha_final(struct ahash_request *req)
+static int dcp_sha_export(struct ahash_request *req, void *out)
 {
-	ahash_request_set_crypt(req, NULL, req->result, 0);
-	req->nbytes = 0;
-	return dcp_sha_update_fx(req, 1);
-}
+	struct dcp_sha_req_ctx *rctx = ahash_request_ctx(req);
+	unsigned int off = dcp_sha_count_offset(req);
 
-static int dcp_sha_finup(struct ahash_request *req)
-{
-	return dcp_sha_update_fx(req, 1);
-}
+	memset(out, 0, off);
+	memcpy(out, rctx->state, dcp_sha_words(req) * 4);
+	put_unaligned(rctx->count, (u64 *)(out + off));
 
-static int dcp_sha_digest(struct ahash_request *req)
-{
-	int ret;
-
-	ret = dcp_sha_init(req);
-	if (ret)
-		return ret;
-
-	return dcp_sha_finup(req);
+	return 0;
 }
 
 static int dcp_sha_import(struct ahash_request *req, const void *in)
 {
 	struct dcp_sha_req_ctx *rctx = ahash_request_ctx(req);
-	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
-	struct dcp_async_ctx *actx = crypto_ahash_ctx(tfm);
-	const struct dcp_export_state *export = in;
 
-	memset(rctx, 0, sizeof(struct dcp_sha_req_ctx));
-	memset(actx, 0, sizeof(struct dcp_async_ctx));
-	memcpy(rctx, &export->req_ctx, sizeof(struct dcp_sha_req_ctx));
-	memcpy(actx, &export->async_ctx, sizeof(struct dcp_async_ctx));
+	memcpy(rctx->state, in, dcp_sha_words(req) * 4);
+	rctx->count = get_unaligned((const u64 *)(in +
+						 dcp_sha_count_offset(req)));
 
 	return 0;
 }
 
-static int dcp_sha_export(struct ahash_request *req, void *out)
+/* Process the request by the software fallback of the core. */
+static noinline int dcp_sha_fallback(struct ahash_request *req,
+				     unsigned int nbytes, bool fini)
 {
-	struct dcp_sha_req_ctx *rctx_state = ahash_request_ctx(req);
-	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
-	struct dcp_async_ctx *actx_state = crypto_ahash_ctx(tfm);
-	struct dcp_export_state *export = out;
+	HASH_FBREQ_ON_STACK(fbreq, req);
+	/* The state of SHA-1 is smaller. */
+	u8 state[offsetof(struct __sha256_ctx, buf)];
+	int ret;
 
-	memcpy(&export->req_ctx, rctx_state, sizeof(struct dcp_sha_req_ctx));
-	memcpy(&export->async_ctx, actx_state, sizeof(struct dcp_async_ctx));
+	BUILD_BUG_ON(offsetof(struct sha1_ctx, buf) > sizeof(state));
+
+	ahash_request_set_crypt(fbreq, req->src, req->result, nbytes);
+
+	ret = dcp_sha_export(req, state) ?:
+	      crypto_ahash_import_core(fbreq, state);
+
+	if (fini)
+		ret = ret ?: crypto_ahash_finup(fbreq);
+	else
+		ret = ret ?: crypto_ahash_update(fbreq) ?:
+			     crypto_ahash_export_core(fbreq, state) ?:
+			     dcp_sha_import(req, state);
+
+	HASH_REQUEST_ZERO(fbreq);
+	memzero_explicit(state, sizeof(state));
+
+	/* Return the number of bytes left for the core. */
+	if (!ret && !fini)
+		ret = req->nbytes - nbytes;
+
+	return ret;
+}
+
+static int dcp_sha_enqueue(struct ahash_request *req, unsigned int nbytes,
+			   bool fini)
+{
+	struct dcp_sha_req_ctx *rctx = ahash_request_ctx(req);
+
+	/*
+	 * The hardware pads the message with its length in bits, which it
+	 * keeps in 32 bits only.
+	 */
+	if (unlikely(rctx->count + nbytes > U32_MAX / 8))
+		return dcp_sha_fallback(req, nbytes, fini);
+
+	rctx->nbytes = nbytes;
+	rctx->prepared = 0;
+	rctx->fini = fini;
+
+	return dcp_enqueue(global_sdcp, DCP_CHAN_HASH_SHA, &req->base);
+}
+
+static int dcp_sha_init(struct ahash_request *req)
+{
+	struct dcp_sha_req_ctx *rctx = ahash_request_ctx(req);
+
+	if (dcp_sha_words(req) == SHA1_DIGEST_SIZE / 4) {
+		rctx->state[0] = SHA1_H0;
+		rctx->state[1] = SHA1_H1;
+		rctx->state[2] = SHA1_H2;
+		rctx->state[3] = SHA1_H3;
+		rctx->state[4] = SHA1_H4;
+	} else {
+		rctx->state[0] = SHA256_H0;
+		rctx->state[1] = SHA256_H1;
+		rctx->state[2] = SHA256_H2;
+		rctx->state[3] = SHA256_H3;
+		rctx->state[4] = SHA256_H4;
+		rctx->state[5] = SHA256_H5;
+		rctx->state[6] = SHA256_H6;
+		rctx->state[7] = SHA256_H7;
+	}
+	rctx->count = 0;
 
 	return 0;
 }
 
-static int dcp_sha_cra_init(struct crypto_tfm *tfm)
+static int dcp_sha_update(struct ahash_request *req)
 {
-	crypto_ahash_set_reqsize(__crypto_ahash_cast(tfm),
-				 sizeof(struct dcp_sha_req_ctx));
-	return 0;
+	unsigned int bs = crypto_ahash_blocksize(crypto_ahash_reqtfm(req));
+
+	return dcp_sha_enqueue(req, round_down(req->nbytes, bs), false);
 }
 
-static void dcp_sha_cra_exit(struct crypto_tfm *tfm)
+static int dcp_sha_finup(struct ahash_request *req)
 {
+	struct dcp_sha_req_ctx *rctx = ahash_request_ctx(req);
+
+	if (!req->result)
+		return -EINVAL;
+
+	/*
+	 * The hardware cannot hash an empty message, it can only finish a
+	 * hash without any more data.
+	 */
+	if (!rctx->count && !req->nbytes)
+		return dcp_sha_fallback(req, 0, true);
+
+	return dcp_sha_enqueue(req, req->nbytes, true);
+}
+
+static int dcp_sha_digest(struct ahash_request *req)
+{
+	return dcp_sha_init(req) ?: dcp_sha_finup(req);
 }
 
 /* AES 128 ECB and AES 128 CBC */
@@ -1157,53 +1104,51 @@ static struct skcipher_alg dcp_aes_algs[] = {
 };
 
 /* SHA1 */
-static struct ahash_alg dcp_sha1_alg = {
+static const struct ahash_alg dcp_sha1_alg = {
 	.init	= dcp_sha_init,
 	.update	= dcp_sha_update,
-	.final	= dcp_sha_final,
 	.finup	= dcp_sha_finup,
 	.digest	= dcp_sha_digest,
 	.import = dcp_sha_import,
 	.export = dcp_sha_export,
 	.halg	= {
 		.digestsize	= SHA1_DIGEST_SIZE,
-		.statesize	= sizeof(struct dcp_export_state),
+		.statesize	= offsetof(struct sha1_ctx, buf),
 		.base		= {
 			.cra_name		= "sha1",
 			.cra_driver_name	= "sha1-dcp",
 			.cra_priority		= 400,
-			.cra_flags		= CRYPTO_ALG_ASYNC,
+			.cra_flags		= CRYPTO_ALG_ASYNC |
+						  CRYPTO_ALG_DUP_FIRST |
+						  CRYPTO_AHASH_ALG_BLOCK_ONLY,
 			.cra_blocksize		= SHA1_BLOCK_SIZE,
-			.cra_ctxsize		= sizeof(struct dcp_async_ctx),
+			.cra_reqsize		= sizeof(struct dcp_sha_req_ctx),
 			.cra_module		= THIS_MODULE,
-			.cra_init		= dcp_sha_cra_init,
-			.cra_exit		= dcp_sha_cra_exit,
 		},
 	},
 };
 
 /* SHA256 */
-static struct ahash_alg dcp_sha256_alg = {
+static const struct ahash_alg dcp_sha256_alg = {
 	.init	= dcp_sha_init,
 	.update	= dcp_sha_update,
-	.final	= dcp_sha_final,
 	.finup	= dcp_sha_finup,
 	.digest	= dcp_sha_digest,
 	.import = dcp_sha_import,
 	.export = dcp_sha_export,
 	.halg	= {
 		.digestsize	= SHA256_DIGEST_SIZE,
-		.statesize	= sizeof(struct dcp_export_state),
+		.statesize	= offsetof(struct __sha256_ctx, buf),
 		.base		= {
 			.cra_name		= "sha256",
 			.cra_driver_name	= "sha256-dcp",
 			.cra_priority		= 400,
-			.cra_flags		= CRYPTO_ALG_ASYNC,
+			.cra_flags		= CRYPTO_ALG_ASYNC |
+						  CRYPTO_ALG_DUP_FIRST |
+						  CRYPTO_AHASH_ALG_BLOCK_ONLY,
 			.cra_blocksize		= SHA256_BLOCK_SIZE,
-			.cra_ctxsize		= sizeof(struct dcp_async_ctx),
+			.cra_reqsize		= sizeof(struct dcp_sha_req_ctx),
 			.cra_module		= THIS_MODULE,
-			.cra_init		= dcp_sha_cra_init,
-			.cra_exit		= dcp_sha_cra_exit,
 		},
 	},
 };
@@ -1213,7 +1158,6 @@ static irqreturn_t mxs_dcp_irq(int irq, void *context)
 	struct dcp *sdcp = context;
 	unsigned long flags;
 	uint32_t stat;
-	int i;
 
 	/*
 	 * The status is shared by both interrupt lines, a finished transfer
@@ -1235,11 +1179,6 @@ static irqreturn_t mxs_dcp_irq(int irq, void *context)
 	if (!stat)
 		return IRQ_NONE;
 
-	/* Complete the DMA requests that finished. */
-	for (i = 0; i < DCP_MAX_CHANS; i++)
-		if (stat & (1 << i))
-			complete(&sdcp->completion[i]);
-
 	/* Let the BH work process the finished transfers. */
 	queue_work(system_bh_wq, &sdcp->done_work);
 
@@ -1330,9 +1269,13 @@ static void mxs_dcp_init_chan(struct dcp *sdcp, int chan,
 	for (i = 0; i < DCP_NR_SLOTS; i++) {
 		slot = &ch->slot[i];
 		slot->hw = &sdcp->coh->hw[chan][i];
-		slot->in_buf = sdcp->coh->aes_in_buf[i];
-		slot->out_buf = sdcp->aes_out_buf + i * DCP_BUF_SZ;
-		slot->out_phys = sdcp->aes_out_phys + i * DCP_BUF_SZ;
+		if (chan == DCP_CHAN_HASH_SHA) {
+			slot->in_buf = sdcp->coh->sha_in_buf[i];
+		} else {
+			slot->in_buf = sdcp->coh->aes_in_buf[i];
+			slot->out_buf = sdcp->aes_out_buf + i * DCP_BUF_SZ;
+			slot->out_phys = sdcp->aes_out_phys + i * DCP_BUF_SZ;
+		}
 	}
 }
 
@@ -1371,11 +1314,6 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 	sdcp->irq[0] = dcp_vmi_irq;
 	sdcp->irq[1] = dcp_irq;
 
-	for (i = 0; i < DCP_MAX_CHANS; i++) {
-		init_completion(&sdcp->completion[i]);
-		crypto_init_queue(&sdcp->queue[i], 50);
-	}
-
 	/* Allocate coherent helper block. */
 	sdcp->coh = dmam_alloc_coherent(dev, sizeof(*sdcp->coh),
 					&sdcp->coh_phys, GFP_KERNEL);
@@ -1393,6 +1331,7 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	mxs_dcp_init_chan(sdcp, DCP_CHAN_HASH_SHA, &mxs_dcp_sha_ops);
 	mxs_dcp_init_chan(sdcp, DCP_CHAN_CRYPTO, &mxs_dcp_aes_ops);
 
 	/* DCP clock is optional, only used on some SOCs */
@@ -1407,23 +1346,20 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	/* Initialize control register. */
+	/*
+	 * Initialize control register. The hardware has to save and restore
+	 * the contexts of the channels in memory, so that the state of the
+	 * hash can be saved and restored by the driver.
+	 */
 	writel(MXS_DCP_CTRL_GATHER_RESIDUAL_WRITES |
-	       MXS_DCP_CTRL_ENABLE_CONTEXT_CACHING | 0xf,
+	       MXS_DCP_CTRL_ENABLE_CONTEXT_SWITCHING | 0xf,
 	       sdcp->base + MXS_DCP_CTRL);
 
 	/* Enable all DCP DMA channels. */
 	writel(MXS_DCP_CHANNELCTRL_ENABLE_CHANNEL_MASK,
 	       sdcp->base + MXS_DCP_CHANNELCTRL);
 
-	/*
-	 * We do not enable context switching. Give the context buffer a
-	 * pointer to an illegal address so if context switching is
-	 * inadvertantly enabled, the DCP will return an error instead of
-	 * trashing good memory. The DCP DMA cannot access ROM, so any ROM
-	 * address will do.
-	 */
-	writel(0xffff0000, sdcp->base + MXS_DCP_CONTEXT);
+	writel(dcp_phys(sdcp, sdcp->coh->context), sdcp->base + MXS_DCP_CONTEXT);
 	for (i = 0; i < DCP_MAX_CHANS; i++)
 		writel(0xffffffff, sdcp->base + MXS_DCP_CH_N_STAT_CLR(i));
 	writel(0xffffffff, sdcp->base + MXS_DCP_STAT_CLR);
@@ -1443,15 +1379,6 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, sdcp);
 
-	/* Create the SHA handler thread. */
-	sdcp->thread[DCP_CHAN_HASH_SHA] = kthread_run(dcp_chan_thread_sha,
-						      NULL, "mxs_dcp_chan/sha");
-	if (IS_ERR(sdcp->thread[DCP_CHAN_HASH_SHA])) {
-		dev_err(dev, "Error starting SHA thread!\n");
-		ret = PTR_ERR(sdcp->thread[DCP_CHAN_HASH_SHA]);
-		goto err_clear_global;
-	}
-
 	/* Register the various crypto algorithms. */
 	sdcp->caps = readl(sdcp->base + MXS_DCP_CAPABILITY1);
 
@@ -1467,12 +1394,13 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 		if (ret) {
 			/* Failed to register algorithm. */
 			dev_err(dev, "Failed to register AES crypto!\n");
-			goto err_destroy_sha_thread;
+			goto err_clear_global;
 		}
 	}
 
 	if (sdcp->caps & MXS_DCP_CAPABILITY1_SHA1) {
-		ret = crypto_register_ahash(&dcp_sha1_alg);
+		sdcp->sha1_alg = dcp_sha1_alg;
+		ret = crypto_register_ahash(&sdcp->sha1_alg);
 		if (ret) {
 			dev_err(dev, "Failed to register %s hash!\n",
 				dcp_sha1_alg.halg.base.cra_name);
@@ -1481,7 +1409,8 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 	}
 
 	if (sdcp->caps & MXS_DCP_CAPABILITY1_SHA256) {
-		ret = crypto_register_ahash(&dcp_sha256_alg);
+		sdcp->sha256_alg = dcp_sha256_alg;
+		ret = crypto_register_ahash(&sdcp->sha256_alg);
 		if (ret) {
 			dev_err(dev, "Failed to register %s hash!\n",
 				dcp_sha256_alg.halg.base.cra_name);
@@ -1493,15 +1422,12 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 
 err_unregister_sha1:
 	if (sdcp->caps & MXS_DCP_CAPABILITY1_SHA1)
-		crypto_unregister_ahash(&dcp_sha1_alg);
+		crypto_unregister_ahash(&sdcp->sha1_alg);
 
 err_unregister_aes:
 	if (sdcp->caps & MXS_DCP_CAPABILITY1_AES128)
 		crypto_unregister_skciphers(dcp_aes_algs, ARRAY_SIZE(dcp_aes_algs));
 
-err_destroy_sha_thread:
-	kthread_stop(sdcp->thread[DCP_CHAN_HASH_SHA]);
-
 err_clear_global:
 	mxs_dcp_quiesce(sdcp);
 	global_sdcp = NULL;
@@ -1514,16 +1440,14 @@ static void mxs_dcp_remove(struct platform_device *pdev)
 	struct dcp *sdcp = platform_get_drvdata(pdev);
 
 	if (sdcp->caps & MXS_DCP_CAPABILITY1_SHA256)
-		crypto_unregister_ahash(&dcp_sha256_alg);
+		crypto_unregister_ahash(&sdcp->sha256_alg);
 
 	if (sdcp->caps & MXS_DCP_CAPABILITY1_SHA1)
-		crypto_unregister_ahash(&dcp_sha1_alg);
+		crypto_unregister_ahash(&sdcp->sha1_alg);
 
 	if (sdcp->caps & MXS_DCP_CAPABILITY1_AES128)
 		crypto_unregister_skciphers(dcp_aes_algs, ARRAY_SIZE(dcp_aes_algs));
 
-	kthread_stop(sdcp->thread[DCP_CHAN_HASH_SHA]);
-
 	mxs_dcp_quiesce(sdcp);
 
 	platform_set_drvdata(pdev, NULL);
-- 
2.43.0

