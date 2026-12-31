Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696408;
	b=orjUphLPnNwBh1oXOzygO1LI/9x8D3h0Nb7ifil2+O5jTgu0Upar7dTzMupnsZVHNBNf
	 z570qwx0tBG/C16EzlhcKqPJrj80kJG3A36AOqdTLXHk3uOwCoQTjwC+d/2KVe0RqaVLa
	 ctapIG9EwQyn/4squTgZVBBXtQKfp/lcpUHSQFCm9ahYc8H0pJ0kETjISTGee4gZ1WhuU
	 cWLQkcppbc6hjsGzjCiCf86aWivzxrwVltRblbki5aXefVznWxZWfLltLYDfO+UYXUGAN
	 Mko3koPQyy3qbkuSQTkohY60gAbpSsW9Ni3iWh8zH638DxJ97NLt/p2eNzxChZWgZyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nFGGCTBftXnGzk7ELFoJVm7yl4k3gkx0db+M9vCkYeQ=;
	b=jeajVtqioTFsXg+HEHLqo7mEj1SpmLKtaJyJfhHo6jy/F31pfarH39RaZsQB3t1697vj
	 mw5xNunbUYHnMBAReoF73R9R22l0+gTpTTAdK6dElSba51KNUy9kn2tAAOwixWsplw9Rg
	 MKplXI4uXvKwyLrktcxqW1X44ZnMFfqn4WATXUoxW24lS499BgQ4HtCbndiutzvgH1c8x
	 IxLS/Lrzu/sUAv+3kWAGnLyvPfhYPyh4OWTqQ4ssR+RGGiORXxouzVbTJRNmAcEayQ/Fj
	 wKGSHCr0UqE3EHlk4QwKwlOucdReXPTeTpHOGv+/r2QyfveGxDoR222zXxa8QEY7Vdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kZQMQKZW;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30E0606A31F
	for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 05:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A30E0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kZQMQKZW
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387486ad5abso14914496eec.0
        for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 21:53:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696407; x=1799301207; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nFGGCTBftXnGzk7ELFoJVm7yl4k3gkx0db+M9vCkYeQ=;
        b=kZQMQKZWYs46TrEN2+jaQPBTgN1FdulKfyxpcABTr07+bZ1/6bYAoV92QCOO6XVyyS
         3qIxqKcwaIR+tjY9qbDSWKilgJBDsiW56zdsdmtkW8Ro0AuVVQGi1W3l5I1JlPnsWtL9
         s0oanLGxbigiOJaKEzn1jgdVphLCdM1lRGeLoDGH6i2po1vzwWZA9MMA4PYq+Hkx7KwF
         D0JDO8YSqTy821G/zPkZLckkiCtAKVQNsqjSuo8oXo8aed9IAaQG5+fv3h+/ee3+aB3q
         8Xovi3ZvT6wvJN0oH2e2C+y/wrQH5oyHKfOQkmZfbNh/UBxV3ZjBwIghzP1i1oE7gSuI
         4JUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696407; x=1799301207;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nFGGCTBftXnGzk7ELFoJVm7yl4k3gkx0db+M9vCkYeQ=;
        b=o4qP4o2f7Nhsc+fcQUCRnB4FdHDgiXY1w77R9iUmJ5rY5tyeE0A6eVx1plOC7b3MGy
         55BRfymtY+KNJ2JBUQ/CMLNFUdYQRrI8zzlyc5xJ3+Q6pB2sCqjzcjhp/aqgzrirUIyv
         IUrLbRlZic235VDusB9uYDjDpcjIonZGxc+sUmPzxwTOuAUr7MKKBFwWD0QXF+jooXuB
         8C+U5iYxCSwcxBAW9mVTFtKrUsai9FE/73Ueu5P6oDZAQI+HtzswQJDcAJVB5naDVt80
         AjbhiHNMgbcvAu6XIRr4+20cbFRLLDy4OEUWnnH7BaWUwxZlBRadJ5uRks7/jLI9II07
         171g==
X-Forwarded-Encrypted: i=1; AL+hErFlimp0ZUXWuD4JiNdEjavYwT5FOpEjjSZH0mSpGiVzVWUVgCEc778mvCMwWkJVsxywdUPgPiMfIJxMbjY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEC1H2k3WTyzNhH89YpxVVbqiw3+pxOknhfMAJx6wQ50mcUV1ZB
	U9q6x3uCXRIIPd8xiuYyq/wOLAcTTLz8bCboABtpSzXHUSfwe9QLkNAz
X-Gm-Gg: AZFdTZf1Rtkv2li7Z5MVWAzhANSOoqxIy3qBal9QpFEmOCFbaePJ9k+MZwWHeNsAejB
	i041B/pCtbYhy2uhYvIfGL0LWDxT1eXT/vN2c/E7IZfhGKhGE7wM/dRDxe+lVC333YCjVMcGAH9
	Rv7lCX1uvgh/28UrsNtQWuKXlPsS+jqAKmNjJRCy19z6TUpdRLqQGEiIrfr/yOF25h3kyadCBm8
	3B36cqRHN7DGxBu9Qfb76q8OyefVcYCi+3NsDatC8GBI0hkxZ93wt6bHPjTUEPeNRy0YKJQ2F5O
	nvIqvsxNiFAnNIFCSRg1hjNiHDXckJuIafa/SYd867qxqxv5aHxyqNgAuqwOHuSdjccQGCaCIRP
	aWCv7QT4xpSmhVyOSkPjqnnpimYMW3Cxhw5HEfpnU5OTAZ2S1BOGqinLetXBoSNvurA7lrCYpl2
	s/nE0Rs/ALUkHjNzuezXGjx0HtzxmWTW2u2w1skuaDOJHzQsa+8Q54cvaEQVhThVrkMI1Puy5L+
	o8MO7edGj070ZvqaheOiCpSVgk9hEDUu7TjzCq/p5w+jkgmBPVMoggiSu94lG2I/BsuSULm2Jq/
	MzaLFTEBYr1jeKGfY3X6DwIJhGp3NV5M6dF+CX5VGwSiTCfVImyvIFe3
X-Received: by 2002:a05:7300:2d06:b0:389:cc60:a569 with SMTP id 5a478bee46e88-38b180cdf07mr46249320eec.3.1798696406520;
        Wed, 30 Dec 2026 21:53:26 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm72402279eec.23.2026.12.30.21.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:53:26 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: Corentin Labbe <clabbe.montjoie@gmail.com>,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH v2] crypto: atmel - quiesce hardware and free IRQ on remove and probe error
Date: Thu, 31 Dec 2026 13:53:19 +0800
Message-ID: <20261231055319.2177693-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

atmel-aes, atmel-sha, and atmel-tdes all register an IRQF_SHARED
interrupt via devm_request_irq() before acquiring their clocks,
buffers, and DMA channels, and none of them frees the IRQ before
tasklet_kill(), DMA cleanup, and buffer cleanup on remove or probe
failure.

Because the interrupt line is shared, atmel_{aes,sha,tdes}_irq() can
fire after tasklet_kill() and after DMA channels, bounce buffers, or
clocks have been torn down, re-scheduling done_task and leading to a
use-after-free once devres releases the device structure.

Switch all three drivers to request_irq() and free_irq() requested
after DMA and buffer initialization, serialize clearing *_FLAGS_BUSY
under dd->lock after clk_disable() in atmel_aes_complete() and
atmel_sha_complete() (matching atmel_tdes_finish_req()), and add a
shared atmel_{aes,sha,tdes}_quiesce() helper used by both remove() and
the err_algs probe error path. The helper drains active and queued
requests while the IRQ, DMA, and tasklets are still live, marks
stopping under dd->lock so new requests and callbacks do not restart
hardware, submit new DMA, or re-schedule tasklets, calls
synchronize_irq(), kills both done_task and queue_task (fixing the
inverted kill order in atmel-sha), terminates DMA channels with
dmaengine_terminate_sync(), and kills any tasklet that a pre-stopping
DMA callback may have scheduled. With iclk enabled, it then masks
hardware interrupts (*_IDR = ~0U), disables PDC when !has_dma, resets
the block (*_CR_SWRST), flushes the posted write with an *_IMR
readback, detaches the shared IRQ via free_irq(), disables iclk, and
balances iclk if a timeout left *_FLAGS_BUSY set.

This issue was found with an experimental static analysis tool we are
developing and confirmed by manual code review.

Fixes: b0e8b3417a62 ("crypto: atmel - use devm_xxx() managed function")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Add atmel_{aes,sha,tdes}_quiesce() shared by remove() and err_algs so
  in-flight and queued requests drain before detaching the shared
  level-high IRQ, and tasklets, DMA callbacks (including
  atmel_sha_dma_callback()), and hardware interrupt masks are fully
  quiesced before free_irq(), avoiding unhandled IRQ storms and devres
  clk_unprepare() enable-count warnings.
- Switch from devm_request_irq()/devm_free_irq() to plain
  request_irq()/free_irq().
- Serialize clearing AES_FLAGS_BUSY/SHA_FLAGS_BUSY under dd->lock after
  clk_disable() (matching atmel-tdes), kill both done_task and
  queue_task before dmaengine_terminate_sync() plus a post-terminate
  tasklet_kill() for DMA-callback-scheduled tasklets, guard
  atmel_aes_dma_start() and atmel_sha_dma_start() against stopping, fix
  the inverted kill order in atmel-sha, and flush writel_relaxed()
  mask/reset writes via an *_IMR readback with iclk kept enabled across
  free_irq().
- Note how the issue was discovered in the commit message.

v1: https://lore.kernel.org/r/20261230153518.1757883-1-0xbeac@gmail.com

Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_CRYPTO_DEV_ATMEL_AES=y, CONFIG_CRYPTO_DEV_ATMEL_SHA=y,
  CONFIG_CRYPTO_DEV_ATMEL_TDES=y, both CONFIG_CRYPTO_DEV_ATMEL_AUTHENC=n
  and =y, make W=1, 0 warnings). Reproduced pre-fix KASAN
  slab-use-after-free in atmel_sha_done_task and verified 10/10 clean
  iterations with v2 in QEMU with a DT-overlay harness exercising
  in-flight clk-enabled drain, hardware mask/reset, and post-tasklet_kill
  shared IRQ delivery; not tested on physical hardware.

 drivers/crypto/atmel-aes.c  | 92 +++++++++++++++++++++++++++++-----
 drivers/crypto/atmel-sha.c  | 98 ++++++++++++++++++++++++++++++++-----
 drivers/crypto/atmel-tdes.c | 81 +++++++++++++++++++++++++++---
 3 files changed, 239 insertions(+), 32 deletions(-)

diff --git a/drivers/crypto/atmel-aes.c b/drivers/crypto/atmel-aes.c
index a321dcf..b65945a 100644
--- a/drivers/crypto/atmel-aes.c
+++ b/drivers/crypto/atmel-aes.c
@@ -207,6 +207,7 @@ struct atmel_aes_dev {
 	struct atmel_aes_caps	caps;
 
 	u32			hw_version;
+	bool			stopping;
 };
 
 struct atmel_aes_drv {
@@ -515,8 +516,11 @@ static void atmel_aes_ctr_update_req_iv(struct atmel_aes_dev *dd)
 
 static inline int atmel_aes_complete(struct atmel_aes_dev *dd, int err)
 {
-	struct skcipher_request *req = skcipher_request_cast(dd->areq);
+	struct crypto_async_request *areq = dd->areq;
+	struct skcipher_request *req = skcipher_request_cast(areq);
 	struct atmel_aes_reqctx *rctx = skcipher_request_ctx(req);
+	bool is_async = dd->is_async;
+	unsigned long flags;
 
 #if IS_ENABLED(CONFIG_CRYPTO_DEV_ATMEL_AUTHENC)
 	if (dd->ctx->is_aead)
@@ -524,7 +528,6 @@ static inline int atmel_aes_complete(struct atmel_aes_dev *dd, int err)
 #endif
 
 	clk_disable(dd->iclk);
-	dd->flags &= ~AES_FLAGS_BUSY;
 
 	if (!err && !dd->ctx->is_aead &&
 	    (rctx->mode & AES_FLAGS_OPMODE_MASK) != AES_FLAGS_ECB) {
@@ -534,8 +537,12 @@ static inline int atmel_aes_complete(struct atmel_aes_dev *dd, int err)
 			atmel_aes_ctr_update_req_iv(dd);
 	}
 
-	if (dd->is_async)
-		crypto_request_complete(dd->areq, err);
+	spin_lock_irqsave(&dd->lock, flags);
+	dd->flags &= ~AES_FLAGS_BUSY;
+	spin_unlock_irqrestore(&dd->lock, flags);
+
+	if (is_async)
+		crypto_request_complete(areq, err);
 
 	tasklet_schedule(&dd->queue_task);
 
@@ -841,6 +848,9 @@ static int atmel_aes_dma_start(struct atmel_aes_dev *dd,
 	u32 maxburst;
 	int err;
 
+	if (READ_ONCE(dd->stopping))
+		return -ESHUTDOWN;
+
 	switch (dd->ctx->block_size) {
 	case AES_BLOCK_SIZE:
 		addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
@@ -885,6 +895,8 @@ static void atmel_aes_dma_callback(void *data)
 	struct atmel_aes_dev *dd = data;
 
 	atmel_aes_unmap(dd);
+	if (READ_ONCE(dd->stopping))
+		return;
 	dd->is_async = true;
 	(void)dd->resume(dd);
 }
@@ -899,6 +911,10 @@ static int atmel_aes_handle_queue(struct atmel_aes_dev *dd,
 	int err, ret = 0;
 
 	spin_lock_irqsave(&dd->lock, flags);
+	if (dd->stopping) {
+		spin_unlock_irqrestore(&dd->lock, flags);
+		return new_areq ? -ESHUTDOWN : 0;
+	}
 	if (new_areq)
 		ret = crypto_enqueue_request(&dd->queue, new_areq);
 	if (dd->flags & AES_FLAGS_BUSY) {
@@ -2173,6 +2189,9 @@ static void atmel_aes_done_task(unsigned long data)
 {
 	struct atmel_aes_dev *dd = (struct atmel_aes_dev *)data;
 
+	if (READ_ONCE(dd->stopping))
+		return;
+
 	dd->is_async = true;
 	(void)dd->resume(dd);
 }
@@ -2185,6 +2204,8 @@ static irqreturn_t atmel_aes_irq(int irq, void *dev_id)
 	reg = atmel_aes_read(aes_dd, AES_ISR);
 	if (reg & atmel_aes_read(aes_dd, AES_IMR)) {
 		atmel_aes_write(aes_dd, AES_IDR, reg);
+		if (READ_ONCE(aes_dd->stopping))
+			return IRQ_HANDLED;
 		if (AES_FLAGS_BUSY & aes_dd->flags)
 			tasklet_schedule(&aes_dd->done_task);
 		else
@@ -2195,6 +2216,53 @@ static irqreturn_t atmel_aes_irq(int irq, void *dev_id)
 	return IRQ_NONE;
 }
 
+static void atmel_aes_quiesce(struct atmel_aes_dev *aes_dd)
+{
+	unsigned long flags;
+	unsigned int limit = 500;
+	bool timed_out;
+	int clk_err;
+
+	spin_lock_irqsave(&aes_dd->lock, flags);
+	while ((crypto_queue_len(&aes_dd->queue) ||
+		(aes_dd->flags & AES_FLAGS_BUSY)) && limit--) {
+		spin_unlock_irqrestore(&aes_dd->lock, flags);
+		msleep(20);
+		spin_lock_irqsave(&aes_dd->lock, flags);
+	}
+	timed_out = crypto_queue_len(&aes_dd->queue) ||
+		    (aes_dd->flags & AES_FLAGS_BUSY);
+	WRITE_ONCE(aes_dd->stopping, true);
+	spin_unlock_irqrestore(&aes_dd->lock, flags);
+
+	if (timed_out)
+		dev_warn(aes_dd->dev, "timed out waiting for active requests\n");
+
+	synchronize_irq(aes_dd->irq);
+	tasklet_kill(&aes_dd->done_task);
+	tasklet_kill(&aes_dd->queue_task);
+	dmaengine_terminate_sync(aes_dd->dst.chan);
+	dmaengine_terminate_sync(aes_dd->src.chan);
+	tasklet_kill(&aes_dd->queue_task);
+
+	clk_err = clk_enable(aes_dd->iclk);
+	if (!clk_err) {
+		atmel_aes_write(aes_dd, AES_IDR, ~0U);
+		atmel_aes_write(aes_dd, AES_CR, AES_CR_SWRST);
+		(void)atmel_aes_read(aes_dd, AES_IMR);
+	}
+
+	free_irq(aes_dd->irq, aes_dd);
+
+	if (!clk_err)
+		clk_disable(aes_dd->iclk);
+
+	if (aes_dd->flags & AES_FLAGS_BUSY) {
+		aes_dd->flags &= ~AES_FLAGS_BUSY;
+		clk_disable(aes_dd->iclk);
+	}
+}
+
 static void atmel_aes_unregister_algs(struct atmel_aes_dev *dd)
 {
 #if IS_ENABLED(CONFIG_CRYPTO_DEV_ATMEL_AUTHENC)
@@ -2363,11 +2431,6 @@ static int atmel_aes_probe(struct platform_device *pdev)
 		goto err_tasklet_kill;
 	}
 
-	err = devm_request_irq(&pdev->dev, aes_dd->irq, atmel_aes_irq,
-			       IRQF_SHARED, "atmel-aes", aes_dd);
-	if (err)
-		goto err_tasklet_kill;
-
 	/* Initializing the clock */
 	aes_dd->iclk = devm_clk_get_prepared(&pdev->dev, "aes_clk");
 	if (IS_ERR(aes_dd->iclk)) {
@@ -2397,6 +2460,11 @@ static int atmel_aes_probe(struct platform_device *pdev)
 	if (err)
 		goto err_buff_cleanup;
 
+	err = request_irq(aes_dd->irq, atmel_aes_irq, IRQF_SHARED,
+			  "atmel-aes", aes_dd);
+	if (err)
+		goto err_irq;
+
 	spin_lock(&atmel_aes.lock);
 	list_add_tail(&aes_dd->list, &atmel_aes.dev_list);
 	spin_unlock(&atmel_aes.lock);
@@ -2415,6 +2483,8 @@ err_algs:
 	spin_lock(&atmel_aes.lock);
 	list_del(&aes_dd->list);
 	spin_unlock(&atmel_aes.lock);
+	atmel_aes_quiesce(aes_dd);
+err_irq:
 	atmel_aes_dma_cleanup(aes_dd);
 err_buff_cleanup:
 	atmel_aes_buff_cleanup(aes_dd);
@@ -2436,9 +2506,7 @@ static void atmel_aes_remove(struct platform_device *pdev)
 	spin_unlock(&atmel_aes.lock);
 
 	atmel_aes_unregister_algs(aes_dd);
-
-	tasklet_kill(&aes_dd->done_task);
-	tasklet_kill(&aes_dd->queue_task);
+	atmel_aes_quiesce(aes_dd);
 
 	atmel_aes_dma_cleanup(aes_dd);
 	atmel_aes_buff_cleanup(aes_dd);
diff --git a/drivers/crypto/atmel-sha.c b/drivers/crypto/atmel-sha.c
index d7f5c1b..2cc2baf 100644
--- a/drivers/crypto/atmel-sha.c
+++ b/drivers/crypto/atmel-sha.c
@@ -153,6 +153,7 @@ struct atmel_sha_dev {
 	struct scatterlist	tmp;
 
 	u32	hw_version;
+	bool	stopping;
 };
 
 struct atmel_sha_drv {
@@ -283,14 +284,19 @@ static inline void atmel_sha_write(struct atmel_sha_dev *dd,
 static inline int atmel_sha_complete(struct atmel_sha_dev *dd, int err)
 {
 	struct ahash_request *req = dd->req;
+	bool complete = (dd->is_async || dd->force_complete) &&
+			req->base.complete;
+	unsigned long flags;
+
+	clk_disable(dd->iclk);
 
+	spin_lock_irqsave(&dd->lock, flags);
 	dd->flags &= ~(SHA_FLAGS_BUSY | SHA_FLAGS_FINAL | SHA_FLAGS_CPU |
 		       SHA_FLAGS_DMA_READY | SHA_FLAGS_OUTPUT_READY |
 		       SHA_FLAGS_DUMP_REG);
+	spin_unlock_irqrestore(&dd->lock, flags);
 
-	clk_disable(dd->iclk);
-
-	if ((dd->is_async || dd->force_complete) && req->base.complete)
+	if (complete)
 		ahash_request_complete(req, err);
 
 	/* handle new request */
@@ -623,6 +629,9 @@ static void atmel_sha_dma_callback(void *data)
 {
 	struct atmel_sha_dev *dd = data;
 
+	if (READ_ONCE(dd->stopping))
+		return;
+
 	dd->is_async = true;
 
 	/* dma_lch_in - completed - wait DATRDY */
@@ -1055,6 +1064,10 @@ static int atmel_sha_handle_queue(struct atmel_sha_dev *dd,
 	int err = 0, ret = 0;
 
 	spin_lock_irqsave(&dd->lock, flags);
+	if (dd->stopping) {
+		spin_unlock_irqrestore(&dd->lock, flags);
+		return req ? -ESHUTDOWN : 0;
+	}
 	if (req)
 		ret = ahash_enqueue_request(&dd->queue, req);
 
@@ -1350,6 +1363,9 @@ static void atmel_sha_done_task(unsigned long data)
 {
 	struct atmel_sha_dev *dd = (struct atmel_sha_dev *)data;
 
+	if (READ_ONCE(dd->stopping))
+		return;
+
 	dd->is_async = true;
 	(void)dd->resume(dd);
 }
@@ -1362,6 +1378,8 @@ static irqreturn_t atmel_sha_irq(int irq, void *dev_id)
 	reg = atmel_sha_read(sha_dd, SHA_ISR);
 	if (reg & atmel_sha_read(sha_dd, SHA_IMR)) {
 		atmel_sha_write(sha_dd, SHA_IDR, reg);
+		if (READ_ONCE(sha_dd->stopping))
+			return IRQ_HANDLED;
 		if (SHA_FLAGS_BUSY & sha_dd->flags) {
 			sha_dd->flags |= SHA_FLAGS_OUTPUT_READY;
 			if (!(SHA_FLAGS_CPU & sha_dd->flags))
@@ -1376,6 +1394,56 @@ static irqreturn_t atmel_sha_irq(int irq, void *dev_id)
 	return IRQ_NONE;
 }
 
+static void atmel_sha_quiesce(struct atmel_sha_dev *sha_dd)
+{
+	unsigned long flags;
+	unsigned int limit = 500;
+	bool timed_out;
+	int clk_err;
+
+	spin_lock_irqsave(&sha_dd->lock, flags);
+	while ((crypto_queue_len(&sha_dd->queue) ||
+		(sha_dd->flags & SHA_FLAGS_BUSY)) && limit--) {
+		spin_unlock_irqrestore(&sha_dd->lock, flags);
+		msleep(20);
+		spin_lock_irqsave(&sha_dd->lock, flags);
+	}
+	timed_out = crypto_queue_len(&sha_dd->queue) ||
+		    (sha_dd->flags & SHA_FLAGS_BUSY);
+	WRITE_ONCE(sha_dd->stopping, true);
+	spin_unlock_irqrestore(&sha_dd->lock, flags);
+
+	if (timed_out)
+		dev_warn(sha_dd->dev, "timed out waiting for active requests\n");
+
+	synchronize_irq(sha_dd->irq);
+	tasklet_kill(&sha_dd->done_task);
+	tasklet_kill(&sha_dd->queue_task);
+	if (sha_dd->caps.has_dma) {
+		dmaengine_terminate_sync(sha_dd->dma_lch_in.chan);
+		tasklet_kill(&sha_dd->queue_task);
+	}
+
+	clk_err = clk_enable(sha_dd->iclk);
+	if (!clk_err) {
+		atmel_sha_write(sha_dd, SHA_IDR, ~0U);
+		if (!sha_dd->caps.has_dma)
+			atmel_sha_write(sha_dd, SHA_PTCR, SHA_PTCR_TXTDIS);
+		atmel_sha_write(sha_dd, SHA_CR, SHA_CR_SWRST);
+		(void)atmel_sha_read(sha_dd, SHA_IMR);
+	}
+
+	free_irq(sha_dd->irq, sha_dd);
+
+	if (!clk_err)
+		clk_disable(sha_dd->iclk);
+
+	if (sha_dd->flags & SHA_FLAGS_BUSY) {
+		sha_dd->flags &= ~SHA_FLAGS_BUSY;
+		clk_disable(sha_dd->iclk);
+	}
+}
+
 
 /* DMA transfer functions */
 
@@ -1428,6 +1496,9 @@ static void atmel_sha_dma_callback2(void *data)
 		sg = sg_next(sg);
 	sg->length = dma->last_sg_length;
 
+	if (READ_ONCE(dd->stopping))
+		return;
+
 	dd->is_async = true;
 	(void)atmel_sha_wait_for_data_ready(dd, dd->resume);
 }
@@ -1445,6 +1516,9 @@ static int atmel_sha_dma_start(struct atmel_sha_dev *dd,
 	unsigned int sg_len;
 	int err;
 
+	if (READ_ONCE(dd->stopping))
+		return -ESHUTDOWN;
+
 	dd->resume = resume;
 
 	/*
@@ -2617,11 +2691,6 @@ static int atmel_sha_probe(struct platform_device *pdev)
 		goto err_tasklet_kill;
 	}
 
-	err = devm_request_irq(&pdev->dev, sha_dd->irq, atmel_sha_irq,
-			       IRQF_SHARED, "atmel-sha", sha_dd);
-	if (err)
-		goto err_tasklet_kill;
-
 	/* Initializing the clock */
 	sha_dd->iclk = devm_clk_get_prepared(&pdev->dev, "sha_clk");
 	if (IS_ERR(sha_dd->iclk)) {
@@ -2645,6 +2714,11 @@ static int atmel_sha_probe(struct platform_device *pdev)
 				dma_chan_name(sha_dd->dma_lch_in.chan));
 	}
 
+	err = request_irq(sha_dd->irq, atmel_sha_irq, IRQF_SHARED,
+			  "atmel-sha", sha_dd);
+	if (err)
+		goto err_irq;
+
 	spin_lock(&atmel_sha.lock);
 	list_add_tail(&sha_dd->list, &atmel_sha.dev_list);
 	spin_unlock(&atmel_sha.lock);
@@ -2663,11 +2737,13 @@ err_algs:
 	spin_lock(&atmel_sha.lock);
 	list_del(&sha_dd->list);
 	spin_unlock(&atmel_sha.lock);
+	atmel_sha_quiesce(sha_dd);
+err_irq:
 	if (sha_dd->caps.has_dma)
 		atmel_sha_dma_cleanup(sha_dd);
 err_tasklet_kill:
-	tasklet_kill(&sha_dd->queue_task);
 	tasklet_kill(&sha_dd->done_task);
+	tasklet_kill(&sha_dd->queue_task);
 
 	return err;
 }
@@ -2681,9 +2757,7 @@ static void atmel_sha_remove(struct platform_device *pdev)
 	spin_unlock(&atmel_sha.lock);
 
 	atmel_sha_unregister_algs(sha_dd);
-
-	tasklet_kill(&sha_dd->queue_task);
-	tasklet_kill(&sha_dd->done_task);
+	atmel_sha_quiesce(sha_dd);
 
 	if (sha_dd->caps.has_dma)
 		atmel_sha_dma_cleanup(sha_dd);
diff --git a/drivers/crypto/atmel-tdes.c b/drivers/crypto/atmel-tdes.c
index 562bff7..e556e8d 100644
--- a/drivers/crypto/atmel-tdes.c
+++ b/drivers/crypto/atmel-tdes.c
@@ -124,6 +124,7 @@ struct atmel_tdes_dev {
 	struct atmel_tdes_caps	caps;
 
 	u32	hw_version;
+	bool	stopping;
 };
 
 struct atmel_tdes_drv {
@@ -240,6 +241,9 @@ static void atmel_tdes_dma_callback(void *data)
 {
 	struct atmel_tdes_dev *dd = data;
 
+	if (READ_ONCE(dd->stopping))
+		return;
+
 	/* dma_lch_out - completed */
 	tasklet_schedule(&dd->done_task);
 }
@@ -527,6 +531,10 @@ static int atmel_tdes_handle_queue(struct atmel_tdes_dev *dd,
 	int err, ret = 0;
 
 	spin_lock_irqsave(&dd->lock, flags);
+	if (dd->stopping) {
+		spin_unlock_irqrestore(&dd->lock, flags);
+		return req ? -ESHUTDOWN : 0;
+	}
 	if (req)
 		ret = crypto_enqueue_request(&dd->queue, &req->base);
 	if (dd->flags & TDES_FLAGS_BUSY) {
@@ -818,6 +826,9 @@ static void atmel_tdes_done_task(unsigned long data)
 	struct atmel_tdes_dev *dd = (struct atmel_tdes_dev *) data;
 	int err;
 
+	if (READ_ONCE(dd->stopping))
+		return;
+
 	if (!(dd->flags & TDES_FLAGS_DMA))
 		err = atmel_tdes_crypt_pdc_stop(dd);
 	else
@@ -848,6 +859,8 @@ static irqreturn_t atmel_tdes_irq(int irq, void *dev_id)
 	reg = atmel_tdes_read(tdes_dd, TDES_ISR);
 	if (reg & atmel_tdes_read(tdes_dd, TDES_IMR)) {
 		atmel_tdes_write(tdes_dd, TDES_IDR, reg);
+		if (READ_ONCE(tdes_dd->stopping))
+			return IRQ_HANDLED;
 		if (TDES_FLAGS_BUSY & tdes_dd->flags)
 			tasklet_schedule(&tdes_dd->done_task);
 		else
@@ -858,6 +871,58 @@ static irqreturn_t atmel_tdes_irq(int irq, void *dev_id)
 	return IRQ_NONE;
 }
 
+static void atmel_tdes_quiesce(struct atmel_tdes_dev *tdes_dd)
+{
+	unsigned long flags;
+	unsigned int limit = 500;
+	bool timed_out;
+	int clk_err;
+
+	spin_lock_irqsave(&tdes_dd->lock, flags);
+	while ((crypto_queue_len(&tdes_dd->queue) ||
+		(tdes_dd->flags & TDES_FLAGS_BUSY)) && limit--) {
+		spin_unlock_irqrestore(&tdes_dd->lock, flags);
+		msleep(20);
+		spin_lock_irqsave(&tdes_dd->lock, flags);
+	}
+	timed_out = crypto_queue_len(&tdes_dd->queue) ||
+		    (tdes_dd->flags & TDES_FLAGS_BUSY);
+	WRITE_ONCE(tdes_dd->stopping, true);
+	spin_unlock_irqrestore(&tdes_dd->lock, flags);
+
+	if (timed_out)
+		dev_warn(tdes_dd->dev, "timed out waiting for active requests\n");
+
+	synchronize_irq(tdes_dd->irq);
+	tasklet_kill(&tdes_dd->done_task);
+	tasklet_kill(&tdes_dd->queue_task);
+	if (tdes_dd->caps.has_dma) {
+		dmaengine_terminate_sync(tdes_dd->dma_lch_out.chan);
+		dmaengine_terminate_sync(tdes_dd->dma_lch_in.chan);
+		tasklet_kill(&tdes_dd->done_task);
+	}
+
+	clk_err = clk_prepare_enable(tdes_dd->iclk);
+	if (!clk_err) {
+		atmel_tdes_write(tdes_dd, TDES_IDR, ~0U);
+		if (!tdes_dd->caps.has_dma)
+			atmel_tdes_write(tdes_dd, TDES_PTCR,
+					 TDES_PTCR_TXTDIS | TDES_PTCR_RXTDIS);
+		atmel_tdes_write(tdes_dd, TDES_CR, TDES_CR_SWRST);
+		(void)atmel_tdes_read(tdes_dd, TDES_IMR);
+	}
+
+	free_irq(tdes_dd->irq, tdes_dd);
+
+	if (!clk_err)
+		clk_disable_unprepare(tdes_dd->iclk);
+
+	if (tdes_dd->flags & TDES_FLAGS_BUSY) {
+		tdes_dd->flags &= ~TDES_FLAGS_BUSY;
+		clk_disable_unprepare(tdes_dd->iclk);
+	}
+}
+
 static int atmel_tdes_register_algs(struct atmel_tdes_dev *dd)
 {
 	int err, i;
@@ -939,11 +1004,6 @@ static int atmel_tdes_probe(struct platform_device *pdev)
 		goto err_tasklet_kill;
 	}
 
-	err = devm_request_irq(&pdev->dev, tdes_dd->irq, atmel_tdes_irq,
-			       IRQF_SHARED, "atmel-tdes", tdes_dd);
-	if (err)
-		goto err_tasklet_kill;
-
 	/* Initializing the clock */
 	tdes_dd->iclk = devm_clk_get(&pdev->dev, "tdes_clk");
 	if (IS_ERR(tdes_dd->iclk)) {
@@ -972,6 +1032,11 @@ static int atmel_tdes_probe(struct platform_device *pdev)
 				dma_chan_name(tdes_dd->dma_lch_out.chan));
 	}
 
+	err = request_irq(tdes_dd->irq, atmel_tdes_irq, IRQF_SHARED,
+			  "atmel-tdes", tdes_dd);
+	if (err)
+		goto err_irq;
+
 	spin_lock(&atmel_tdes.lock);
 	list_add_tail(&tdes_dd->list, &atmel_tdes.dev_list);
 	spin_unlock(&atmel_tdes.lock);
@@ -988,6 +1053,8 @@ err_algs:
 	spin_lock(&atmel_tdes.lock);
 	list_del(&tdes_dd->list);
 	spin_unlock(&atmel_tdes.lock);
+	atmel_tdes_quiesce(tdes_dd);
+err_irq:
 	if (tdes_dd->caps.has_dma)
 		atmel_tdes_dma_cleanup(tdes_dd);
 err_buff_cleanup:
@@ -1008,9 +1075,7 @@ static void atmel_tdes_remove(struct platform_device *pdev)
 	spin_unlock(&atmel_tdes.lock);
 
 	crypto_unregister_skciphers(tdes_algs, ARRAY_SIZE(tdes_algs));
-
-	tasklet_kill(&tdes_dd->done_task);
-	tasklet_kill(&tdes_dd->queue_task);
+	atmel_tdes_quiesce(tdes_dd);
 
 	if (tdes_dd->caps.has_dma)
 		atmel_tdes_dma_cleanup(tdes_dd);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

