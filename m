Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798203186;
	b=4RT6ZFwpxBxZz2aqpqPwxwRdFPq/bh7LDd2fLAj0gIgFRCpfAhvE8RcfIGyIXClj475a
	 gYdc+/RvOyYB6+nSy/7+fEl7mOLoYnqSw0wxt+VU57rt0DORiIMk8zKSrxViAlfP3UbcC
	 5cqQ16HdOgHP/ne6NR0lEBt+iRgzm8tsXk8mvAFsBi/to93yRzTFQze1Qh+Pn5Ae5CVfg
	 xSnnZV8vIwEbcnaILU7XR1g+j7zLlDENMy53U7NANtlhwKAm//GhXXMc4sVq8+A36GvDZ
	 r0mao3p8ondmtdU+sYGDx1/HTM4mutRQd4+MlMcnyUusaa51tm3MWDp34ildnhEWaIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798203186;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LFtdIJDeMcPpIPfnoWzTdQhs5NcWOyCPXHx8oKLK6pc=;
	b=WW/LbwYsFZ108CIjtgYf11CG+jeChL4R6D26OGyDt2tAOcCHG373sJHCCULjBduzD+sI
	 eQdNkm0RmqCZ9BEr3SjYOmsgx8VJViKDZzYe0jwpg1BwXnSGBjTJQdCYznK/LTo6LZLq6
	 UR7TnvMIHZuCqjrjzWbdOv4oZwnyvIC5pNtuddUPcKCtX2Pi+3hzSd2QXYtLW6itOEp8Q
	 zK0kXPNSelSK/Dd29SygS42ds556ZuWMHImSgSXHvVKUan99TQPjYiTQq6EeHroWyxb95
	 HeVU2hl1co66iYrlnWndQhmP4RinyY7k6EMiG24nO7ul+JiGg33CcAoUy7a88WqUV9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=email.cz;
	spf=pass smtp.mailfrom=email.cz;
	dkim=pass header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=Xq82Nh1F;
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD240606A31A;
	Fri, 25 Dec 2026 12:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD240606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=email.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=Xq82Nh1F
Received: from email.seznam.cz
	by smtpc-mxd-6d8fb8bb44-lmf29
	(smtpc-mxd-6d8fb8bb44-lmf29 [2a02:598:96:8a00::1200:713])
	id 07177c6ff9e3cec50799f277;
	Fri, 25 Dec 2026 13:52:45 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798203165; bh=LFtdIJDeMcPpIPfnoWzTdQhs5NcWOyCPXHx8oKLK6pc=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=Xq82Nh1FJxGN6BQItiPcIB22/K5RwtIXJw19DvOy9hO8OZKQufCUaCTThdTB6+n/T
	 HJJGwTTQMIDbn7bTR06FiTDrk+EpGbrRdV+PHVvADb/gp4oD0AKuIGnvuBr8o1rbgj
	 H4mfnMS065Z3Vrgj3unDEb/bBrf9RrLZ5fx39EO4ujlHORumCmR+J1bMIim8IZvncJ
	 qbSLWBNdUGnXUsGwuJ4FijRJRk3A6ktFrgpGnxZ/ZyJt2K4fP38TTTOVdMpDBpH7vi
	 bZxqnIXJmBOv5kGm1aIaoNxkkHDeGfcF7bnpKe9hOj2N+9wk8CbqTNAX+p4uh2GWTu
	 ALs/Dp4+tF/MA==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-bx6cb (szn-email-smtpd/2.1.9) with ESMTPSA
	id 0f5b1143-0964-49ee-b909-eede8fd76bb4;
	Fri, 25 Dec 2026 13:52:06 +0100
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
Subject: [PATCH v3 4/6] crypto: mxs-dcp - Do not map the bounce buffers for each transfer
Date: Fri, 25 Dec 2026 13:48:35 +0100
Message-ID: <20261225124926.3025114-5-tomaspaukrt@email.cz>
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

The descriptor, the payload and the bounce buffers are mapped and
unmapped for each transfer, so the cache lines of the whole 4 KB bounce
buffers are cleaned or invalidated for every transfer, even if only a
single block is processed.

Allocate the descriptors, the payload and the input buffer, which the
CPU mostly writes, as coherent memory. As reading uncached memory is
slow, allocate the output buffer once as non-coherent memory, which is
synchronized for the length of each transfer only.

This also removes the error handling of the mappings and the manual
alignment of the coherent block.

Measured on i.MX6ULL with one request in flight (throughput and CPU
time per request):

                   before               after
  AES-CBC 1424 B   24.1 MB/s, 30.0 us   27.0 MB/s, 23.8 us
  AES-CBC 4096 B   35.2 MB/s, 35.5 us   37.1 MB/s, 29.4 us

Signed-off-by: Tomas Paukrt <tomaspaukrt@email.cz>
---
 drivers/crypto/mxs-dcp.c | 98 ++++++++++++++++++----------------------
 1 file changed, 45 insertions(+), 53 deletions(-)

diff --git a/drivers/crypto/mxs-dcp.c b/drivers/crypto/mxs-dcp.c
index 18587da454e1..0e9eb81ac8a3 100644
--- a/drivers/crypto/mxs-dcp.c
+++ b/drivers/crypto/mxs-dcp.c
@@ -24,8 +24,6 @@
 #define DCP_MAX_CHANS	4
 #define DCP_BUF_SZ	PAGE_SIZE
 
-#define DCP_ALIGNMENT	64
-
 /* DCP DMA descriptor. */
 struct dcp_dma_desc {
 	uint32_t	next_cmd_addr;
@@ -41,7 +39,6 @@ struct dcp_dma_desc {
 /* Coherent aligned block for bounce buffering. */
 struct dcp_coherent_block {
 	uint8_t			aes_in_buf[DCP_BUF_SZ];
-	uint8_t			aes_out_buf[DCP_BUF_SZ];
 
 	uint8_t			aes_key[2 * AES_KEYSIZE_128];
 
@@ -55,6 +52,9 @@ struct dcp {
 	uint32_t			caps;
 
 	struct dcp_coherent_block	*coh;
+	dma_addr_t			coh_phys;
+	uint8_t				*aes_out_buf;
+	dma_addr_t			aes_out_phys;
 
 	struct completion		completion[DCP_MAX_CHANS];
 	spinlock_t			lock[DCP_MAX_CHANS];
@@ -137,20 +137,19 @@ static struct dcp *global_sdcp;
 
 #define MXS_DCP_CONTROL1_KEY_SELECT_SHIFT	8
 
+/* DMA address of a member of the coherent block. */
+static dma_addr_t dcp_phys(struct dcp *sdcp, void *p)
+{
+	return sdcp->coh_phys + ((uint8_t *)p - (uint8_t *)sdcp->coh);
+}
+
 static int mxs_dcp_start_dma(struct dcp_async_ctx *actx)
 {
-	int dma_err;
 	struct dcp *sdcp = global_sdcp;
 	const int chan = actx->chan;
 	uint32_t stat;
 	unsigned long ret;
 	struct dcp_dma_desc *desc = &sdcp->coh->desc[actx->chan];
-	dma_addr_t desc_phys = dma_map_single(sdcp->dev, desc, sizeof(*desc),
-					      DMA_TO_DEVICE);
-
-	dma_err = dma_mapping_error(sdcp->dev, desc_phys);
-	if (dma_err)
-		return dma_err;
 
 	reinit_completion(&sdcp->completion[chan]);
 
@@ -158,7 +157,7 @@ static int mxs_dcp_start_dma(struct dcp_async_ctx *actx)
 	writel(0xffffffff, sdcp->base + MXS_DCP_CH_N_STAT_CLR(chan));
 
 	/* Load the DMA descriptor. */
-	writel(desc_phys, sdcp->base + MXS_DCP_CH_N_CMDPTR(chan));
+	writel(dcp_phys(sdcp, desc), sdcp->base + MXS_DCP_CH_N_CMDPTR(chan));
 
 	/* Increment the semaphore to start the DMA transfer. */
 	writel(1, sdcp->base + MXS_DCP_CH_N_SEMA(chan));
@@ -178,8 +177,6 @@ static int mxs_dcp_start_dma(struct dcp_async_ctx *actx)
 		return -EINVAL;
 	}
 
-	dma_unmap_single(sdcp->dev, desc_phys, sizeof(*desc), DMA_TO_DEVICE);
-
 	return 0;
 }
 
@@ -189,7 +186,7 @@ static int mxs_dcp_start_dma(struct dcp_async_ctx *actx)
 static int mxs_dcp_run_aes(struct dcp_async_ctx *actx,
 			   struct skcipher_request *req, int init)
 {
-	dma_addr_t key_phys, src_phys, dst_phys;
+	dma_addr_t key_phys;
 	struct dcp *sdcp = global_sdcp;
 	struct dcp_dma_desc *desc = &sdcp->coh->desc[actx->chan];
 	struct dcp_aes_req_ctx *rctx = skcipher_request_ctx(req);
@@ -197,31 +194,13 @@ static int mxs_dcp_run_aes(struct dcp_async_ctx *actx,
 	int ret;
 
 	if (key_referenced)
-		key_phys = dma_map_single(sdcp->dev, sdcp->coh->aes_key + AES_KEYSIZE_128,
-					  AES_KEYSIZE_128, DMA_TO_DEVICE);
+		key_phys = dcp_phys(sdcp, sdcp->coh->aes_key + AES_KEYSIZE_128);
 	else
-		key_phys = dma_map_single(sdcp->dev, sdcp->coh->aes_key,
-					  2 * AES_KEYSIZE_128, DMA_TO_DEVICE);
-	ret = dma_mapping_error(sdcp->dev, key_phys);
-	if (ret)
-		return ret;
-
-	src_phys = dma_map_single(sdcp->dev, sdcp->coh->aes_in_buf,
-				  DCP_BUF_SZ, DMA_TO_DEVICE);
-	ret = dma_mapping_error(sdcp->dev, src_phys);
-	if (ret)
-		goto err_src;
-
-	dst_phys = dma_map_single(sdcp->dev, sdcp->coh->aes_out_buf,
-				  DCP_BUF_SZ, DMA_FROM_DEVICE);
-	ret = dma_mapping_error(sdcp->dev, dst_phys);
-	if (ret)
-		goto err_dst;
+		key_phys = dcp_phys(sdcp, sdcp->coh->aes_key);
 
 	if (actx->fill % AES_BLOCK_SIZE) {
 		dev_err(sdcp->dev, "Invalid block size!\n");
-		ret = -EINVAL;
-		goto aes_done_run;
+		return -EINVAL;
 	}
 
 	/* Fill in the DMA descriptor. */
@@ -252,25 +231,21 @@ static int mxs_dcp_run_aes(struct dcp_async_ctx *actx,
 		desc->control1 |= sdcp->coh->aes_key[0] << MXS_DCP_CONTROL1_KEY_SELECT_SHIFT;
 
 	desc->next_cmd_addr = 0;
-	desc->source = src_phys;
-	desc->destination = dst_phys;
+	desc->source = dcp_phys(sdcp, sdcp->coh->aes_in_buf);
+	desc->destination = sdcp->aes_out_phys;
 	desc->size = actx->fill;
 	desc->payload = key_phys;
 	desc->status = 0;
 
+	/* Only the used part of the output buffer is synchronized. */
+	dma_sync_single_for_device(sdcp->dev, sdcp->aes_out_phys, actx->fill,
+				   DMA_FROM_DEVICE);
+
 	ret = mxs_dcp_start_dma(actx);
 
-aes_done_run:
-	dma_unmap_single(sdcp->dev, dst_phys, DCP_BUF_SZ, DMA_FROM_DEVICE);
-err_dst:
-	dma_unmap_single(sdcp->dev, src_phys, DCP_BUF_SZ, DMA_TO_DEVICE);
-err_src:
-	if (key_referenced)
-		dma_unmap_single(sdcp->dev, key_phys, AES_KEYSIZE_128,
-				 DMA_TO_DEVICE);
-	else
-		dma_unmap_single(sdcp->dev, key_phys, 2 * AES_KEYSIZE_128,
-				 DMA_TO_DEVICE);
+	dma_sync_single_for_cpu(sdcp->dev, sdcp->aes_out_phys, actx->fill,
+				DMA_FROM_DEVICE);
+
 	return ret;
 }
 
@@ -288,7 +263,7 @@ static int mxs_dcp_aes_block_crypt(struct crypto_async_request *arq)
 
 	const int out_off = DCP_BUF_SZ;
 	uint8_t *in_buf = sdcp->coh->aes_in_buf;
-	uint8_t *out_buf = sdcp->coh->aes_out_buf;
+	uint8_t *out_buf = sdcp->aes_out_buf;
 
 	uint32_t dst_off = 0;
 	uint8_t *src_buf = NULL;
@@ -662,6 +637,15 @@ static irqreturn_t mxs_dcp_irq(int irq, void *context)
 	return IRQ_HANDLED;
 }
 
+static void mxs_dcp_free_out_buf(void *data)
+{
+	struct dcp *sdcp = data;
+
+	dma_free_noncoherent(sdcp->dev, DCP_BUF_SZ,
+			     sdcp->aes_out_buf, sdcp->aes_out_phys,
+			     DMA_FROM_DEVICE);
+}
+
 static int mxs_dcp_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -708,13 +692,21 @@ static int mxs_dcp_probe(struct platform_device *pdev)
 		return ret;
 
 	/* Allocate coherent helper block. */
-	sdcp->coh = devm_kzalloc(dev, sizeof(*sdcp->coh) + DCP_ALIGNMENT,
-				   GFP_KERNEL);
+	sdcp->coh = dmam_alloc_coherent(dev, sizeof(*sdcp->coh),
+					&sdcp->coh_phys, GFP_KERNEL);
 	if (!sdcp->coh)
 		return -ENOMEM;
 
-	/* Re-align the structure so it fits the DCP constraints. */
-	sdcp->coh = PTR_ALIGN(sdcp->coh, DCP_ALIGNMENT);
+	/* The output buffer is synchronized for each transfer. */
+	sdcp->aes_out_buf = dma_alloc_noncoherent(dev, DCP_BUF_SZ,
+						  &sdcp->aes_out_phys,
+						  DMA_FROM_DEVICE, GFP_KERNEL);
+	if (!sdcp->aes_out_buf)
+		return -ENOMEM;
+
+	ret = devm_add_action_or_reset(dev, mxs_dcp_free_out_buf, sdcp);
+	if (ret)
+		return ret;
 
 	/* DCP clock is optional, only used on some SOCs */
 	sdcp->dcp_clk = devm_clk_get_optional_enabled(dev, "dcp");
-- 
2.43.0

