Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.78.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203723;
	b=30ESBaqrYTqnY08NBiZml7I0RheRIbCgoRigZYA6Ut7Z6Bgu0ejI1JooJs/hIRqVNo/0
	 B5KNMha/bqkb9rdeE+dYaLfz28PpAFpoY80aEKjlb1ZH0VaSejg522oHHfU5crx+SI1AB
	 pXBX9ijo+McnXbciMc/0hIvuqP6rooxNAZsAW2q5JaDqAY0N8ys+wwLvENIdYVGMimiiw
	 fjppllN5m/hX1+e7fvAsx8/nxVA5qPkoD9nFCfhEZZaM+sGIslKE+tSWCKBJSdgk9utM1
	 jQ3XngR5Cb5B08os2zL0afCu6dbTtDjPeUPbKBzvY62hPBIEsuAsz8+RFCUz7Ffsp1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203723;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qk+XOfb2DY3B2gBYWPVY1MDNIIxCeG4zbgEN5Z/nnM4=;
	b=XH4dhCv+DiaBNo6/M0I30ErVXbJS4zbqkxa12xju8oIGxaGIEJqHmTxP2cQ7ZT6SJLqW
	 reRcZYL+Mw+1kGYS5CsFvgLMiCzSPc/z457xugUSE05ASuSWTKxaGBlmgY5W6kfr+Knh8
	 u4IaqgkNCV4Wm1krAEEGcgUEQIbrVXEHqBnmUbRYu1anWO6adgd7cDHTPqZb5NuuE/Brq
	 XtWRrtN8K4wLYFspxxc9ImbDtonepAjLMlocuxeXsGMXFVAjnkfNQAWrFsOJFn28PHEd2
	 NrFAjulkd16rWgPivQn3cPbHTzmjXHT6CxtjTacgrzpY8Bf7xkFpCGNcYwZnZdH2UGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=DO4RiBt6;
	arc=none smtp.remote-ip=77.75.78.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.78.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CCC6606A31D;
	Sun, 13 Dec 2026 23:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CCC6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=DO4RiBt6
Received: from email.seznam.cz
	by smtpc-mxd-6df5d499bc-nvfvc
	(smtpc-mxd-6df5d499bc-nvfvc [2a02:598:128:8a00::1000:a0f])
	id 5a9ccec3a4687c695a1240db;
	Mon, 14 Dec 2026 00:15:07 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797203707; bh=qk+XOfb2DY3B2gBYWPVY1MDNIIxCeG4zbgEN5Z/nnM4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=DO4RiBt6DtiIkboA66lC5MDQmlNt8u4xp4SAYNzctTetTrFrdJ4hV41hOzUVZG2DH
	 +BjFKWTVv3Joc/i6GWkP7Yq3tABxw1RD+HVZ+AttjuyF8fLxjeo8GJe2vFTjNG6v66
	 asY+FxtwZDksmdvusK82FFRCnJtaUutwvoxpNSvZF0oVFlXX6NLEKADd5iSvWXczJI
	 ggnxvQgj7tSwZPm9TFy25YZgBbI4UKCYFiO0WISDvMn1WD9xc1W+GvUPHkabbskDmJ
	 zg9sA0Sx1hNy2O6C+cxnEv3fpS2cmgn643Su6EdQbnSkvdGSeatbuEV5zUgx9dtxf6
	 8JVAIZOvg32eQ==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-d844dc688-h68zn (szn-email-smtpd/2.1.8) with ESMTPA
	id 92777926-f373-436d-a5dc-d2efdf33ca27;
	Mon, 14 Dec 2026 00:14:25 +0100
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
Subject: [PATCH 6/6] crypto: mxs-dcp - Reset the block after an error
Date: Mon, 14 Dec 2026 00:11:32 +0100
Message-ID: <20261213231310.397182-7-tomaspaukrt@email.cz>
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

After an error, a channel stays in the error state and all following
transfers of the channel fail until the block is reset. After a timeout,
the hardware may even still be processing the transfer.

Reset the block after an error or a timeout and fail all requests being
processed, as the reset aborts the transfers of all channels. Forget the
interrupts of the aborted transfers.

A reset during a transfer can lock up the bus and hang the system, so
wait for the running transfer of the other channel to finish before the
block is reset.

Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
---
 drivers/crypto/mxs-dcp.c | 93 +++++++++++++++++++++++++++++-----------
 1 file changed, 69 insertions(+), 24 deletions(-)

diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index 53b3c400558c..1d0af82d7524 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -8,6 +8,7 @@
 #include <linux/dma-mapping.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/of.h>
@@ -197,6 +198,7 @@ static struct dcp *global_sdcp;
 #define MXS_DCP_STAT				0x10
 #define MXS_DCP_STAT_CLR			0x18
 #define MXS_DCP_STAT_IRQ_MASK			0xf
+#define MXS_DCP_STAT_CUR_CHANNEL_MASK		(0xf << 24)
 
 #define MXS_DCP_CHANNELCTRL			0x20
 #define MXS_DCP_CHANNELCTRL_ENABLE_CHANNEL_MASK	0xff
@@ -380,13 +382,72 @@ static void dcp_chan_fail(struct dcp *sdcp, int chan, int err,
 	ch->busy = false;
 }
 
+static int dcp_init_hw(struct dcp *sdcp)
+{
+	int i, ret;
+
+	/* Restart the DCP block. */
+	ret = stmp_reset_block(sdcp->base);
+	if (ret)
+		return ret;
+
+	/*
+	 * Initialize control register. The hardware has to save and restore
+	 * the contexts of the channels in memory, so that the state of the
+	 * hash can be saved and restored by the driver.
+	 */
+	writel(MXS_DCP_CTRL_GATHER_RESIDUAL_WRITES |
+	       MXS_DCP_CTRL_ENABLE_CONTEXT_SWITCHING | 0xf,
+	       sdcp->base + MXS_DCP_CTRL);
+
+	/* Enable all DCP DMA channels. */
+	writel(MXS_DCP_CHANNELCTRL_ENABLE_CHANNEL_MASK,
+	       sdcp->base + MXS_DCP_CHANNELCTRL);
+
+	writel(dcp_phys(sdcp, sdcp->coh->context), sdcp->base + MXS_DCP_CONTEXT);
+	for (i = 0; i < DCP_MAX_CHANS; i++)
+		writel(0xffffffff, sdcp->base + MXS_DCP_CH_N_STAT_CLR(i));
+	writel(0xffffffff, sdcp->base + MXS_DCP_STAT_CLR);
+
+	return 0;
+}
+
+/*
+ * Fail all requests being processed and reset the hardware, which stays in
+ * the error state otherwise. Called with the lock held.
+ */
+static void dcp_recover(struct dcp *sdcp, int err, struct dcp_done *done)
+{
+	uint32_t stat;
+	int chan;
+
+	for (chan = 0; chan < DCP_MAX_CHANS; chan++) {
+		if (sdcp->chan[chan].ops)
+			dcp_chan_fail(sdcp, chan, err, done);
+	}
+
+	/*
+	 * A reset during a transfer can lock up the bus, so let the transfer
+	 * of the other channel finish first.
+	 */
+	readl_poll_timeout_atomic(sdcp->base + MXS_DCP_STAT, stat,
+				  !(stat & MXS_DCP_STAT_CUR_CHANNEL_MASK),
+				  1, 1000);
+
+	if (dcp_init_hw(sdcp))
+		dev_err(sdcp->dev, "Failed reset\n");
+
+	/* Forget the interrupts of the aborted transfers. */
+	atomic_set(&sdcp->irq_stat, 0);
+}
+
 static void mxs_dcp_done_work(struct work_struct *work)
 {
 	struct dcp *sdcp = container_of(work, struct dcp, done_work);
 	struct dcp_done done = { };
 	struct dcp_channel *ch;
 	unsigned int stat;
-	int chan, ret;
+	int chan, ret, err = 0;
 
 	spin_lock(&sdcp->lock);
 
@@ -400,15 +461,18 @@ static void mxs_dcp_done_work(struct work_struct *work)
 		if (stat & BIT(chan)) {
 			ret = dcp_chan_done(sdcp, chan, &done);
 			if (ret)
-				dcp_chan_fail(sdcp, chan, ret, &done);
+				err = ret;
 		} else if (time_after_eq(jiffies, ch->started + DCP_TIMEOUT)) {
 			dev_err(sdcp->dev,
 				"Channel %i timeout (DCP_STAT=0x%08x)\n",
 				chan, readl(sdcp->base + MXS_DCP_STAT));
-			dcp_chan_fail(sdcp, chan, -ETIMEDOUT, &done);
+			err = -ETIMEDOUT;
 		}
 	}
 
+	if (err)
+		dcp_recover(sdcp, err, &done);
+
 	for (chan = 0; chan < DCP_MAX_CHANS; chan++) {
 		ch = &sdcp->chan[chan];
 		if (!ch->ops)
@@ -1133,7 +1197,7 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct dcp *sdcp = NULL;
-	int i, ret;
+	int ret;
 	int dcp_vmi_irq, dcp_irq;
 
 	if (global_sdcp) {
@@ -1196,31 +1260,12 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 	if (IS_ERR(sdcp->dcp_clk))
 		return PTR_ERR(sdcp->dcp_clk);
 
-	/* Restart the DCP block. */
-	ret = stmp_reset_block(sdcp->base);
+	ret = dcp_init_hw(sdcp);
 	if (ret) {
 		dev_err(dev, "Failed reset\n");
 		return ret;
 	}
 
-	/*
-	 * Initialize control register. The hardware has to save and restore
-	 * the contexts of the channels in memory, so that the state of the
-	 * hash can be saved and restored by the driver.
-	 */
-	writel(MXS_DCP_CTRL_GATHER_RESIDUAL_WRITES |
-	       MXS_DCP_CTRL_ENABLE_CONTEXT_SWITCHING | 0xf,
-	       sdcp->base + MXS_DCP_CTRL);
-
-	/* Enable all DCP DMA channels. */
-	writel(MXS_DCP_CHANNELCTRL_ENABLE_CHANNEL_MASK,
-	       sdcp->base + MXS_DCP_CHANNELCTRL);
-
-	writel(dcp_phys(sdcp, sdcp->coh->context), sdcp->base + MXS_DCP_CONTEXT);
-	for (i = 0; i < DCP_MAX_CHANS; i++)
-		writel(0xffffffff, sdcp->base + MXS_DCP_CH_N_STAT_CLR(i));
-	writel(0xffffffff, sdcp->base + MXS_DCP_STAT_CLR);
-
 	global_sdcp = sdcp;
 
 	platform_set_drvdata(pdev, sdcp);
-- 
2.43.0

