Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.78.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203684;
	b=LbO+XBY43V94ft3/IPY6exKSl+Y+5Ew3XwUTy5UonDtJvdWKpkmC8mjdOBbkoWLleKKm
	 DdhC2Odnnuwa39uO9yPHfE7EFjVFv94kSuuqneFyzuyZcHryxS0VbvQxhbZNv72ioYTxw
	 /nIDSUP38f7GQ3ycrGMEW1+N5BwcENmK1N//sTQa6bJ5usKcnT+/lbchqKDuWdHr+9ign
	 FA2oK7ko+6wlHg2onSusUvI6IRbwYo//l27IS+xl16jHtaCSu7lROAhYN8Fxmt1X52vmw
	 1kIuEHz8tCtNb+HtRPxzKrIxlFH0iPCp1o4sP7TPuMGZcOyCOOZqeEtg3scyN5Yebcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203684;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tuC040eX6KGNb35dsT0HqfPhwDIji05jgogXTVC2rnI=;
	b=jYNaK8C+vruNCnAgRIdwtoCjCFiDWKVgpzSmEq6PRTidIigR3UdhokAMEvhilKMIceI5
	 mxgBFSpeDCjYUWl0j79726A9hyWzkn3QdHzXZBfESnd/OhrkD/B3CZKO17V35l5YGuySt
	 KaVBvPF6EpbC+ISD7BnkZZeiglZWNNKrJyn5GJRRrt3FnbR9v+zBm6TZLyNxCWSV1ykOu
	 Hb5yMapiaFfqLYP7zH6LvnHZFv+xHb5hgbklz2xPITgbAGn95pfAh+ExqdVbovs9Tva2f
	 ou77H0YRDNBJUDyUycnvic4OdfTlZwpsKUmgjurhmfUn6oOwgMo3bD9ywrpl2G+hW8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=gtFFN3l5;
	arc=none smtp.remote-ip=77.75.78.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.78.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE078606A68A;
	Sun, 13 Dec 2026 23:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE078606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=gtFFN3l5
Received: from email.seznam.cz
	by smtpc-mxd-6df5d499bc-ds4h6
	(smtpc-mxd-6df5d499bc-ds4h6 [2a02:598:64:8a00::1000:a0e])
	id 3a59b0d6c4ad027c3ad73ece;
	Mon, 14 Dec 2026 00:14:18 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797203658; bh=tuC040eX6KGNb35dsT0HqfPhwDIji05jgogXTVC2rnI=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=gtFFN3l5FXSCeQfjShn6qOjG22p3OygMZyx50Br8dh8VH7gf33Bt2PG2yY6vlynOX
	 h9+zhRcIQlUqCecfoLprZs3OsbDkGv9PafdhVZx+1sosBdWnRYeXO45NfWzeD9jG/g
	 wmHIVFS/bz9LK7qguIktleIXPtzb6QFZbiGAQmkgMbtoi+eZaP0AkN1v3/VgwMJUHe
	 M4BPKZA7sJH5UZMxVgbKDFPgixufnp9SdsvVzq2lXl4JFvxgLW3nVRZ6ugXy4OK/d9
	 4fPH7emH+GQpQX6Gv9n7g3ypQUE+cG+nKyu7CPU8VKp8+GGPJwF/lm1DCmOF5kRpSC
	 hdVtKuuPftPEA==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-d844dc688-h68zn (szn-email-smtpd/2.1.8) with ESMTPA
	id 2657364e-39b8-4c6e-9565-aa3f79b4107c;
	Mon, 14 Dec 2026 00:14:16 +0100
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
	linux-crypto@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/6] crypto: mxs-dcp - Process AES requests without a kernel thread
Date: Mon, 14 Dec 2026 00:11:30 +0100
Message-ID: <20261213231310.397182-5-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213231310.397182-1-tomaspaukrt@email.cz>
References: <20261213231310.397182-1-tomaspaukrt@email.cz>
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

Each AES request is handed over to the kernel thread of the AES channel,
which copies the data to the bounce buffer, starts the transfer, sleeps
until the interrupt arrives and completes the request. This costs at
least two context switches per transfer, and the hardware is idle while
the thread wakes up and prepares the next transfer.

Start a request directly from the context of the caller if the channel
is idle, otherwise queue it. The interrupt handler only schedules a BH
work item, which processes the result of the transfer, starts the next
transfer of the channel and completes the request after the lock has
been released. A timer detects a lost interrupt after one second, as
before. The status of the channel is not cleared before each transfer
any more, as a channel does not recover from an error without a reset
of the block anyway.

Prepare up to two transfers per channel in slots, which contain the
descriptor and the payload, so that the next transfer is started as
soon as the previous one has finished, before its result is processed.
The data is copied between the scatterlists and the bounce buffers with
scatter walks. Requests whose length is not a multiple of the block
size are rejected before they are queued.

One lock protects all channels now. The hash channel still uses its
kernel thread. The block is reset when the driver is removed or the
probe fails, so that the hardware is stopped before the timer and the
work item are cancelled, and a failed probe clears the global pointer
to the device.

Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
---
 drivers/crypto/mxs-dcp.c | 586 ++++++++++++++++++++++++++-------------
 1 file changed, 389 insertions(+), 197 deletions(-)

diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index 25d3e5c1862d..e029864bf5e6 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -15,6 +15,8 @@
 #include <linux/platform_device.h>
 #include <linux/stmp_device.h>
 #include <linux/clk.h>
+#include <linux/timer.h>
+#include <linux/workqueue.h>
 #include <soc/fsl/dcp.h>
 
 #include <crypto/aes.h>
@@ -28,6 +30,11 @@
 #define DCP_BUF_SZ	PAGE_SIZE
 #define DCP_SHA_PAY_SZ  64
 
+/* Number of transfers prepared in advance for each channel. */
+#define DCP_NR_SLOTS	2
+
+#define DCP_TIMEOUT	msecs_to_jiffies(1000)
+
 /*
  * Null hashes to align with hw behavior on imx6sl and ull
  * these are flipped for consistency with hw output
@@ -54,15 +61,56 @@ struct dcp_dma_desc {
 	uint32_t	status;
 };
 
+/* Descriptor and payload of a transfer. */
+struct dcp_hw_slot {
+	struct dcp_dma_desc	desc;
+	uint8_t			payload[DCP_SHA_PAY_SZ];
+};
+
 /* Coherent aligned block for bounce buffering. */
 struct dcp_coherent_block {
-	uint8_t			aes_in_buf[DCP_BUF_SZ];
+	uint8_t			aes_in_buf[DCP_NR_SLOTS][DCP_BUF_SZ];
 	uint8_t			sha_in_buf[DCP_BUF_SZ];
 	uint8_t			sha_out_buf[DCP_SHA_PAY_SZ];
 
-	uint8_t			aes_key[2 * AES_KEYSIZE_128];
-
 	struct dcp_dma_desc	desc[DCP_MAX_CHANS];
+
+	struct dcp_hw_slot	hw[DCP_MAX_CHANS][DCP_NR_SLOTS];
+};
+
+/* Transfer of a chunk of a request. */
+struct dcp_slot {
+	struct dcp_hw_slot		*hw;
+	uint8_t				*in_buf;
+	uint8_t				*out_buf;
+	dma_addr_t			out_phys;
+	struct crypto_async_request	*req;
+	unsigned int			len;
+	bool				init;
+	bool				last;
+};
+
+struct dcp;
+
+struct dcp_chan_ops {
+	/* Prepare the next chunk of the request in the slot. */
+	void (*prepare)(struct dcp *sdcp, struct dcp_slot *slot);
+	/* Process the result, return the result of the request if last. */
+	int (*finish)(struct dcp *sdcp, struct dcp_slot *slot);
+};
+
+struct dcp_channel {
+	const struct dcp_chan_ops	*ops;
+	struct crypto_queue		queue;
+	/* Request with chunks that have not been prepared yet. */
+	struct crypto_async_request	*req;
+	/* Prepared slots, the first one is processed by the hardware if busy. */
+	struct dcp_slot			slot[DCP_NR_SLOTS];
+	unsigned int			first;
+	unsigned int			count;
+	bool				busy;
+	unsigned long			started;
+	struct timer_list		timer;
 };
 
 struct dcp {
@@ -76,8 +124,13 @@ struct dcp {
 	uint8_t				*aes_out_buf;
 	dma_addr_t			aes_out_phys;
 
+	/* Protects the channels and the hardware. */
+	spinlock_t			lock;
+	struct dcp_channel		chan[DCP_MAX_CHANS];
+	atomic_t			irq_stat;
+	struct work_struct		done_work;
+
 	struct completion		completion[DCP_MAX_CHANS];
-	spinlock_t			lock[DCP_MAX_CHANS];
 	struct task_struct		*thread[DCP_MAX_CHANS];
 	struct crypto_queue		queue[DCP_MAX_CHANS];
 	struct clk			*dcp_clk;
@@ -108,6 +161,9 @@ struct dcp_async_ctx {
 struct dcp_aes_req_ctx {
 	unsigned int	enc:1;
 	unsigned int	ecb:1;
+	unsigned int		prepared;
+	struct scatter_walk	src_walk;
+	struct scatter_walk	dst_walk;
 	struct skcipher_request fallback_req;	// keep at the end
 };
 
@@ -121,6 +177,17 @@ struct dcp_export_state {
 	struct dcp_async_ctx async_ctx;
 };
 
+/* Requests to complete after the lock has been released. */
+#define DCP_MAX_DONE	(DCP_MAX_CHANS * (2 * DCP_NR_SLOTS + 1))
+
+struct dcp_done {
+	unsigned int			n;
+	struct {
+		struct crypto_async_request	*req;
+		int				err;
+	} r[DCP_MAX_DONE];
+};
+
 /*
  * There can even be only one instance of the MXS DCP due to the
  * design of Linux Crypto API.
@@ -173,6 +240,25 @@ static struct dcp *global_sdcp;
 
 #define MXS_DCP_CONTROL1_KEY_SELECT_SHIFT	8
 
+static void dcp_done_add(struct dcp_done *done,
+			 struct crypto_async_request *req, int err)
+{
+	if (WARN_ON_ONCE(done->n == DCP_MAX_DONE))
+		return;
+
+	done->r[done->n].req = req;
+	done->r[done->n].err = err;
+	done->n++;
+}
+
+static void dcp_done_complete(struct dcp_done *done)
+{
+	unsigned int i;
+
+	for (i = 0; i < done->n; i++)
+		crypto_request_complete(done->r[i].req, done->r[i].err);
+}
+
 /* DMA address of a member of the coherent block. */
 static dma_addr_t dcp_phys(struct dcp *sdcp, void *p)
 {
@@ -216,35 +302,221 @@ static int mxs_dcp_start_dma(struct dcp_async_ctx *actx)
 	return 0;
 }
 
+/* Start the first prepared slot, called with the lock held. */
+static void dcp_chan_start(struct dcp *sdcp, int chan)
+{
+	struct dcp_channel *ch = &sdcp->chan[chan];
+	struct dcp_slot *slot = &ch->slot[ch->first];
+
+	/* Load the DMA descriptor. */
+	writel(dcp_phys(sdcp, &slot->hw->desc),
+	       sdcp->base + MXS_DCP_CH_N_CMDPTR(chan));
+
+	/* Increment the semaphore to start the DMA transfer. */
+	writel(1, sdcp->base + MXS_DCP_CH_N_SEMA(chan));
+
+	ch->busy = true;
+	ch->started = jiffies;
+
+	/* The timer is rearmed by the BH work while the channel is busy. */
+	if (!timer_pending(&ch->timer))
+		mod_timer(&ch->timer, ch->started + DCP_TIMEOUT);
+}
+
+/*
+ * Prepare the chunks of the current request and of the queued requests in the
+ * free slots and start the hardware if it is idle. Called with the lock held.
+ * Without @done, no requests are taken from the queue.
+ */
+static void dcp_chan_fill(struct dcp *sdcp, int chan, struct dcp_done *done)
+{
+	struct dcp_channel *ch = &sdcp->chan[chan];
+	struct crypto_async_request *backlog;
+	struct dcp_slot *slot;
+
+	while (ch->count < DCP_NR_SLOTS) {
+		if (!ch->req) {
+			if (!done)
+				break;
+
+			backlog = crypto_get_backlog(&ch->queue);
+			ch->req = crypto_dequeue_request(&ch->queue);
+			if (backlog)
+				dcp_done_add(done, backlog, -EINPROGRESS);
+			if (!ch->req)
+				break;
+		}
+
+		slot = &ch->slot[(ch->first + ch->count) % DCP_NR_SLOTS];
+		slot->req = ch->req;
+		ch->ops->prepare(sdcp, slot);
+		ch->count++;
+
+		if (slot->last)
+			ch->req = NULL;
+	}
+
+	if (!ch->busy && ch->count)
+		dcp_chan_start(sdcp, chan);
+}
+
+/* The hardware finished the first slot, called with the lock held. */
+static int dcp_chan_done(struct dcp *sdcp, int chan, struct dcp_done *done)
+{
+	struct dcp_channel *ch = &sdcp->chan[chan];
+	struct dcp_slot *slot = &ch->slot[ch->first];
+	uint32_t stat;
+	int ret;
+
+	stat = readl(sdcp->base + MXS_DCP_CH_N_STAT(chan));
+	if (stat & 0xff) {
+		dev_err(sdcp->dev, "Channel %i error (CH_STAT=0x%08x)\n",
+			chan, stat);
+		return -EIO;
+	}
+
+	ch->busy = false;
+	ch->first = (ch->first + 1) % DCP_NR_SLOTS;
+	ch->count--;
+
+	/* Keep the hardware busy while the result is processed. */
+	if (ch->count)
+		dcp_chan_start(sdcp, chan);
+
+	ret = ch->ops->finish(sdcp, slot);
+	if (slot->last)
+		dcp_done_add(done, slot->req, ret);
+
+	return 0;
+}
+
+/* Fail the requests of the channel, called with the lock held. */
+static void dcp_chan_fail(struct dcp *sdcp, int chan, int err,
+			  struct dcp_done *done)
+{
+	struct dcp_channel *ch = &sdcp->chan[chan];
+	struct dcp_slot *slot;
+	unsigned int i;
+
+	for (i = 0; i < ch->count; i++) {
+		slot = &ch->slot[(ch->first + i) % DCP_NR_SLOTS];
+		if (slot->last)
+			dcp_done_add(done, slot->req, err);
+	}
+	if (ch->req)
+		dcp_done_add(done, ch->req, err);
+
+	ch->req = NULL;
+	ch->count = 0;
+	ch->busy = false;
+}
+
+static void mxs_dcp_done_work(struct work_struct *work)
+{
+	struct dcp *sdcp = container_of(work, struct dcp, done_work);
+	struct dcp_done done = { };
+	struct dcp_channel *ch;
+	unsigned int stat;
+	int chan, ret;
+
+	spin_lock(&sdcp->lock);
+
+	stat = atomic_xchg(&sdcp->irq_stat, 0);
+
+	for (chan = 0; chan < DCP_MAX_CHANS; chan++) {
+		ch = &sdcp->chan[chan];
+		if (!ch->busy)
+			continue;
+
+		if (stat & BIT(chan)) {
+			ret = dcp_chan_done(sdcp, chan, &done);
+			if (ret)
+				dcp_chan_fail(sdcp, chan, ret, &done);
+		} else if (time_after_eq(jiffies, ch->started + DCP_TIMEOUT)) {
+			dev_err(sdcp->dev,
+				"Channel %i timeout (DCP_STAT=0x%08x)\n",
+				chan, readl(sdcp->base + MXS_DCP_STAT));
+			dcp_chan_fail(sdcp, chan, -ETIMEDOUT, &done);
+		}
+	}
+
+	for (chan = 0; chan < DCP_MAX_CHANS; chan++) {
+		ch = &sdcp->chan[chan];
+		if (!ch->ops)
+			continue;
+
+		dcp_chan_fill(sdcp, chan, &done);
+
+		if (ch->busy && !timer_pending(&ch->timer))
+			mod_timer(&ch->timer, ch->started + DCP_TIMEOUT);
+	}
+
+	spin_unlock(&sdcp->lock);
+
+	dcp_done_complete(&done);
+}
+
+static void mxs_dcp_timeout(struct timer_list *t)
+{
+	queue_work(system_bh_wq, &global_sdcp->done_work);
+}
+
+static int dcp_enqueue(struct dcp *sdcp, int chan,
+		       struct crypto_async_request *req)
+{
+	struct dcp_channel *ch = &sdcp->chan[chan];
+	int ret = -EINPROGRESS;
+
+	spin_lock_bh(&sdcp->lock);
+
+	if (ch->req || ch->queue.qlen || ch->count == DCP_NR_SLOTS) {
+		ret = crypto_enqueue_request(&ch->queue, req);
+		if (!ch->req && ch->count < DCP_NR_SLOTS)
+			queue_work(system_bh_wq, &sdcp->done_work);
+	} else {
+		/* Start the request directly from the context of the caller. */
+		ch->req = req;
+		dcp_chan_fill(sdcp, chan, NULL);
+	}
+
+	spin_unlock_bh(&sdcp->lock);
+
+	return ret;
+}
+
 /*
  * Encryption (AES128)
  */
-static int mxs_dcp_run_aes(struct dcp_async_ctx *actx,
-			   struct skcipher_request *req, int init)
+static void mxs_dcp_aes_prepare(struct dcp *sdcp, struct dcp_slot *slot)
 {
-	dma_addr_t key_phys;
-	struct dcp *sdcp = global_sdcp;
-	struct dcp_dma_desc *desc = &sdcp->coh->desc[actx->chan];
+	struct skcipher_request *req = skcipher_request_cast(slot->req);
+	struct dcp_async_ctx *actx = crypto_tfm_ctx(req->base.tfm);
 	struct dcp_aes_req_ctx *rctx = skcipher_request_ctx(req);
-	bool key_referenced = actx->key_referenced;
-	int ret;
+	struct dcp_dma_desc *desc = &slot->hw->desc;
+	uint8_t *iv = slot->hw->payload;
+	unsigned int len;
 
-	if (key_referenced)
-		key_phys = dcp_phys(sdcp, sdcp->coh->aes_key + AES_KEYSIZE_128);
-	else
-		key_phys = dcp_phys(sdcp, sdcp->coh->aes_key);
-
-	if (actx->fill % AES_BLOCK_SIZE) {
-		dev_err(sdcp->dev, "Invalid block size!\n");
-		return -EINVAL;
+	slot->init = !rctx->prepared;
+	if (slot->init) {
+		scatterwalk_start(&rctx->src_walk, req->src);
+		scatterwalk_start(&rctx->dst_walk, req->dst);
 	}
 
+	len = min_t(unsigned int, req->cryptlen - rctx->prepared, DCP_BUF_SZ);
+	memcpy_from_scatterwalk(slot->in_buf, &rctx->src_walk, len);
+	dma_sync_single_for_device(sdcp->dev, slot->out_phys, len,
+				   DMA_FROM_DEVICE);
+
+	slot->len = len;
+	rctx->prepared += len;
+	slot->last = rctx->prepared == req->cryptlen;
+
 	/* Fill in the DMA descriptor. */
 	desc->control0 = MXS_DCP_CONTROL0_DECR_SEMAPHORE |
 		    MXS_DCP_CONTROL0_INTERRUPT |
 		    MXS_DCP_CONTROL0_ENABLE_CIPHER;
 
-	if (!key_referenced)
+	if (!actx->key_referenced)
 		/* Payload contains the key. */
 		desc->control0 |= MXS_DCP_CONTROL0_PAYLOAD_KEY;
 	else if (actx->key[0] == DCP_PAES_KEY_OTP)
@@ -253,8 +525,6 @@ static int mxs_dcp_run_aes(struct dcp_async_ctx *actx,
 
 	if (rctx->enc)
 		desc->control0 |= MXS_DCP_CONTROL0_CIPHER_ENCRYPT;
-	if (init)
-		desc->control0 |= MXS_DCP_CONTROL0_CIPHER_INIT;
 
 	desc->control1 = MXS_DCP_CONTROL1_CIPHER_SELECT_AES128;
 
@@ -263,167 +533,64 @@ static int mxs_dcp_run_aes(struct dcp_async_ctx *actx,
 	else
 		desc->control1 |= MXS_DCP_CONTROL1_CIPHER_MODE_CBC;
 
-	if (key_referenced)
-		desc->control1 |= sdcp->coh->aes_key[0] << MXS_DCP_CONTROL1_KEY_SELECT_SHIFT;
+	if (actx->key_referenced) {
+		/* Payload contains only the IV. */
+		desc->control1 |= actx->key[0] <<
+				  MXS_DCP_CONTROL1_KEY_SELECT_SHIFT;
+	} else {
+		/* Payload contains the key followed by the IV. */
+		memcpy(iv, actx->key, AES_KEYSIZE_128);
+		iv += AES_KEYSIZE_128;
+	}
+
+	/*
+	 * The IV is passed with the first chunk only, the hardware continues
+	 * with the IV saved in the context for the following chunks.
+	 */
+	if (slot->init && !rctx->ecb) {
+		desc->control0 |= MXS_DCP_CONTROL0_CIPHER_INIT;
+		memcpy(iv, req->iv, AES_BLOCK_SIZE);
+	} else {
+		memset(iv, 0, AES_BLOCK_SIZE);
+	}
 
 	desc->next_cmd_addr = 0;
-	desc->source = dcp_phys(sdcp, sdcp->coh->aes_in_buf);
-	desc->destination = sdcp->aes_out_phys;
-	desc->size = actx->fill;
-	desc->payload = key_phys;
+	desc->source = dcp_phys(sdcp, slot->in_buf);
+	desc->destination = slot->out_phys;
+	desc->size = len;
+	desc->payload = dcp_phys(sdcp, slot->hw->payload);
 	desc->status = 0;
-
-	/* Only the used part of the output buffer is synchronized. */
-	dma_sync_single_for_device(sdcp->dev, sdcp->aes_out_phys, actx->fill,
-				   DMA_FROM_DEVICE);
-
-	ret = mxs_dcp_start_dma(actx);
-
-	dma_sync_single_for_cpu(sdcp->dev, sdcp->aes_out_phys, actx->fill,
-				DMA_FROM_DEVICE);
-
-	return ret;
 }
 
-static int mxs_dcp_aes_block_crypt(struct crypto_async_request *arq)
+static int mxs_dcp_aes_finish(struct dcp *sdcp, struct dcp_slot *slot)
 {
-	struct dcp *sdcp = global_sdcp;
-
-	struct skcipher_request *req = skcipher_request_cast(arq);
-	struct dcp_async_ctx *actx = crypto_tfm_ctx(arq->tfm);
+	struct skcipher_request *req = skcipher_request_cast(slot->req);
 	struct dcp_aes_req_ctx *rctx = skcipher_request_ctx(req);
 
-	struct scatterlist *dst = req->dst;
-	struct scatterlist *src = req->src;
-	int dst_nents = sg_nents(dst);
-
-	const int out_off = DCP_BUF_SZ;
-	uint8_t *in_buf = sdcp->coh->aes_in_buf;
-	uint8_t *out_buf = sdcp->aes_out_buf;
-
-	uint32_t dst_off = 0;
-	uint8_t *src_buf = NULL;
-	uint32_t last_out_len = 0;
-
-	uint8_t *key = sdcp->coh->aes_key;
-
-	int ret = 0;
-	unsigned int i, len, clen, tlen = 0;
-	int init = 0;
-	bool limit_hit = false;
-
-	actx->fill = 0;
-
-	/* Copy the key from the temporary location. */
-	memcpy(key, actx->key, actx->key_len);
-
-	if (!rctx->ecb) {
-		/* Copy the CBC IV just past the key. */
-		memcpy(key + AES_KEYSIZE_128, req->iv, AES_KEYSIZE_128);
-		/* CBC needs the INIT set. */
-		init = 1;
-	} else {
-		memset(key + AES_KEYSIZE_128, 0, AES_KEYSIZE_128);
-	}
-
-	for_each_sg(req->src, src, sg_nents(req->src), i) {
-		src_buf = sg_virt(src);
-		len = src->length;
-		tlen += len;
-		limit_hit = tlen > req->cryptlen;
-
-		if (limit_hit)
-			len = req->cryptlen - (tlen - len);
-
-		do {
-			if (actx->fill + len > out_off)
-				clen = out_off - actx->fill;
-			else
-				clen = len;
-
-			memcpy(in_buf + actx->fill, src_buf, clen);
-			len -= clen;
-			src_buf += clen;
-			actx->fill += clen;
-
-			/*
-			 * If we filled the buffer or this is the last SG,
-			 * submit the buffer.
-			 */
-			if (actx->fill && (actx->fill == out_off ||
-					   sg_is_last(src) || limit_hit)) {
-				ret = mxs_dcp_run_aes(actx, req, init);
-				if (ret)
-					return ret;
-				init = 0;
-
-				sg_pcopy_from_buffer(dst, dst_nents, out_buf,
-						     actx->fill, dst_off);
-				dst_off += actx->fill;
-				last_out_len = actx->fill;
-				actx->fill = 0;
-			}
-		} while (len);
-
-		if (limit_hit)
-			break;
-	}
+	dma_sync_single_for_cpu(sdcp->dev, slot->out_phys, slot->len,
+				DMA_FROM_DEVICE);
+	memcpy_to_scatterwalk(&rctx->dst_walk, slot->out_buf, slot->len);
 
 	/* Copy the IV for CBC for chaining */
-	if (!rctx->ecb) {
+	if (slot->last && !rctx->ecb) {
 		if (rctx->enc)
-			memcpy(req->iv, out_buf+(last_out_len-AES_BLOCK_SIZE),
-				AES_BLOCK_SIZE);
+			memcpy(req->iv,
+			       slot->out_buf + slot->len - AES_BLOCK_SIZE,
+			       AES_BLOCK_SIZE);
 		else
-			memcpy(req->iv, in_buf+(last_out_len-AES_BLOCK_SIZE),
-				AES_BLOCK_SIZE);
-	}
-
-	return ret;
-}
-
-static int dcp_chan_thread_aes(void *data)
-{
-	struct dcp *sdcp = global_sdcp;
-	const int chan = DCP_CHAN_CRYPTO;
-
-	struct crypto_async_request *backlog;
-	struct crypto_async_request *arq;
-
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
-			ret = mxs_dcp_aes_block_crypt(arq);
-			local_bh_disable();
-			crypto_request_complete(arq, ret);
-			local_bh_enable();
-		}
+			memcpy(req->iv,
+			       slot->in_buf + slot->len - AES_BLOCK_SIZE,
+			       AES_BLOCK_SIZE);
 	}
 
 	return 0;
 }
 
+static const struct dcp_chan_ops mxs_dcp_aes_ops = {
+	.prepare	= mxs_dcp_aes_prepare,
+	.finish		= mxs_dcp_aes_finish,
+};
+
 static int mxs_dcp_block_fallback(struct skcipher_request *req, int enc)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
@@ -451,7 +618,6 @@ static int mxs_dcp_aes_enqueue(struct skcipher_request *req, int enc, int ecb)
 	struct crypto_async_request *arq = &req->base;
 	struct dcp_async_ctx *actx = crypto_tfm_ctx(arq->tfm);
 	struct dcp_aes_req_ctx *rctx = skcipher_request_ctx(req);
-	int ret;
 
 	if (!req->cryptlen)
 		return 0;
@@ -459,17 +625,14 @@ static int mxs_dcp_aes_enqueue(struct skcipher_request *req, int enc, int ecb)
 	if (unlikely(actx->key_len != AES_KEYSIZE_128 && !actx->key_referenced))
 		return mxs_dcp_block_fallback(req, enc);
 
+	if (req->cryptlen % AES_BLOCK_SIZE)
+		return -EINVAL;
+
 	rctx->enc = enc;
 	rctx->ecb = ecb;
-	actx->chan = DCP_CHAN_CRYPTO;
+	rctx->prepared = 0;
 
-	spin_lock_bh(&sdcp->lock[actx->chan]);
-	ret = crypto_enqueue_request(&sdcp->queue[actx->chan], &req->base);
-	spin_unlock_bh(&sdcp->lock[actx->chan]);
-
-	wake_up_process(sdcp->thread[actx->chan]);
-
-	return ret;
+	return dcp_enqueue(sdcp, DCP_CHAN_CRYPTO, arq);
 }
 
 static int mxs_dcp_aes_ecb_decrypt(struct skcipher_request *req)
@@ -709,10 +872,10 @@ static int dcp_chan_thread_sha(void *data)
 	while (!kthread_should_stop()) {
 		set_current_state(TASK_INTERRUPTIBLE);
 
-		spin_lock_bh(&sdcp->lock[chan]);
+		spin_lock_bh(&sdcp->lock);
 		backlog = crypto_get_backlog(&sdcp->queue[chan]);
 		arq = crypto_dequeue_request(&sdcp->queue[chan]);
-		spin_unlock_bh(&sdcp->lock[chan]);
+		spin_unlock_bh(&sdcp->lock);
 
 		if (!backlog && !arq) {
 			schedule();
@@ -791,9 +954,9 @@ static int dcp_sha_update_fx(struct ahash_request *req, int fini)
 		rctx->init = 1;
 	}
 
-	spin_lock_bh(&sdcp->lock[actx->chan]);
+	spin_lock_bh(&sdcp->lock);
 	ret = crypto_enqueue_request(&sdcp->queue[actx->chan], &req->base);
-	spin_unlock_bh(&sdcp->lock[actx->chan]);
+	spin_unlock_bh(&sdcp->lock);
 
 	wake_up_process(sdcp->thread[actx->chan]);
 	mutex_unlock(&actx->mutex);
@@ -1014,18 +1177,50 @@ static irqreturn_t mxs_dcp_irq(int irq, void *context)
 		if (stat & (1 << i))
 			complete(&sdcp->completion[i]);
 
+	/* Let the BH work process the finished transfers. */
+	atomic_or(stat, &sdcp->irq_stat);
+	queue_work(system_bh_wq, &sdcp->done_work);
+
 	return IRQ_HANDLED;
 }
 
+/* Stop the hardware and the deferred processing of the transfers. */
+static void mxs_dcp_quiesce(struct dcp *sdcp)
+{
+	stmp_reset_block(sdcp->base);
+	timer_shutdown_sync(&sdcp->chan[DCP_CHAN_CRYPTO].timer);
+	cancel_work_sync(&sdcp->done_work);
+}
+
 static void mxs_dcp_free_out_buf(void *data)
 {
 	struct dcp *sdcp = data;
 
-	dma_free_noncoherent(sdcp->dev, DCP_BUF_SZ,
+	dma_free_noncoherent(sdcp->dev, DCP_NR_SLOTS * DCP_BUF_SZ,
 			     sdcp->aes_out_buf, sdcp->aes_out_phys,
 			     DMA_FROM_DEVICE);
 }
 
+static void mxs_dcp_init_chan(struct dcp *sdcp, int chan,
+			      const struct dcp_chan_ops *ops)
+{
+	struct dcp_channel *ch = &sdcp->chan[chan];
+	struct dcp_slot *slot;
+	int i;
+
+	ch->ops = ops;
+	crypto_init_queue(&ch->queue, 50);
+	timer_setup(&ch->timer, mxs_dcp_timeout, 0);
+
+	for (i = 0; i < DCP_NR_SLOTS; i++) {
+		slot = &ch->slot[i];
+		slot->hw = &sdcp->coh->hw[chan][i];
+		slot->in_buf = sdcp->coh->aes_in_buf[i];
+		slot->out_buf = sdcp->aes_out_buf + i * DCP_BUF_SZ;
+		slot->out_phys = sdcp->aes_out_phys + i * DCP_BUF_SZ;
+	}
+}
+
 static int mxs_dcp_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -1055,6 +1250,8 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 	if (IS_ERR(sdcp->base))
 		return PTR_ERR(sdcp->base);
 
+	spin_lock_init(&sdcp->lock);
+	INIT_WORK(&sdcp->done_work, mxs_dcp_done_work);
 
 	ret = devm_request_irq(dev, dcp_vmi_irq, mxs_dcp_irq, 0,
 			       "dcp-vmi-irq", sdcp);
@@ -1073,7 +1270,7 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	/* The output buffer is synchronized for each transfer. */
-	sdcp->aes_out_buf = dma_alloc_noncoherent(dev, DCP_BUF_SZ,
+	sdcp->aes_out_buf = dma_alloc_noncoherent(dev, DCP_NR_SLOTS * DCP_BUF_SZ,
 						  &sdcp->aes_out_phys,
 						  DMA_FROM_DEVICE, GFP_KERNEL);
 	if (!sdcp->aes_out_buf)
@@ -1083,6 +1280,8 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	mxs_dcp_init_chan(sdcp, DCP_CHAN_CRYPTO, &mxs_dcp_aes_ops);
+
 	/* DCP clock is optional, only used on some SOCs */
 	sdcp->dcp_clk = devm_clk_get_optional_enabled(dev, "dcp");
 	if (IS_ERR(sdcp->dcp_clk))
@@ -1121,26 +1320,17 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, sdcp);
 
 	for (i = 0; i < DCP_MAX_CHANS; i++) {
-		spin_lock_init(&sdcp->lock[i]);
 		init_completion(&sdcp->completion[i]);
 		crypto_init_queue(&sdcp->queue[i], 50);
 	}
 
-	/* Create the SHA and AES handler threads. */
+	/* Create the SHA handler thread. */
 	sdcp->thread[DCP_CHAN_HASH_SHA] = kthread_run(dcp_chan_thread_sha,
 						      NULL, "mxs_dcp_chan/sha");
 	if (IS_ERR(sdcp->thread[DCP_CHAN_HASH_SHA])) {
 		dev_err(dev, "Error starting SHA thread!\n");
 		ret = PTR_ERR(sdcp->thread[DCP_CHAN_HASH_SHA]);
-		return ret;
-	}
-
-	sdcp->thread[DCP_CHAN_CRYPTO] = kthread_run(dcp_chan_thread_aes,
-						    NULL, "mxs_dcp_chan/aes");
-	if (IS_ERR(sdcp->thread[DCP_CHAN_CRYPTO])) {
-		dev_err(dev, "Error starting SHA thread!\n");
-		ret = PTR_ERR(sdcp->thread[DCP_CHAN_CRYPTO]);
-		goto err_destroy_sha_thread;
+		goto err_clear_global;
 	}
 
 	/* Register the various crypto algorithms. */
@@ -1158,7 +1348,7 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 		if (ret) {
 			/* Failed to register algorithm. */
 			dev_err(dev, "Failed to register AES crypto!\n");
-			goto err_destroy_aes_thread;
+			goto err_destroy_sha_thread;
 		}
 	}
 
@@ -1190,12 +1380,13 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 	if (sdcp->caps & MXS_DCP_CAPABILITY1_AES128)
 		crypto_unregister_skciphers(dcp_aes_algs, ARRAY_SIZE(dcp_aes_algs));
 
-err_destroy_aes_thread:
-	kthread_stop(sdcp->thread[DCP_CHAN_CRYPTO]);
-
 err_destroy_sha_thread:
 	kthread_stop(sdcp->thread[DCP_CHAN_HASH_SHA]);
 
+err_clear_global:
+	mxs_dcp_quiesce(sdcp);
+	global_sdcp = NULL;
+
 	return ret;
 }
 
@@ -1213,7 +1404,8 @@ static void mxs_dcp_remove(struct platform_device *pdev)
 		crypto_unregister_skciphers(dcp_aes_algs, ARRAY_SIZE(dcp_aes_algs));
 
 	kthread_stop(sdcp->thread[DCP_CHAN_HASH_SHA]);
-	kthread_stop(sdcp->thread[DCP_CHAN_CRYPTO]);
+
+	mxs_dcp_quiesce(sdcp);
 
 	platform_set_drvdata(pdev, NULL);
 
-- 
2.43.0

