Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.78.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798203196;
	b=mB2YFG4suuLYAHIylxrdxVctb2qjf676tg1fWe37/7sf+Uolo+NHVKfhQMmBPiIQKGM7
	 7FVMDbB4geLAzpr+OjfdxKlb+Zzz8pFqO3JANFexms00Vvjo+FRclBqARSLf8icV9ueQY
	 NuFkQoAvoLGOUnRC20ygQ63mQVUmA/7UTkCH1v7rNx9sBtrnbM1x2fpThO/a6UiSpMFhc
	 dcImrMOlMSjMM2rDgkFDwPDOhm+3eWNBY/xQBR49S/0M1zKuaGZsBx6teAZU9TeViG2Em
	 oG7w5Cpe/t2+ci/TrRhrviZcFmLop/BNroYDRjG7kVI9GTQkBY/mxvHaN10jabeNZ7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798203196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4iS9VM4wfHEK1dnhBYOzLbz81M0z6GLKILIrO/4tzgg=;
	b=XcxlfCC4glyK2E+nHymLAPre+1nSd5KR+mucQpKVNxwcZH/uXYFQvSsXeniaFGDPxELw
	 8sehzdkw+2KLyhIpUDR2XjUzMpbXVYsOENTOHNvjDo3q07HRer/c3kDEazgl+ckMhrYxQ
	 8T5i4Zl21RtcoN2toSAaCOtHYmG+OpMPAVXxUGYRoUkwSblPe05s9/7H1Hg/QWKNGx4SV
	 TfTMDNh57McUFTrYTotRwW8QnC/mcPmSr61iYe+7OOi/m6paAKWMzKI9HS9sOSmPqYaE7
	 0KE/FmTt/GOaX3McrEDHKHU2YWHAYgEMaSihPTrwn5iblTGKmDo110b5xJE0unbOGCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=eWtSEnEN;
	arc=none smtp.remote-ip=77.75.78.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.78.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9087606A31F;
	Fri, 25 Dec 2026 12:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9087606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=eWtSEnEN
Received: from email.seznam.cz
	by smtpc-mxd-6bbcf5698-nhqn5
	(smtpc-mxd-6bbcf5698-nhqn5 [2a02:598:64:8a00::1000:a12])
	id 6a6e79fb949acb516ae0f7e3;
	Fri, 25 Dec 2026 13:52:35 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798203155; bh=4iS9VM4wfHEK1dnhBYOzLbz81M0z6GLKILIrO/4tzgg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=eWtSEnEN/QrcyfJLPcmxzfd2YHsqFcVEfFtPXsismaf8bLW5ngbAcVLcjqqIQq/2I
	 36WEmyk7Zk2JLFFEdilofNzdMPvPUBXufhcSrB1K8RkhRKMEkKR4TcUGuZ4DC9UYXm
	 HJiou96pA9erJ7c7N+sWSRmbuup3Ki2nUg4mGkBLW22/3hKaBSdNcaUBSk7kjFtYWY
	 QUqwMKQUoAtUHsL6mz8LUTzfSwq7Gnls0r5O1LZptKqW9m3ni4nw5+X5B2vWU46FiO
	 HJxsQ7y0SJMJldPUWEtqnSEkkOaZ59QqKn2q3TEkeYbI4fzgw6Taz5xQOxR4NZ1LRp
	 AEGksYH+Lr0HA==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-bx6cb (szn-email-smtpd/2.1.9) with ESMTPSA
	id a46d1988-ff7c-43fe-93af-d8b4308de078;
	Fri, 25 Dec 2026 13:52:27 +0100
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
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 6/6] crypto: mxs-dcp - Add a new implementation of the hashes
Date: Fri, 25 Dec 2026 13:48:37 +0100
Message-ID: <20261225124926.3025114-7-tomaspaukrt@email.cz>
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

The hashes have been removed, as they returned wrong digests for
concurrent requests. Add them again with the state of a hash kept in the
request.

Enable the context switching of the hardware, which restores the context
of a channel from memory before each transfer and saves it to memory
after the transfer, before it raises the interrupt. This costs about
0.3 us per transfer. The state of a hash is loaded to the context before
each transfer and stored back to the request after it, so the hashes of
several requests can be calculated at the same time. The core takes care
of partial blocks, and the state is exported in the format of the
generic implementation, so that the hmac template and the software
fallback can use it. This follows the conversion of the aspeed-hace
driver.

The address of the contexts is written before each transfer, as the
kernel that loads a hibernation image leaves its own address there.

The layout of the context is different on i.MX23, so the hashes are not
registered and the context switching stays disabled there. The hashes
have only been tested on i.MX6ULL.

The hash requests are processed like the AES requests, without a kernel
thread and without a mutex. The hardware cannot hash an empty message
and keeps the bit count of a message in 32 bits, so empty messages and
messages of 512 MB or more are passed to the software fallback, which
takes over the state of the hash.

The core needs a software fallback for each hash, so register a hash
only if its software implementation is enabled. The driver does not
select it, so that a kernel can be built without SHA-1, but the help
text mentions it. If a hash cannot be registered, the driver works
without it.

IPsec can calculate the HMAC in hardware as well, but it uses
hmac-sha256-lib by default, so hmac(sha256-dcp) has to be instantiated
by this name first. With one TCP stream over 100 Mbit/s Ethernet and
AES-128-CBC with HMAC-SHA256, i.MX6ULL then receives 69.9 instead of
53.0 Mbit/s and sends 32.7 instead of 29.2 Mbit/s.

Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
---
 drivers/crypto/Kconfig   |   5 +
 drivers/crypto/mxs-dcp.c | 450 +++++++++++++++++++++++++++++++++++++--
 2 files changed, 440 insertions(+), 15 deletions(-)

diff --git a/drivers/crypto/Kconfig b/drivers/crypto/Kconfig
index ffadde5f0e40..059936e40e89 100644
--- a/drivers/crypto/Kconfig
+++ b/drivers/crypto/Kconfig
@@ -470,10 +470,15 @@ config CRYPTO_DEV_MXS_DCP
 	select CRYPTO_ECB
 	select CRYPTO_AES
 	select CRYPTO_SKCIPHER
+	select CRYPTO_HASH
 	help
 	  The Freescale i.MX23/i.MX28 has SHA1/SHA256 and AES128 CBC/ECB
 	  co-processor on the die.
 
+	  The hashes are not supported on i.MX23 and need their software
+	  implementations (CRYPTO_SHA1 and CRYPTO_SHA256) to be enabled as
+	  well.
+
 	  To compile this driver as a module, choose M here: the module
 	  will be called mxs-dcp.
 
diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index c1f7842972a1..dc33cffa8477 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -16,15 +16,20 @@
 #include <linux/stmp_device.h>
 #include <linux/clk.h>
 #include <linux/timer.h>
+#include <linux/unaligned.h>
 #include <linux/workqueue.h>
 #include <soc/fsl/dcp.h>
 
 #include <crypto/aes.h>
+#include <crypto/sha1.h>
+#include <crypto/sha2.h>
+#include <crypto/internal/hash.h>
 #include <crypto/internal/skcipher.h>
 #include <crypto/scatterwalk.h>
 
 #define DCP_MAX_CHANS	4
 #define DCP_BUF_SZ	PAGE_SIZE
+#define DCP_SHA_PAY_SZ  64
 
 /* Number of transfers prepared in advance for each channel. */
 #define DCP_NR_SLOTS	2
@@ -43,15 +48,32 @@ struct dcp_dma_desc {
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
-	uint8_t			payload[2 * AES_KEYSIZE_128];
+	uint8_t			payload[DCP_SHA_PAY_SZ];
 };
 
 /* Coherent aligned block for bounce buffering. */
 struct dcp_coherent_block {
 	uint8_t			aes_in_buf[DCP_NR_SLOTS][DCP_BUF_SZ];
+	uint8_t			sha_in_buf[DCP_NR_SLOTS][DCP_BUF_SZ];
+
+	/* The contexts of the channels are stored in reverse order. */
+	struct dcp_context	context[DCP_MAX_CHANS];
 
 	struct dcp_hw_slot	hw[DCP_MAX_CHANS][DCP_NR_SLOTS];
 };
@@ -73,6 +95,10 @@ struct dcp;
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
@@ -120,6 +146,7 @@ struct dcp {
 };
 
 enum dcp_chan {
+	DCP_CHAN_HASH_SHA	= 0,
 	DCP_CHAN_CRYPTO		= 2,
 };
 
@@ -140,6 +167,15 @@ struct dcp_aes_req_ctx {
 	struct skcipher_request fallback_req;	// keep at the end
 };
 
+struct dcp_sha_req_ctx {
+	uint32_t		state[SHA256_DIGEST_SIZE / 4];
+	uint64_t		count;
+	unsigned int		nbytes;
+	unsigned int		prepared;
+	bool			fini;
+	struct scatter_walk	walk;
+};
+
 /* Requests to complete after the lock has been released. */
 #define DCP_MAX_DONE	(DCP_MAX_CHANS * (2 * DCP_NR_SLOTS + 1))
 
@@ -161,6 +197,7 @@ static struct dcp *global_sdcp;
 #define MXS_DCP_CTRL				0x00
 #define MXS_DCP_CTRL_GATHER_RESIDUAL_WRITES	(1 << 23)
 #define MXS_DCP_CTRL_ENABLE_CONTEXT_CACHING	(1 << 22)
+#define MXS_DCP_CTRL_ENABLE_CONTEXT_SWITCHING	(1 << 21)
 
 #define MXS_DCP_STAT				0x10
 #define MXS_DCP_STAT_CLR			0x18
@@ -175,6 +212,8 @@ static struct dcp *global_sdcp;
 #define MXS_DCP_CAPABILITY1_SHA1		(1 << 16)
 #define MXS_DCP_CAPABILITY1_AES128		(1 << 0)
 
+#define DCP_CAPS_SHA	(MXS_DCP_CAPABILITY1_SHA1 | MXS_DCP_CAPABILITY1_SHA256)
+
 #define MXS_DCP_CONTEXT				0x50
 
 #define MXS_DCP_CH_N_CMDPTR(n)			(0x100 + ((n) * 0x40))
@@ -223,6 +262,11 @@ static void dcp_done_complete(struct dcp_done *done)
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
@@ -235,6 +279,12 @@ static void dcp_chan_start(struct dcp *sdcp, int chan)
 	struct dcp_channel *ch = &sdcp->chan[chan];
 	struct dcp_slot *slot = &ch->slot[ch->first];
 
+	if (ch->ops->load)
+		ch->ops->load(sdcp, slot);
+
+	/* After hibernation, the address set by another kernel can be here. */
+	writel(dcp_phys(sdcp, sdcp->coh->context), sdcp->base + MXS_DCP_CONTEXT);
+
 	/* Load the DMA descriptor. */
 	writel(dcp_phys(sdcp, &slot->hw->desc),
 	       sdcp->base + MXS_DCP_CH_N_CMDPTR(chan));
@@ -334,6 +384,9 @@ static void dcp_chan_done(struct dcp *sdcp, int chan, struct dcp_done *done)
 	ch->first = (ch->first + 1) % DCP_NR_SLOTS;
 	ch->count--;
 
+	if (ch->ops->save)
+		ch->ops->save(sdcp, slot);
+
 	/* Keep the hardware busy while the result is processed. */
 	if (ch->count)
 		dcp_chan_start(sdcp, chan);
@@ -389,6 +442,7 @@ static int dcp_wait_idle(struct dcp *sdcp)
 
 static int dcp_init_hw(struct dcp *sdcp)
 {
+	uint32_t mode = MXS_DCP_CTRL_ENABLE_CONTEXT_CACHING;
 	int i, ret;
 
 	/* Restart the DCP block. */
@@ -396,23 +450,20 @@ static int dcp_init_hw(struct dcp *sdcp)
 	if (ret)
 		return ret;
 
-	/* Initialize control register. */
-	writel(MXS_DCP_CTRL_GATHER_RESIDUAL_WRITES |
-	       MXS_DCP_CTRL_ENABLE_CONTEXT_CACHING | 0xf,
+	/*
+	 * Initialize control register. For the hashes, the hardware has to save
+	 * and restore the contexts of the channels in memory, so that the state
+	 * of the hash can be saved and restored by the driver.
+	 */
+	if (sdcp->caps & DCP_CAPS_SHA)
+		mode = MXS_DCP_CTRL_ENABLE_CONTEXT_SWITCHING;
+	writel(MXS_DCP_CTRL_GATHER_RESIDUAL_WRITES | mode | 0xf,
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
 	for (i = 0; i < DCP_MAX_CHANS; i++)
 		writel(0xffffffff, sdcp->base + MXS_DCP_CH_N_STAT_CLR(i));
 	writel(0xffffffff, sdcp->base + MXS_DCP_STAT_CLR);
@@ -803,6 +854,276 @@ static int mxs_dcp_paes_init_tfm(struct crypto_skcipher *tfm)
 	return 0;
 }
 
+/*
+ * Hashing (SHA1/SHA256)
+ *
+ * The state of the hash is kept in the request and loaded to the context of
+ * the channel before each transfer, so the hashes of several requests can be
+ * calculated at the same time and the state can be exported and imported.
+ * The core takes care of partial blocks, the hardware gets only whole blocks
+ * except for the last transfer.
+ */
+static unsigned int dcp_sha_words(struct ahash_request *req)
+{
+	return crypto_ahash_digestsize(crypto_ahash_reqtfm(req)) / 4;
+}
+
+static void mxs_dcp_sha_prepare(struct dcp *sdcp, struct dcp_slot *slot)
+{
+	struct ahash_request *req = ahash_request_cast(slot->req);
+	struct dcp_sha_req_ctx *rctx = ahash_request_ctx(req);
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
+
+	/* Fill in the DMA descriptor. */
+	desc->control0 = MXS_DCP_CONTROL0_DECR_SEMAPHORE |
+		    MXS_DCP_CONTROL0_INTERRUPT |
+		    MXS_DCP_CONTROL0_ENABLE_HASH;
+	if (slot->init)
+		desc->control0 |= MXS_DCP_CONTROL0_HASH_INIT;
+
+	if (dcp_sha_words(req) == SHA1_DIGEST_SIZE / 4)
+		desc->control1 = MXS_DCP_CONTROL1_HASH_SELECT_SHA1;
+	else
+		desc->control1 = MXS_DCP_CONTROL1_HASH_SELECT_SHA256;
+
+	desc->next_cmd_addr = 0;
+	desc->source = dcp_phys(sdcp, slot->in_buf);
+	desc->destination = 0;
+	desc->size = len;
+	desc->payload = 0;
+	desc->status = 0;
+
+	/* Set HASH_TERM bit for last transfer block. */
+	if (slot->last && rctx->fini) {
+		desc->control0 |= MXS_DCP_CONTROL0_HASH_TERM;
+		desc->payload = dcp_phys(sdcp, slot->hw->payload);
+	}
+}
+
+/*
+ * The context is in uncached memory, so it is copied at once to and from a
+ * temporary buffer.
+ */
+static void mxs_dcp_sha_load(struct dcp *sdcp, struct dcp_slot *slot)
+{
+	struct ahash_request *req = ahash_request_cast(slot->req);
+	struct dcp_sha_req_ctx *rctx = ahash_request_ctx(req);
+	struct dcp_context *ctx = dcp_chan_context(sdcp, DCP_CHAN_HASH_SHA);
+	unsigned int i, n = dcp_sha_words(req);
+	uint32_t hash[ARRAY_SIZE(ctx->hash) + 1];
+
+	if (slot->init)
+		return;
+
+	for (i = 0; i < ARRAY_SIZE(ctx->hash); i++)
+		hash[i] = i < n ? rctx->state[n - 1 - i] : 0;
+	hash[i] = rctx->count;
+	memcpy(&ctx->hash_state, hash, sizeof(ctx->hash_state));
+	memzero_explicit(hash, sizeof(hash));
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
+	memzero_explicit(hash, sizeof(hash));
+}
+
+static int mxs_dcp_sha_finish(struct dcp *sdcp, struct dcp_slot *slot)
+{
+	struct ahash_request *req = ahash_request_cast(slot->req);
+	struct dcp_sha_req_ctx *rctx = ahash_request_ctx(req);
+	unsigned int i, ds = crypto_ahash_digestsize(crypto_ahash_reqtfm(req));
+	uint8_t digest[SHA256_DIGEST_SIZE];
+
+	if (!slot->last)
+		return 0;
+
+	/* Return the number of bytes left for the core. */
+	if (!rctx->fini)
+		return req->nbytes - rctx->nbytes;
+
+	/* For some reason the result is flipped */
+	memcpy(digest, slot->hw->payload, ds);
+	for (i = 0; i < ds; i++)
+		req->result[i] = digest[ds - i - 1];
+	memzero_explicit(digest, sizeof(digest));
+
+	return 0;
+}
+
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
+{
+	if (dcp_sha_words(req) == SHA1_DIGEST_SIZE / 4)
+		return offsetof(struct sha1_ctx, bytecount);
+
+	return offsetof(struct __sha256_ctx, bytecount);
+}
+
+static int dcp_sha_export(struct ahash_request *req, void *out)
+{
+	struct dcp_sha_req_ctx *rctx = ahash_request_ctx(req);
+	unsigned int off = dcp_sha_count_offset(req);
+
+	memset(out, 0, off);
+	memcpy(out, rctx->state, dcp_sha_words(req) * 4);
+	put_unaligned(rctx->count, (u64 *)(out + off));
+
+	return 0;
+}
+
+static int dcp_sha_import(struct ahash_request *req, const void *in)
+{
+	struct dcp_sha_req_ctx *rctx = ahash_request_ctx(req);
+
+	memcpy(rctx->state, in, dcp_sha_words(req) * 4);
+	rctx->count = get_unaligned((const u64 *)(in +
+						 dcp_sha_count_offset(req)));
+
+	return 0;
+}
+
+/* Process the request by the software fallback of the core. */
+static noinline int dcp_sha_fallback(struct ahash_request *req,
+				     unsigned int nbytes, bool fini)
+{
+	HASH_FBREQ_ON_STACK(fbreq, req);
+	/* The state of SHA-1 is smaller. */
+	u8 state[offsetof(struct __sha256_ctx, buf)];
+	int ret;
+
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
+
+	return 0;
+}
+
+static int dcp_sha_update(struct ahash_request *req)
+{
+	unsigned int bs = crypto_ahash_blocksize(crypto_ahash_reqtfm(req));
+
+	return dcp_sha_enqueue(req, round_down(req->nbytes, bs), false);
+}
+
+static int dcp_sha_finup(struct ahash_request *req)
+{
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
+}
+
 /* AES 128 ECB and AES 128 CBC */
 static struct skcipher_alg dcp_aes_algs[] = {
 	{
@@ -878,6 +1199,54 @@ static struct skcipher_alg dcp_aes_algs[] = {
 	},
 };
 
+/* SHA1 */
+static struct ahash_alg dcp_sha1_alg = {
+	.init	= dcp_sha_init,
+	.update	= dcp_sha_update,
+	.finup	= dcp_sha_finup,
+	.digest	= dcp_sha_digest,
+	.import = dcp_sha_import,
+	.export = dcp_sha_export,
+	.halg	= {
+		.digestsize	= SHA1_DIGEST_SIZE,
+		.statesize	= offsetof(struct sha1_ctx, buf),
+		.base		= {
+			.cra_name		= "sha1",
+			.cra_driver_name	= "sha1-dcp",
+			.cra_priority		= 400,
+			.cra_flags		= CRYPTO_ALG_ASYNC |
+						  CRYPTO_AHASH_ALG_BLOCK_ONLY,
+			.cra_blocksize		= SHA1_BLOCK_SIZE,
+			.cra_reqsize		= sizeof(struct dcp_sha_req_ctx),
+			.cra_module		= THIS_MODULE,
+		},
+	},
+};
+
+/* SHA256 */
+static struct ahash_alg dcp_sha256_alg = {
+	.init	= dcp_sha_init,
+	.update	= dcp_sha_update,
+	.finup	= dcp_sha_finup,
+	.digest	= dcp_sha_digest,
+	.import = dcp_sha_import,
+	.export = dcp_sha_export,
+	.halg	= {
+		.digestsize	= SHA256_DIGEST_SIZE,
+		.statesize	= offsetof(struct __sha256_ctx, buf),
+		.base		= {
+			.cra_name		= "sha256",
+			.cra_driver_name	= "sha256-dcp",
+			.cra_priority		= 400,
+			.cra_flags		= CRYPTO_ALG_ASYNC |
+						  CRYPTO_AHASH_ALG_BLOCK_ONLY,
+			.cra_blocksize		= SHA256_BLOCK_SIZE,
+			.cra_reqsize		= sizeof(struct dcp_sha_req_ctx),
+			.cra_module		= THIS_MODULE,
+		},
+	},
+};
+
 static irqreturn_t mxs_dcp_irq(int irq, void *context)
 {
 	struct dcp *sdcp = context;
@@ -995,9 +1364,13 @@ static void mxs_dcp_init_chan(struct dcp *sdcp, int chan,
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
 
@@ -1053,6 +1426,7 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	mxs_dcp_init_chan(sdcp, DCP_CHAN_HASH_SHA, &mxs_dcp_sha_ops);
 	mxs_dcp_init_chan(sdcp, DCP_CHAN_CRYPTO, &mxs_dcp_aes_ops);
 
 	/* DCP clock is optional, only used on some SOCs */
@@ -1084,6 +1458,28 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 	/* Register the various crypto algorithms. */
 	sdcp->caps = readl(sdcp->base + MXS_DCP_CAPABILITY1);
 
+	/*
+	 * The hashes do not support the layout of the context on i.MX23. Old
+	 * device trees of i.MX28 list both compatible strings.
+	 */
+	if (!of_device_is_compatible(dev->of_node, "fsl,imx28-dcp"))
+		sdcp->caps &= ~DCP_CAPS_SHA;
+
+	/* The core needs a software fallback for each hash. */
+	if (!IS_ENABLED(CONFIG_CRYPTO_SHA1))
+		sdcp->caps &= ~MXS_DCP_CAPABILITY1_SHA1;
+	if (!IS_ENABLED(CONFIG_CRYPTO_SHA256))
+		sdcp->caps &= ~MXS_DCP_CAPABILITY1_SHA256;
+
+	/* The setup of the hardware depends on the hashes. */
+	if (sdcp->caps & DCP_CAPS_SHA) {
+		ret = dcp_init_hw(sdcp);
+		if (ret) {
+			dev_err(dev, "Failed reset\n");
+			goto err_clear_global;
+		}
+	}
+
 	if (sdcp->caps & MXS_DCP_CAPABILITY1_AES128) {
 		ret = crypto_register_skciphers(dcp_aes_algs,
 						ARRAY_SIZE(dcp_aes_algs));
@@ -1094,6 +1490,24 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 		}
 	}
 
+	if (sdcp->caps & MXS_DCP_CAPABILITY1_SHA1) {
+		ret = crypto_register_ahash(&dcp_sha1_alg);
+		if (ret) {
+			dev_err(dev, "Failed to register %s hash!\n",
+				dcp_sha1_alg.halg.base.cra_name);
+			sdcp->caps &= ~MXS_DCP_CAPABILITY1_SHA1;
+		}
+	}
+
+	if (sdcp->caps & MXS_DCP_CAPABILITY1_SHA256) {
+		ret = crypto_register_ahash(&dcp_sha256_alg);
+		if (ret) {
+			dev_err(dev, "Failed to register %s hash!\n",
+				dcp_sha256_alg.halg.base.cra_name);
+			sdcp->caps &= ~MXS_DCP_CAPABILITY1_SHA256;
+		}
+	}
+
 	return 0;
 
 err_clear_global:
@@ -1107,6 +1521,12 @@ static void mxs_dcp_remove(struct platform_device *pdev)
 {
 	struct dcp *sdcp = platform_get_drvdata(pdev);
 
+	if (sdcp->caps & MXS_DCP_CAPABILITY1_SHA256)
+		crypto_unregister_ahash(&dcp_sha256_alg);
+
+	if (sdcp->caps & MXS_DCP_CAPABILITY1_SHA1)
+		crypto_unregister_ahash(&dcp_sha1_alg);
+
 	if (sdcp->caps & MXS_DCP_CAPABILITY1_AES128)
 		crypto_unregister_skciphers(dcp_aes_algs, ARRAY_SIZE(dcp_aes_algs));
 
-- 
2.43.0

