Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798203177;
	b=o5JrmCk7W68MVL4hkIdSbRsnR9+1uzugv+5ecUzXPQ4i3oItYI4whSW+ZdljqNvTwPx5
	 jcZlZGzkEeLUw4UDmXAhpG8UgZ495wBTaDdxIcF94oR7EwhmNvywcaqts0Y2a5DPjnW2S
	 yw1EAjWKljLfs5dKmFJX6BEXZKKsNJmbkvGsKk2hCoYNSfgQ7975DnjgQzWw9pF/TqEZN
	 R0n1Flpq5S8zIKy5KkZLmpzrhvp/V+/huqI5pYkCHIdR6fEDxDM5O9s8YX24GNLRQ6s3Z
	 MBRPX1BJRS6tN6+HE7DQHVS5wB7lgCcDtiHAlrkI+6Uy4VLSI+8EgzQh6wCe+xfw81A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798203177;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=awc80RMIAUi3t73CEDHzvCq2N2YUwMInhZIqF0KbPd4=;
	b=DLM4IYSfbLS+5LrapShgs17icpRNzdoUiD43XP3wgtbgAw0wjY3R56Tvs1Cjv/LlFRP4
	 1UDZnEO1tKTk3xiVipIl8wSYN2ZPIDZ7jk19hr7YDO7V0/XWFpluzhvtONE03DVFTf0GV
	 KlkNH1pvz0Wu5N1vj+5jHAJJ2rVFE7iad4seNClFi/357yeZP6CdRmFy1RPMzml1sXHS0
	 2+Ba7WreUP69G+EI8DRjuOKu+D75V28KZLAh8QEbf2ENsgAl865tPc3oYIJa+LL8T2oWp
	 HCVlDQbfNd53+iT1YVSHCHK+URtojmI0WUzHNZPg/IK73BRfuxViJq4flr7HhUw5x/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=aKyCHJxa;
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB65606A31F;
	Fri, 25 Dec 2026 12:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EB65606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=aKyCHJxa
Received: from email.seznam.cz
	by smtpc-mxd-559b9bf58c-vq56s
	(smtpc-mxd-559b9bf58c-vq56s [2a02:598:128:8a00::1000:a13])
	id 094f4659f7bbf4f309c1c841;
	Fri, 25 Dec 2026 13:52:25 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798203145; bh=awc80RMIAUi3t73CEDHzvCq2N2YUwMInhZIqF0KbPd4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=aKyCHJxayqiS8epgXR1uEjVLf4RmTCiS9JIsPDVGvKau52MNNHqVhOKKa3XpvyQcS
	 FhAxmP93SM1DHxtrjxyaqFe0XFdEUjPdmExsRyluK4hHfPqIwWz93gm87l6aOAAItU
	 tN1JeSE/GW4RgPgdiEK6kuWZuvBCkD6y5twI/UGXbJ8I2Pfx113OAvsFdLp7ydf+h2
	 m3GZV9OPhb4crzEtQIjlxRAAY17PfrsEFkOEqBNtiJ8Q5mxDpxK1z0YLxU9MDBZfke
	 kggV87NrEH5zEMJtevpCmH4pAvbHs4BYBENHWQ9ftdMKcej5A7LfGZ40pPKMHvJjyd
	 u0A89LB933Bcg==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-bx6cb (szn-email-smtpd/2.1.9) with ESMTPSA
	id 2c87f72c-09de-44a5-936e-c182225d714d;
	Fri, 25 Dec 2026 13:52:17 +0100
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
Subject: [PATCH v3 5/6] crypto: mxs-dcp - Process the requests without a kernel thread
Date: Fri, 25 Dec 2026 13:48:36 +0100
Message-ID: <20261225124926.3025114-6-tomaspaukrt@email.cz>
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

Each request is handed over to the kernel thread, which copies the data
to the bounce buffer, starts the transfer, sleeps until the interrupt
arrives and completes the request. This costs at least two context
switches per transfer, and the hardware is idle while the thread wakes
up and prepares the next transfer.

Start a request directly from the context of the caller if the channel
is idle, otherwise queue it. The interrupt handler only schedules a BH
work item, which processes the result of the transfer, starts the next
transfer and completes the request after the lock has been released. A
timer detects a lost interrupt after one second, as before.

Prepare up to two transfers in slots, which contain the descriptor and
the payload, so that the next transfer is started as soon as the
previous one has finished, before its result is processed. The data is
copied between the scatterlists and the bounce buffers with scatter
walks. Requests whose length is not a multiple of the block size are
rejected before they are queued.

Both interrupt lines of the block share one status, so it is read,
cleared and passed to the work item under a lock, which reports each
finished transfer exactly once.

An error stops the channel until its error status is cleared, which has
been done before each transfer so far. The work item does it only after
an error and fails the requests being processed by the channel with -EIO
instead of -EINVAL.

After a timeout, the work item fails all requests being processed and
resets the block. A reset during a transfer can lock up the bus and hang
the system, so a transfer in progress is allowed to finish first. If it
does not finish within 1 ms or the reset fails, the channels stay
disabled, the next requests fail and the reset is tried again. No result
is trusted until a reset succeeds, as a transfer started before it can
still finish.

The interrupts are requested after the block has been reset, when none
can be pending. When the driver is removed or the probe fails, new
requests are refused, the interrupts, the timer and the work item are
stopped, the block is reset and the requests that are left are failed.
The transfer in progress is allowed to finish here as well, but the
block is reset even if it does not, as its memory is going to be freed.
A failed probe also clears the global pointer to the device, and
requests of transforms that still exist are refused.

The code can handle more channels, as the next patch adds the hashes.

Measured on i.MX6ULL with one request in flight (throughput and CPU
time per request):

                   before               after
  AES-CBC 1424 B   27.0 MB/s, 23.8 us   34.8 MB/s, 11.7 us
  AES-CBC 4096 B   37.1 MB/s, 29.4 us   41.2 MB/s, 16.8 us

Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
---
 drivers/crypto/mxs-dcp.c | 880 +++++++++++++++++++++++++++------------
 1 file changed, 604 insertions(+), 276 deletions(-)

diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index 0e9eb81ac8a3..c1f7842972a1 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -8,13 +8,15 @@
 #include <linux/dma-mapping.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/kernel.h>
-#include <linux/kthread.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/stmp_device.h>
 #include <linux/clk.h>
+#include <linux/timer.h>
+#include <linux/workqueue.h>
 #include <soc/fsl/dcp.h>
 
 #include <crypto/aes.h>
@@ -24,6 +26,11 @@
 #define DCP_MAX_CHANS	4
 #define DCP_BUF_SZ	PAGE_SIZE
 
+/* Number of transfers prepared in advance for each channel. */
+#define DCP_NR_SLOTS	2
+
+#define DCP_TIMEOUT_MS	1000
+
 /* DCP DMA descriptor. */
 struct dcp_dma_desc {
 	uint32_t	next_cmd_addr;
@@ -36,13 +43,52 @@ struct dcp_dma_desc {
 	uint32_t	status;
 };
 
+/* Descriptor and payload of a transfer. */
+struct dcp_hw_slot {
+	struct dcp_dma_desc	desc;
+	uint8_t			payload[2 * AES_KEYSIZE_128];
+};
+
 /* Coherent aligned block for bounce buffering. */
 struct dcp_coherent_block {
-	uint8_t			aes_in_buf[DCP_BUF_SZ];
+	uint8_t			aes_in_buf[DCP_NR_SLOTS][DCP_BUF_SZ];
 
-	uint8_t			aes_key[2 * AES_KEYSIZE_128];
+	struct dcp_hw_slot	hw[DCP_MAX_CHANS][DCP_NR_SLOTS];
+};
 
-	struct dcp_dma_desc	desc[DCP_MAX_CHANS];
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
@@ -56,10 +102,20 @@ struct dcp {
 	uint8_t				*aes_out_buf;
 	dma_addr_t			aes_out_phys;
 
-	struct completion		completion[DCP_MAX_CHANS];
-	spinlock_t			lock[DCP_MAX_CHANS];
-	struct task_struct		*thread[DCP_MAX_CHANS];
-	struct crypto_queue		queue[DCP_MAX_CHANS];
+	/* Protects the channels and the hardware. */
+	spinlock_t			lock;
+	struct dcp_channel		chan[DCP_MAX_CHANS];
+	/* The block could not be reset, its channels are disabled. */
+	bool				reset_failed;
+	/* Set when the device is going away, no requests are accepted. */
+	bool				dead;
+
+	/* Protects the status of the interrupts, taken inside the lock. */
+	spinlock_t			irq_lock;
+	uint32_t			irq_stat;
+	int				irq[2];
+	struct work_struct		done_work;
+
 	struct clk			*dcp_clk;
 };
 
@@ -68,10 +124,6 @@ enum dcp_chan {
 };
 
 struct dcp_async_ctx {
-	/* Common context */
-	enum dcp_chan	chan;
-	uint32_t	fill;
-
 	/* Crypto-specific context */
 	struct crypto_skcipher		*fallback;
 	unsigned int			key_len;
@@ -82,9 +134,23 @@ struct dcp_async_ctx {
 struct dcp_aes_req_ctx {
 	unsigned int	enc:1;
 	unsigned int	ecb:1;
+	unsigned int		prepared;
+	struct scatter_walk	src_walk;
+	struct scatter_walk	dst_walk;
 	struct skcipher_request fallback_req;	// keep at the end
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
@@ -99,6 +165,7 @@ static struct dcp *global_sdcp;
 #define MXS_DCP_STAT				0x10
 #define MXS_DCP_STAT_CLR			0x18
 #define MXS_DCP_STAT_IRQ_MASK			0xf
+#define MXS_DCP_STAT_CUR_CHANNEL_MASK		(0xf << 24)
 
 #define MXS_DCP_CHANNELCTRL			0x20
 #define MXS_DCP_CHANNELCTRL_ENABLE_CHANNEL_MASK	0xff
@@ -137,34 +204,105 @@ static struct dcp *global_sdcp;
 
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
 	return sdcp->coh_phys + ((uint8_t *)p - (uint8_t *)sdcp->coh);
 }
 
-static int mxs_dcp_start_dma(struct dcp_async_ctx *actx)
+/* Start the first prepared slot, called with the lock held. */
+static void dcp_chan_start(struct dcp *sdcp, int chan)
 {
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
+	struct dcp_channel *ch = &sdcp->chan[chan];
+	struct dcp_slot *slot = &ch->slot[ch->first];
 
 	/* Load the DMA descriptor. */
-	writel(dcp_phys(sdcp, desc), sdcp->base + MXS_DCP_CH_N_CMDPTR(chan));
+	writel(dcp_phys(sdcp, &slot->hw->desc),
+	       sdcp->base + MXS_DCP_CH_N_CMDPTR(chan));
 
 	/* Increment the semaphore to start the DMA transfer. */
 	writel(1, sdcp->base + MXS_DCP_CH_N_SEMA(chan));
 
-	ret = wait_for_completion_timeout(&sdcp->completion[chan],
-					  msecs_to_jiffies(1000));
-	if (!ret) {
+	ch->busy = true;
+	ch->started = jiffies;
+
+	/* The timer is rearmed by the BH work while the channel is busy. */
+	if (!timer_pending(&ch->timer))
+		mod_timer(&ch->timer, ch->started +
+			  msecs_to_jiffies(DCP_TIMEOUT_MS));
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
+
+		/* Let the hardware work while the next slot is prepared. */
+		if (!ch->busy)
+			dcp_chan_start(sdcp, chan);
+	}
+}
+
+/*
+ * Check the transfer of the first slot of a busy channel, called with the
+ * lock held. Returns -EINPROGRESS if the hardware has not finished it yet.
+ */
+static int dcp_chan_check(struct dcp *sdcp, int chan, uint32_t irq_stat)
+{
+	struct dcp_channel *ch = &sdcp->chan[chan];
+	uint32_t stat;
+
+	if (!(irq_stat & BIT(chan))) {
+		if (time_before(jiffies, ch->started +
+				msecs_to_jiffies(DCP_TIMEOUT_MS)))
+			return -EINPROGRESS;
+
 		dev_err(sdcp->dev, "Channel %i timeout (DCP_STAT=0x%08x)\n",
 			chan, readl(sdcp->base + MXS_DCP_STAT));
 		return -ETIMEDOUT;
@@ -174,41 +312,275 @@ static int mxs_dcp_start_dma(struct dcp_async_ctx *actx)
 	if (stat & 0xff) {
 		dev_err(sdcp->dev, "Channel %i error (CH_STAT=0x%08x)\n",
 			chan, stat);
-		return -EINVAL;
+		/*
+		 * The channel has cleared its semaphore and does nothing
+		 * until its error status is cleared.
+		 */
+		writel(0xffffffff, sdcp->base + MXS_DCP_CH_N_STAT_CLR(chan));
+		return -EIO;
 	}
 
 	return 0;
 }
 
+/* The hardware finished the first slot, called with the lock held. */
+static void dcp_chan_done(struct dcp *sdcp, int chan, struct dcp_done *done)
+{
+	struct dcp_channel *ch = &sdcp->chan[chan];
+	struct dcp_slot *slot = &ch->slot[ch->first];
+	int ret;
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
+/*
+ * Disable the channels and let the hardware finish the transfer in progress,
+ * as a reset during a transfer can lock up the bus.
+ */
+static int dcp_wait_idle(struct dcp *sdcp)
+{
+	uint32_t stat;
+	int ret;
+
+	/* Do not let the hardware start the transfers that are waiting. */
+	writel(MXS_DCP_CHANNELCTRL_ENABLE_CHANNEL_MASK,
+	       sdcp->base + MXS_DCP_CHANNELCTRL + STMP_OFFSET_REG_CLR);
+
+	ret = readl_poll_timeout_atomic(sdcp->base + MXS_DCP_STAT, stat,
+					!(stat & MXS_DCP_STAT_CUR_CHANNEL_MASK),
+					1, 1000);
+	if (ret)
+		dev_err(sdcp->dev, "Transfer still in progress (DCP_STAT=0x%08x)\n",
+			stat);
+
+	return ret;
+}
+
+static int dcp_init_hw(struct dcp *sdcp)
+{
+	int i, ret;
+
+	/* Restart the DCP block. */
+	ret = stmp_reset_block(sdcp->base);
+	if (ret)
+		return ret;
+
+	/* Initialize control register. */
+	writel(MXS_DCP_CTRL_GATHER_RESIDUAL_WRITES |
+	       MXS_DCP_CTRL_ENABLE_CONTEXT_CACHING | 0xf,
+	       sdcp->base + MXS_DCP_CTRL);
+
+	/* Enable all DCP DMA channels. */
+	writel(MXS_DCP_CHANNELCTRL_ENABLE_CHANNEL_MASK,
+	       sdcp->base + MXS_DCP_CHANNELCTRL);
+
+	/*
+	 * We do not enable context switching. Give the context buffer a
+	 * pointer to an illegal address so if context switching is
+	 * inadvertantly enabled, the DCP will return an error instead of
+	 * trashing good memory. The DCP DMA cannot access ROM, so any ROM
+	 * address will do.
+	 */
+	writel(0xffff0000, sdcp->base + MXS_DCP_CONTEXT);
+	for (i = 0; i < DCP_MAX_CHANS; i++)
+		writel(0xffffffff, sdcp->base + MXS_DCP_CH_N_STAT_CLR(i));
+	writel(0xffffffff, sdcp->base + MXS_DCP_STAT_CLR);
+
+	return 0;
+}
+
+/*
+ * Fail all requests being processed and reset the hardware after a transfer
+ * has not finished in time. Called with the lock held.
+ */
+static void dcp_recover(struct dcp *sdcp, int err, struct dcp_done *done)
+{
+	int chan, ret;
+
+	for (chan = 0; chan < DCP_MAX_CHANS; chan++) {
+		if (sdcp->chan[chan].ops)
+			dcp_chan_fail(sdcp, chan, err, done);
+	}
+
+	ret = dcp_wait_idle(sdcp);
+
+	/*
+	 * The interrupt handler must not report a transfer finished before
+	 * the reset to the BH work after it. Without a successful reset, the
+	 * channels stay disabled, the next transfers fail and it is tried
+	 * again.
+	 */
+	spin_lock_irq(&sdcp->irq_lock);
+	if (!ret)
+		ret = dcp_init_hw(sdcp);
+	sdcp->reset_failed = ret;
+	sdcp->irq_stat = 0;
+	spin_unlock_irq(&sdcp->irq_lock);
+
+	if (ret)
+		dev_err(sdcp->dev, "Failed reset\n");
+}
+
+static void mxs_dcp_done_work(struct work_struct *work)
+{
+	struct dcp *sdcp = container_of(work, struct dcp, done_work);
+	struct dcp_done done = { };
+	struct dcp_channel *ch;
+	unsigned int finished = 0;
+	uint32_t stat;
+	int chan, ret, err = 0;
+
+	spin_lock(&sdcp->lock);
+
+	spin_lock_irq(&sdcp->irq_lock);
+	stat = sdcp->irq_stat;
+	sdcp->irq_stat = 0;
+	spin_unlock_irq(&sdcp->irq_lock);
+
+	/* No transfer is started before all channels have been checked. */
+	for (chan = 0; chan < DCP_MAX_CHANS; chan++) {
+		if (!sdcp->chan[chan].busy)
+			continue;
+
+		ret = dcp_chan_check(sdcp, chan, stat);
+		if (!ret)
+			finished |= BIT(chan);
+		else if (ret == -EIO)
+			dcp_chan_fail(sdcp, chan, ret, &done);
+		else if (ret != -EINPROGRESS)
+			err = ret;
+	}
+
+	/* After a failed reset, the status can only belong to an old transfer. */
+	if (!err && sdcp->reset_failed)
+		err = -EIO;
+
+	if (err) {
+		dcp_recover(sdcp, err, &done);
+	} else {
+		for (chan = 0; chan < DCP_MAX_CHANS; chan++) {
+			if (finished & BIT(chan))
+				dcp_chan_done(sdcp, chan, &done);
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
+			mod_timer(&ch->timer, ch->started +
+				  msecs_to_jiffies(DCP_TIMEOUT_MS));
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
+	struct dcp_channel *ch;
+	int ret = -EINPROGRESS;
+
+	/* A transform can still exist after a failed probe. */
+	if (unlikely(!sdcp))
+		return -ENODEV;
+
+	ch = &sdcp->chan[chan];
+
+	spin_lock_bh(&sdcp->lock);
+
+	if (unlikely(sdcp->dead)) {
+		ret = -ENODEV;
+	} else if (ch->req || ch->queue.qlen || ch->count == DCP_NR_SLOTS) {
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
@@ -217,8 +589,6 @@ static int mxs_dcp_run_aes(struct dcp_async_ctx *actx,
 
 	if (rctx->enc)
 		desc->control0 |= MXS_DCP_CONTROL0_CIPHER_ENCRYPT;
-	if (init)
-		desc->control0 |= MXS_DCP_CONTROL0_CIPHER_INIT;
 
 	desc->control1 = MXS_DCP_CONTROL1_CIPHER_SELECT_AES128;
 
@@ -227,167 +597,64 @@ static int mxs_dcp_run_aes(struct dcp_async_ctx *actx,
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
@@ -415,7 +682,6 @@ static int mxs_dcp_aes_enqueue(struct skcipher_request *req, int enc, int ecb)
 	struct crypto_async_request *arq = &req->base;
 	struct dcp_async_ctx *actx = crypto_tfm_ctx(arq->tfm);
 	struct dcp_aes_req_ctx *rctx = skcipher_request_ctx(req);
-	int ret;
 
 	if (!req->cryptlen)
 		return 0;
@@ -423,17 +689,14 @@ static int mxs_dcp_aes_enqueue(struct skcipher_request *req, int enc, int ecb)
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
@@ -618,39 +881,131 @@ static struct skcipher_alg dcp_aes_algs[] = {
 static irqreturn_t mxs_dcp_irq(int irq, void *context)
 {
 	struct dcp *sdcp = context;
+	unsigned long flags;
 	uint32_t stat;
-	int i;
+
+	/*
+	 * The status is shared by both interrupt lines, a finished transfer
+	 * must be reported to the BH work exactly once.
+	 */
+	spin_lock_irqsave(&sdcp->irq_lock, flags);
 
 	stat = readl(sdcp->base + MXS_DCP_STAT);
 	stat &= MXS_DCP_STAT_IRQ_MASK;
+
+	/* Clear the interrupts. */
+	if (stat)
+		writel(stat, sdcp->base + MXS_DCP_STAT_CLR);
+
+	sdcp->irq_stat |= stat;
+
+	spin_unlock_irqrestore(&sdcp->irq_lock, flags);
+
 	if (!stat)
 		return IRQ_NONE;
 
-	/* Clear the interrupts. */
-	writel(stat, sdcp->base + MXS_DCP_STAT_CLR);
-
-	/* Complete the DMA requests that finished. */
-	for (i = 0; i < DCP_MAX_CHANS; i++)
-		if (stat & (1 << i))
-			complete(&sdcp->completion[i]);
+	/* Let the BH work process the finished transfers. */
+	queue_work(system_bh_wq, &sdcp->done_work);
 
 	return IRQ_HANDLED;
 }
 
+/* Fail the requests in the queue of the channel. */
+static void dcp_chan_drain(struct dcp_channel *ch, int err)
+{
+	struct crypto_async_request *backlog, *req;
+
+	for (;;) {
+		backlog = crypto_get_backlog(&ch->queue);
+		req = crypto_dequeue_request(&ch->queue);
+		if (!req)
+			break;
+
+		if (backlog)
+			crypto_request_complete(backlog, -EINPROGRESS);
+		crypto_request_complete(req, err);
+	}
+}
+
+/*
+ * Stop the deferred processing of the transfers and the hardware and fail
+ * the requests that have not been finished.
+ */
+static void mxs_dcp_quiesce(struct dcp *sdcp)
+{
+	struct dcp_done done = { };
+	int chan;
+
+	/* Do not accept new requests. */
+	spin_lock_bh(&sdcp->lock);
+	sdcp->dead = true;
+	spin_unlock_bh(&sdcp->lock);
+
+	/* Nothing else uses the channels and the hardware after this. */
+	disable_irq(sdcp->irq[0]);
+	disable_irq(sdcp->irq[1]);
+	for (chan = 0; chan < DCP_MAX_CHANS; chan++) {
+		if (sdcp->chan[chan].ops)
+			timer_shutdown_sync(&sdcp->chan[chan].timer);
+	}
+	cancel_work_sync(&sdcp->done_work);
+
+	spin_lock_bh(&sdcp->lock);
+
+	/* The memory is going to be freed, so reset the block in any case. */
+	dcp_wait_idle(sdcp);
+	stmp_reset_block(sdcp->base);
+
+	for (chan = 0; chan < DCP_MAX_CHANS; chan++) {
+		if (sdcp->chan[chan].ops)
+			dcp_chan_fail(sdcp, chan, -ENODEV, &done);
+	}
+
+	spin_unlock_bh(&sdcp->lock);
+
+	local_bh_disable();
+	dcp_done_complete(&done);
+	for (chan = 0; chan < DCP_MAX_CHANS; chan++) {
+		if (sdcp->chan[chan].ops)
+			dcp_chan_drain(&sdcp->chan[chan], -ENODEV);
+	}
+	local_bh_enable();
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
 	struct dcp *sdcp = NULL;
-	int i, ret;
+	int ret;
 	int dcp_vmi_irq, dcp_irq;
 
 	if (global_sdcp) {
@@ -675,12 +1030,43 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 	if (IS_ERR(sdcp->base))
 		return PTR_ERR(sdcp->base);
 
-	for (i = 0; i < DCP_MAX_CHANS; i++) {
-		spin_lock_init(&sdcp->lock[i]);
-		init_completion(&sdcp->completion[i]);
-		crypto_init_queue(&sdcp->queue[i], 50);
+	spin_lock_init(&sdcp->lock);
+	spin_lock_init(&sdcp->irq_lock);
+	INIT_WORK(&sdcp->done_work, mxs_dcp_done_work);
+	sdcp->irq[0] = dcp_vmi_irq;
+	sdcp->irq[1] = dcp_irq;
+
+	/* Allocate coherent helper block. */
+	sdcp->coh = dmam_alloc_coherent(dev, sizeof(*sdcp->coh),
+					&sdcp->coh_phys, GFP_KERNEL);
+	if (!sdcp->coh)
+		return -ENOMEM;
+
+	/* The output buffer is synchronized for each transfer. */
+	sdcp->aes_out_buf = dma_alloc_noncoherent(dev, DCP_NR_SLOTS * DCP_BUF_SZ,
+						  &sdcp->aes_out_phys,
+						  DMA_FROM_DEVICE, GFP_KERNEL);
+	if (!sdcp->aes_out_buf)
+		return -ENOMEM;
+
+	ret = devm_add_action_or_reset(dev, mxs_dcp_free_out_buf, sdcp);
+	if (ret)
+		return ret;
+
+	mxs_dcp_init_chan(sdcp, DCP_CHAN_CRYPTO, &mxs_dcp_aes_ops);
+
+	/* DCP clock is optional, only used on some SOCs */
+	sdcp->dcp_clk = devm_clk_get_optional_enabled(dev, "dcp");
+	if (IS_ERR(sdcp->dcp_clk))
+		return PTR_ERR(sdcp->dcp_clk);
+
+	ret = dcp_init_hw(sdcp);
+	if (ret) {
+		dev_err(dev, "Failed reset\n");
+		return ret;
 	}
 
+	/* No interrupt can be pending after the reset of the block. */
 	ret = devm_request_irq(dev, dcp_vmi_irq, mxs_dcp_irq, 0,
 			       "dcp-vmi-irq", sdcp);
 	if (ret)
@@ -691,69 +1077,10 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	/* Allocate coherent helper block. */
-	sdcp->coh = dmam_alloc_coherent(dev, sizeof(*sdcp->coh),
-					&sdcp->coh_phys, GFP_KERNEL);
-	if (!sdcp->coh)
-		return -ENOMEM;
-
-	/* The output buffer is synchronized for each transfer. */
-	sdcp->aes_out_buf = dma_alloc_noncoherent(dev, DCP_BUF_SZ,
-						  &sdcp->aes_out_phys,
-						  DMA_FROM_DEVICE, GFP_KERNEL);
-	if (!sdcp->aes_out_buf)
-		return -ENOMEM;
-
-	ret = devm_add_action_or_reset(dev, mxs_dcp_free_out_buf, sdcp);
-	if (ret)
-		return ret;
-
-	/* DCP clock is optional, only used on some SOCs */
-	sdcp->dcp_clk = devm_clk_get_optional_enabled(dev, "dcp");
-	if (IS_ERR(sdcp->dcp_clk))
-		return PTR_ERR(sdcp->dcp_clk);
-
-	/* Restart the DCP block. */
-	ret = stmp_reset_block(sdcp->base);
-	if (ret) {
-		dev_err(dev, "Failed reset\n");
-		return ret;
-	}
-
-	/* Initialize control register. */
-	writel(MXS_DCP_CTRL_GATHER_RESIDUAL_WRITES |
-	       MXS_DCP_CTRL_ENABLE_CONTEXT_CACHING | 0xf,
-	       sdcp->base + MXS_DCP_CTRL);
-
-	/* Enable all DCP DMA channels. */
-	writel(MXS_DCP_CHANNELCTRL_ENABLE_CHANNEL_MASK,
-	       sdcp->base + MXS_DCP_CHANNELCTRL);
-
-	/*
-	 * We do not enable context switching. Give the context buffer a
-	 * pointer to an illegal address so if context switching is
-	 * inadvertantly enabled, the DCP will return an error instead of
-	 * trashing good memory. The DCP DMA cannot access ROM, so any ROM
-	 * address will do.
-	 */
-	writel(0xffff0000, sdcp->base + MXS_DCP_CONTEXT);
-	for (i = 0; i < DCP_MAX_CHANS; i++)
-		writel(0xffffffff, sdcp->base + MXS_DCP_CH_N_STAT_CLR(i));
-	writel(0xffffffff, sdcp->base + MXS_DCP_STAT_CLR);
-
 	global_sdcp = sdcp;
 
 	platform_set_drvdata(pdev, sdcp);
 
-	/* Create the AES handler thread. */
-	sdcp->thread[DCP_CHAN_CRYPTO] = kthread_run(dcp_chan_thread_aes,
-						    NULL, "mxs_dcp_chan/aes");
-	if (IS_ERR(sdcp->thread[DCP_CHAN_CRYPTO])) {
-		dev_err(dev, "Error starting AES thread!\n");
-		ret = PTR_ERR(sdcp->thread[DCP_CHAN_CRYPTO]);
-		return ret;
-	}
-
 	/* Register the various crypto algorithms. */
 	sdcp->caps = readl(sdcp->base + MXS_DCP_CAPABILITY1);
 
@@ -763,14 +1090,15 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 		if (ret) {
 			/* Failed to register algorithm. */
 			dev_err(dev, "Failed to register AES crypto!\n");
-			goto err_destroy_aes_thread;
+			goto err_clear_global;
 		}
 	}
 
 	return 0;
 
-err_destroy_aes_thread:
-	kthread_stop(sdcp->thread[DCP_CHAN_CRYPTO]);
+err_clear_global:
+	mxs_dcp_quiesce(sdcp);
+	global_sdcp = NULL;
 
 	return ret;
 }
@@ -782,7 +1110,7 @@ static void mxs_dcp_remove(struct platform_device *pdev)
 	if (sdcp->caps & MXS_DCP_CAPABILITY1_AES128)
 		crypto_unregister_skciphers(dcp_aes_algs, ARRAY_SIZE(dcp_aes_algs));
 
-	kthread_stop(sdcp->thread[DCP_CHAN_CRYPTO]);
+	mxs_dcp_quiesce(sdcp);
 
 	platform_set_drvdata(pdev, NULL);
 
-- 
2.43.0

