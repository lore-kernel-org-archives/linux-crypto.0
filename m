Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702621;
	b=rLzVC41glsFk5HsAThy/vHqog9UewlAbNcRfWxVMHIUi6KDA6eLOYAR2k2xtGpFdZLOB
	 cJtbMx7OEh/w65+H2N+2TZ7kgjGqd0qs2TGNvkKRm+9vbIoql8AmQh71wfJFL76VEGD0k
	 e9VMrWP4ZHDLB3V79udPlwZLMUUJJPRGiuNPAzyig4h/nVRmDBXDiafaqlWOm9yjk+99D
	 cVDQM/VB4fuIGfifUZSO3BxcxOxApX5QlCr4aWd+9ORl4b56JAhQmWakJ4jnXn0PXKCH/
	 557kA9kxcaVN6QbEvniafLIRiODiib+uN9rQ3clGmXnZwxYTceWLMUydCeB7IqtRSmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PiVXwUmtCgYT0Qa3YVp20u9yp80Lr7DKEXmzGdjrwdI=;
	b=uJ117tB5zQDYTym7jhvhtowhwWylqnrT/XaxqyYdT8oKnAZkzPSI7YvMfBZQwF56NjC0
	 szh6dGiKoWBZxhDxZyvC2lC82O3hOurqn/GCkVWN/Egfg5Zd+zhrksEj8NvRedgoyLZ0F
	 hraMzOLIJ+5irRl/TxhVqI7Tg0xRww9TtDkqLq86OCL/JILPotbd9fCyNIEIQXhjyvNUl
	 0jc8CzkJykKMahFJB6Tr61TxD3VNu0/qqzQmVuQ+5qzTlxYNf27AgaheVPHJvqLfXw0z9
	 3c6iqbl91ijzDeMJlo7OaVnKAhQkHEY5Ln/wTnzqi+BAun0BwLyOW26h6nU20vaeGIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sREZLk1y;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C60D7606A31F
	for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 07:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C60D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sREZLk1y
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce4b5e2cbadso869690a12.1
        for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 23:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798702620; x=1799307420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PiVXwUmtCgYT0Qa3YVp20u9yp80Lr7DKEXmzGdjrwdI=;
        b=sREZLk1yumb4Bua5sx9XABHFizE85VnTE7Imhb0K70FFhPSYcQWhVzGJL1htHe89UR
         AkuSWINLSJn5gVuVcmfGLYzJAEBesOl5jUSU46QXWxQLVUC2MOFsm1t9pOrkT3D+0utZ
         C5w641yujKJLsZJYjbQ6bkfqfJTbsFKarM8bDLQIYAr0dLi7RSoFegrGVlDDEZWtx1kM
         1Sd+2hpO48P3HihZtknOWocBRI6dAr96/YecVv9IU9VJlktGvR2P0rVT0lqlagKVUu6D
         397EtVljNxRD++4Dw6wtN2PHoB0XqQGYDj4+1DTU7CXSL6l2ZPqiY9gH+oSgx/pvigQJ
         uR2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702620; x=1799307420;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PiVXwUmtCgYT0Qa3YVp20u9yp80Lr7DKEXmzGdjrwdI=;
        b=QdRDenpIDWyZvceY9dFf5KxcsKwC+fYVxmrdbcym4GOsyhXJPtgIlYt3cqx/hTAln5
         t+vtL/KsxpnyLHLMKktepJCLEIhSvtoJP35MB0tTZ4S/nBgM1RpXMo4X9YYtFQDKmA9w
         7S18cJ57RBeRU3xSotfDNM6/SZvo/EsPCEwyBSzYet1Do99UMwn/8Sa5t1Cf9R8aww/o
         80WjORyQ/qmCJUdb8MWSpUjed+YOStUHC6VZ0Ovjb7RDlnLmZzXpONH1cbkkvffzF1TZ
         slCUW3+8OnCgaCnGkUQ8k2H4FOyMwFqBajSEwCIssd4nMK/ILDTw3V+kr5P+32aK3SV5
         6Xrw==
X-Forwarded-Encrypted: i=1; AL+hErE6aeKGi8fMhcHSifIvHlccUFsfzMg9HSmUpiSirc9P9sl7CV8Wz3iA2Y0bWrzJudTv3AuG9hhmbyJgmD0=@vger.kernel.org
X-Gm-Message-State: AB4q+uETjWrS5tkDl7OeQamZMnNPk75NsIHsdWeO4MTtPJg/fF/6X6EJ
	STKAwX9XSvl/+ot9r0s/eoFSNNmTOMJ6zutDtX8npBeOfoShP6vA7x8P
X-Gm-Gg: AZFdTZcuvarodtfXcUmgnzbLIJcJv4LSQ+Kf7Ib7+mc+5NpMb50Av7ohxKJ+d5HTMjH
	QnCCRnr84VSUFxRWmiUYiQAxswGRSZesSiFalp3lXb8dTPuW8d+RZadQOxDg7p53NJtQDwiY8uF
	ru37h9Alwp+1ho85AYB6rV4fWafBV40YHievBBDp507sxkhXt1b6KKcsYXWZwEJWFbf2uZa2028
	hNAyLOWKq6Hy685b5+1oj6aoi0Ma62Pp5SGHNj2WXrpTy1yE+uMENVQPJ0/5nGbKLFM7F65vwds
	FqQ+X+J0iGPvTg8M5QJcNymM0glEoLHsRMDA8qBy+3l78yJ3SX19U4vsCjZfEsii1P3Aa0LWWkN
	qaR85vGJB9n9UiOItyfSfHRQWpcjba1kt5s+XNNmD49Y6vvTZBaFOCItEwD/2+OHA4yqmhxC/g0
	R/zZ7U9/PPj1ZrE7qJzl/CLPRtVS6TRUjWnqsn3ajR0Xr6K90ckoo+m4Im7gmndGeF/AVCIbTDG
	zQa8FRsNcwoYfz89fod4gjgn5VDPHxyezanPC9kM0TS97yxJsrd30AmWlM95tb/AS96R9WHBJHz
	NnY9YdDflaxeS9UrHrzffvSZB7QTI4rNt+8=
X-Received: by 2002:a05:6a21:e081:b0:42d:5050:d1ef with SMTP id adf61e73a8af0-430df3e7cbcmr23914615637.51.1798702620026;
        Wed, 30 Dec 2026 23:37:00 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce478d45112sm8959877a12.22.2026.12.30.23.36.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:36:59 -0800 (PST)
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
Subject: [PATCH v3] crypto: atmel - quiesce hardware and free IRQ on remove and probe error
Date: Thu, 31 Dec 2026 15:36:53 +0800
Message-ID: <20261231073653.2236148-1-0xbeac@gmail.com>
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

atmel-aes, atmel-sha, and atmel-tdes register an IRQF_SHARED interrupt
via devm_request_irq() before acquiring clocks, buffers, and DMA
channels, and none of them frees the IRQ before tasklet_kill(), DMA
cleanup, and buffer cleanup on remove or probe failure.

Because the interrupt line is shared, atmel_{aes,sha,tdes}_irq() can
fire after tasklet_kill() and after DMA channels, bounce buffers, or
clocks have been torn down, re-scheduling done_task and leading to a
use-after-free once devres releases the device structure.

Switch all three drivers to request_irq() and free_irq() requested
after DMA and buffer initialization. Serialize clearing AES_FLAGS_BUSY
and SHA_FLAGS_BUSY under dd->lock (matching atmel_tdes_finish_req()),
move conditional queue_task scheduling under dd->lock, track the active
clock state explicitly with clk_enabled so error paths do not underflow
iclk (including atmel_sha_authenc_start() when atmel_sha_hw_init()
fails), and track in-flight handle_queue(), async completion, and
submitted DMA callback sections with dd->active.

Add a shared atmel_{aes,sha,tdes}_quiesce() helper used by both
remove() and the err_algs probe error path. It marks stopping under
dd->lock so new external submissions are rejected immediately (with
atmel_sha_authenc_schedule() invoking its callback on rejection so
atmel-aes does not wedge), waits on a completion for active and
already-queued requests and DMA callbacks to finish without relying on
dmaengine_synchronize(), masks hardware interrupts (*_IDR = ~0U),
disables PDC when !has_dma, resets the block (*_CR_SWRST), flushes the
posted writes with an *_IMR readback under iclk, detaches the shared
IRQ via free_irq(), disables iclk, and kills done_task and queue_task
(fixing the inverted kill order in atmel-sha).

This issue was found by static analysis and confirmed by manual code
review.

Fixes: b0e8b3417a62 ("crypto: atmel - use devm_xxx() managed function")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v3:
- Set stopping immediately under dd->lock to reject new external
  requests without starving remove(), and let active and already-queued
  requests drain via a completion instead of an msleep(20) polling loop
  with forced timeout abort. Drop the early -ESHUTDOWN returns in
  atmel_{aes,sha}_dma_start() and mid-transfer dmaengine_terminate_sync().
- Report rejection (-ESHUTDOWN/-ENOSPC) from __atmel_sha_handle_queue()
  back to atmel_sha_authenc_schedule() so it invokes cb(aes_dev, err,
  false) instead of leaving atmel-aes wedged.
- Track in-flight handle_queue(), async completion callbacks, and
  submitted DMA callbacks (atmel_{aes,sha,tdes}_dma_callback() and
  atmel_sha_dma_callback2()) with dd->active so quiesce() synchronizes
  with process callers and DMA completion tasklets even on at_xdmac and
  at_hdmac (which do not implement .device_synchronize), and signal
  quiesce_done outside dd->lock.
- Move tasklet_schedule(&dd->queue_task) inside dd->lock (only when
  dd->queue is non-empty) in atmel_aes_complete(), atmel_sha_complete(),
  and atmel_tdes_finish_req().
- Track iclk enable state with clk_enabled instead of checking
  *_FLAGS_BUSY on teardown, and release SHA_FLAGS_BUSY via
  atmel_sha_complete() if atmel_sha_hw_init() fails in
  atmel_sha_authenc_start().

v2: https://lore.kernel.org/r/20261231055319.2177693-1-0xbeac@gmail.com

Changes in v2:
- Add shared atmel_{aes,sha,tdes}_quiesce() for remove() and err_algs,
  mask hardware interrupts and reset the block under iclk before
  free_irq(), switch to plain request_irq()/free_irq(), and fix the
  inverted tasklet_kill() order in atmel-sha.

v1: https://lore.kernel.org/r/20261230153518.1757883-1-0xbeac@gmail.com

Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_CRYPTO_DEV_ATMEL_AES=y, CONFIG_CRYPTO_DEV_ATMEL_SHA=y,
  CONFIG_CRYPTO_DEV_ATMEL_TDES=y, both CONFIG_CRYPTO_DEV_ATMEL_AUTHENC=n
  and =y, make W=1, 0 warnings). Verified in QEMU with KASAN using a
  DT-overlay harness (10/10 clean real digest + quiesce + post-tasklet_kill
  shared IRQ iterations, and 10/10 open-tfm live in-flight/queued drain +
  -ESHUTDOWN rejection iterations); not tested on physical hardware.

 drivers/crypto/atmel-aes.c  | 144 ++++++++++++++++++++++----
 drivers/crypto/atmel-sha.c  | 194 +++++++++++++++++++++++++++++++-----
 drivers/crypto/atmel-tdes.c | 142 ++++++++++++++++++++++----
 3 files changed, 416 insertions(+), 64 deletions(-)

diff --git a/drivers/crypto/atmel-aes.c b/drivers/crypto/atmel-aes.c
index a321dcf..d86de33 100644
--- a/drivers/crypto/atmel-aes.c
+++ b/drivers/crypto/atmel-aes.c
@@ -16,6 +16,7 @@
 #include <linux/slab.h>
 #include <linux/err.h>
 #include <linux/clk.h>
+#include <linux/completion.h>
 #include <linux/io.h>
 #include <linux/hw_random.h>
 #include <linux/platform_device.h>
@@ -207,6 +208,10 @@ struct atmel_aes_dev {
 	struct atmel_aes_caps	caps;
 
 	u32			hw_version;
+	struct completion	quiesce_done;
+	unsigned int		active;
+	bool			stopping;
+	bool			clk_enabled;
 };
 
 struct atmel_aes_drv {
@@ -419,6 +424,37 @@ static struct atmel_aes_dev *atmel_aes_dev_alloc(struct atmel_aes_base_ctx *ctx)
 	return aes_dd;
 }
 
+static bool atmel_aes_is_quiesced(struct atmel_aes_dev *dd)
+{
+	lockdep_assert_held(&dd->lock);
+
+	return dd->stopping && !dd->active &&
+	       !(dd->flags & AES_FLAGS_BUSY) &&
+	       !crypto_queue_len(&dd->queue);
+}
+
+static void atmel_aes_put_active(struct atmel_aes_dev *dd)
+{
+	unsigned long flags;
+	bool done;
+
+	spin_lock_irqsave(&dd->lock, flags);
+	dd->active--;
+	done = atmel_aes_is_quiesced(dd);
+	spin_unlock_irqrestore(&dd->lock, flags);
+
+	if (done)
+		complete(&dd->quiesce_done);
+}
+
+static void atmel_aes_clk_disable(struct atmel_aes_dev *dd)
+{
+	if (dd->clk_enabled) {
+		dd->clk_enabled = false;
+		clk_disable(dd->iclk);
+	}
+}
+
 static int atmel_aes_hw_init(struct atmel_aes_dev *dd)
 {
 	int err;
@@ -427,6 +463,7 @@ static int atmel_aes_hw_init(struct atmel_aes_dev *dd)
 	if (err)
 		return err;
 
+	dd->clk_enabled = true;
 	atmel_aes_write(dd, AES_CR, AES_CR_SWRST);
 	atmel_aes_write(dd, AES_MR, 0xE << AES_MR_CKEY_OFFSET);
 
@@ -450,7 +487,7 @@ static int atmel_aes_hw_version_init(struct atmel_aes_dev *dd)
 
 	dev_info(dd->dev, "version: 0x%x\n", dd->hw_version);
 
-	clk_disable(dd->iclk);
+	atmel_aes_clk_disable(dd);
 	return 0;
 }
 
@@ -515,16 +552,19 @@ static void atmel_aes_ctr_update_req_iv(struct atmel_aes_dev *dd)
 
 static inline int atmel_aes_complete(struct atmel_aes_dev *dd, int err)
 {
-	struct skcipher_request *req = skcipher_request_cast(dd->areq);
+	struct crypto_async_request *areq = dd->areq;
+	struct skcipher_request *req = skcipher_request_cast(areq);
 	struct atmel_aes_reqctx *rctx = skcipher_request_ctx(req);
+	bool is_async = dd->is_async;
+	bool done = false;
+	unsigned long flags;
 
 #if IS_ENABLED(CONFIG_CRYPTO_DEV_ATMEL_AUTHENC)
 	if (dd->ctx->is_aead)
 		atmel_aes_authenc_complete(dd, err);
 #endif
 
-	clk_disable(dd->iclk);
-	dd->flags &= ~AES_FLAGS_BUSY;
+	atmel_aes_clk_disable(dd);
 
 	if (!err && !dd->ctx->is_aead &&
 	    (rctx->mode & AES_FLAGS_OPMODE_MASK) != AES_FLAGS_ECB) {
@@ -534,10 +574,22 @@ static inline int atmel_aes_complete(struct atmel_aes_dev *dd, int err)
 			atmel_aes_ctr_update_req_iv(dd);
 	}
 
-	if (dd->is_async)
-		crypto_request_complete(dd->areq, err);
+	spin_lock_irqsave(&dd->lock, flags);
+	dd->flags &= ~AES_FLAGS_BUSY;
+	if (crypto_queue_len(&dd->queue))
+		tasklet_schedule(&dd->queue_task);
+	if (is_async)
+		dd->active++;
+	else
+		done = atmel_aes_is_quiesced(dd);
+	spin_unlock_irqrestore(&dd->lock, flags);
 
-	tasklet_schedule(&dd->queue_task);
+	if (is_async) {
+		crypto_request_complete(areq, err);
+		atmel_aes_put_active(dd);
+	} else if (done) {
+		complete(&dd->quiesce_done);
+	}
 
 	return err;
 }
@@ -794,6 +846,8 @@ static int atmel_aes_dma_transfer_start(struct atmel_aes_dev *dd,
 	struct dma_slave_config config;
 	dma_async_tx_callback callback;
 	struct atmel_aes_dma *dma;
+	dma_cookie_t cookie;
+	int err;
 
 	memset(&config, 0, sizeof(config));
 	config.src_addr_width = addr_width;
@@ -825,7 +879,10 @@ static int atmel_aes_dma_transfer_start(struct atmel_aes_dev *dd,
 		return -ENOMEM;
 
 	dmaengine_desc_set_callback(desc, callback, NULL, dd);
-	dmaengine_submit(desc);
+	cookie = dmaengine_submit(desc);
+	err = dma_submit_error(cookie);
+	if (err)
+		return err;
 	dma_async_issue_pending(dma->chan);
 
 	return 0;
@@ -838,6 +895,7 @@ static int atmel_aes_dma_start(struct atmel_aes_dev *dd,
 			       atmel_aes_fn_t resume)
 {
 	enum dma_slave_buswidth addr_width;
+	unsigned long flags;
 	u32 maxburst;
 	int err;
 
@@ -858,11 +916,15 @@ static int atmel_aes_dma_start(struct atmel_aes_dev *dd,
 
 	dd->resume = resume;
 
+	spin_lock_irqsave(&dd->lock, flags);
+	dd->active++;
+	spin_unlock_irqrestore(&dd->lock, flags);
+
 	/* Set output DMA transfer first */
 	err = atmel_aes_dma_transfer_start(dd, addr_width, DMA_DEV_TO_MEM,
 					   maxburst);
 	if (err)
-		goto unmap;
+		goto drop_active;
 
 	/* Then set input DMA transfer */
 	err = atmel_aes_dma_transfer_start(dd, addr_width, DMA_MEM_TO_DEV,
@@ -874,7 +936,8 @@ static int atmel_aes_dma_start(struct atmel_aes_dev *dd,
 
 output_transfer_stop:
 	dmaengine_terminate_sync(dd->dst.chan);
-unmap:
+drop_active:
+	atmel_aes_put_active(dd);
 	atmel_aes_unmap(dd);
 exit:
 	return atmel_aes_complete(dd, err);
@@ -887,6 +950,7 @@ static void atmel_aes_dma_callback(void *data)
 	atmel_aes_unmap(dd);
 	dd->is_async = true;
 	(void)dd->resume(dd);
+	atmel_aes_put_active(dd);
 }
 
 static int atmel_aes_handle_queue(struct atmel_aes_dev *dd,
@@ -899,16 +963,23 @@ static int atmel_aes_handle_queue(struct atmel_aes_dev *dd,
 	int err, ret = 0;
 
 	spin_lock_irqsave(&dd->lock, flags);
-	if (new_areq)
+	if (new_areq) {
+		if (dd->stopping) {
+			spin_unlock_irqrestore(&dd->lock, flags);
+			return -ESHUTDOWN;
+		}
 		ret = crypto_enqueue_request(&dd->queue, new_areq);
+	}
 	if (dd->flags & AES_FLAGS_BUSY) {
 		spin_unlock_irqrestore(&dd->lock, flags);
 		return ret;
 	}
 	backlog = crypto_get_backlog(&dd->queue);
 	areq = crypto_dequeue_request(&dd->queue);
-	if (areq)
+	if (areq) {
 		dd->flags |= AES_FLAGS_BUSY;
+		dd->active++;
+	}
 	spin_unlock_irqrestore(&dd->lock, flags);
 
 	if (!areq)
@@ -926,6 +997,8 @@ static int atmel_aes_handle_queue(struct atmel_aes_dev *dd,
 
 	/* WARNING: ctx->start() MAY change dd->is_async. */
 	err = ctx->start(dd);
+	atmel_aes_put_active(dd);
+
 	return (start_async) ? ret : err;
 }
 
@@ -2195,6 +2268,36 @@ static irqreturn_t atmel_aes_irq(int irq, void *dev_id)
 	return IRQ_NONE;
 }
 
+static void atmel_aes_quiesce(struct atmel_aes_dev *aes_dd)
+{
+	unsigned long flags;
+	bool idle;
+	int clk_err;
+
+	spin_lock_irqsave(&aes_dd->lock, flags);
+	aes_dd->stopping = true;
+	idle = atmel_aes_is_quiesced(aes_dd);
+	spin_unlock_irqrestore(&aes_dd->lock, flags);
+
+	if (!idle)
+		wait_for_completion(&aes_dd->quiesce_done);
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
+	tasklet_kill(&aes_dd->done_task);
+	tasklet_kill(&aes_dd->queue_task);
+}
+
 static void atmel_aes_unregister_algs(struct atmel_aes_dev *dd)
 {
 #if IS_ENABLED(CONFIG_CRYPTO_DEV_ATMEL_AUTHENC)
@@ -2341,6 +2444,7 @@ static int atmel_aes_probe(struct platform_device *pdev)
 
 	INIT_LIST_HEAD(&aes_dd->list);
 	spin_lock_init(&aes_dd->lock);
+	init_completion(&aes_dd->quiesce_done);
 
 	tasklet_init(&aes_dd->done_task, atmel_aes_done_task,
 					(unsigned long)aes_dd);
@@ -2363,11 +2467,6 @@ static int atmel_aes_probe(struct platform_device *pdev)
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
@@ -2397,6 +2496,11 @@ static int atmel_aes_probe(struct platform_device *pdev)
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
@@ -2415,6 +2519,8 @@ err_algs:
 	spin_lock(&atmel_aes.lock);
 	list_del(&aes_dd->list);
 	spin_unlock(&atmel_aes.lock);
+	atmel_aes_quiesce(aes_dd);
+err_irq:
 	atmel_aes_dma_cleanup(aes_dd);
 err_buff_cleanup:
 	atmel_aes_buff_cleanup(aes_dd);
@@ -2436,9 +2542,7 @@ static void atmel_aes_remove(struct platform_device *pdev)
 	spin_unlock(&atmel_aes.lock);
 
 	atmel_aes_unregister_algs(aes_dd);
-
-	tasklet_kill(&aes_dd->done_task);
-	tasklet_kill(&aes_dd->queue_task);
+	atmel_aes_quiesce(aes_dd);
 
 	atmel_aes_dma_cleanup(aes_dd);
 	atmel_aes_buff_cleanup(aes_dd);
diff --git a/drivers/crypto/atmel-sha.c b/drivers/crypto/atmel-sha.c
index d7f5c1b..1bd1ea5 100644
--- a/drivers/crypto/atmel-sha.c
+++ b/drivers/crypto/atmel-sha.c
@@ -16,6 +16,7 @@
 #include <linux/slab.h>
 #include <linux/err.h>
 #include <linux/clk.h>
+#include <linux/completion.h>
 #include <linux/io.h>
 #include <linux/hw_random.h>
 #include <linux/platform_device.h>
@@ -153,6 +154,10 @@ struct atmel_sha_dev {
 	struct scatterlist	tmp;
 
 	u32	hw_version;
+	struct completion	quiesce_done;
+	unsigned int		active;
+	bool			stopping;
+	bool			clk_enabled;
 };
 
 struct atmel_sha_drv {
@@ -280,21 +285,67 @@ static inline void atmel_sha_write(struct atmel_sha_dev *dd,
 	writel_relaxed(value, dd->io_base + offset);
 }
 
+static bool atmel_sha_is_quiesced(struct atmel_sha_dev *dd)
+{
+	lockdep_assert_held(&dd->lock);
+
+	return dd->stopping && !dd->active &&
+	       !(dd->flags & SHA_FLAGS_BUSY) &&
+	       !crypto_queue_len(&dd->queue);
+}
+
+static void atmel_sha_put_active(struct atmel_sha_dev *dd)
+{
+	unsigned long flags;
+	bool done;
+
+	spin_lock_irqsave(&dd->lock, flags);
+	dd->active--;
+	done = atmel_sha_is_quiesced(dd);
+	spin_unlock_irqrestore(&dd->lock, flags);
+
+	if (done)
+		complete(&dd->quiesce_done);
+}
+
+static void atmel_sha_clk_disable(struct atmel_sha_dev *dd)
+{
+	if (dd->clk_enabled) {
+		dd->clk_enabled = false;
+		clk_disable(dd->iclk);
+	}
+}
+
+static void atmel_sha_update_dma_stop(struct atmel_sha_dev *dd);
+
 static inline int atmel_sha_complete(struct atmel_sha_dev *dd, int err)
 {
 	struct ahash_request *req = dd->req;
+	bool do_complete = (dd->is_async || dd->force_complete) &&
+			   req->base.complete;
+	bool done = false;
+	unsigned long flags;
+
+	atmel_sha_clk_disable(dd);
 
+	spin_lock_irqsave(&dd->lock, flags);
 	dd->flags &= ~(SHA_FLAGS_BUSY | SHA_FLAGS_FINAL | SHA_FLAGS_CPU |
 		       SHA_FLAGS_DMA_READY | SHA_FLAGS_OUTPUT_READY |
 		       SHA_FLAGS_DUMP_REG);
+	if (crypto_queue_len(&dd->queue))
+		tasklet_schedule(&dd->queue_task);
+	if (do_complete)
+		dd->active++;
+	else
+		done = atmel_sha_is_quiesced(dd);
+	spin_unlock_irqrestore(&dd->lock, flags);
 
-	clk_disable(dd->iclk);
-
-	if ((dd->is_async || dd->force_complete) && req->base.complete)
+	if (do_complete) {
 		ahash_request_complete(req, err);
-
-	/* handle new request */
-	tasklet_schedule(&dd->queue_task);
+		atmel_sha_put_active(dd);
+	} else if (done) {
+		complete(&dd->quiesce_done);
+	}
 
 	return err;
 }
@@ -627,6 +678,7 @@ static void atmel_sha_dma_callback(void *data)
 
 	/* dma_lch_in - completed - wait DATRDY */
 	atmel_sha_write(dd, SHA_IER, SHA_INT_DATARDY);
+	atmel_sha_put_active(dd);
 }
 
 static int atmel_sha_xmit_dma(struct atmel_sha_dev *dd, dma_addr_t dma_addr1,
@@ -635,6 +687,9 @@ static int atmel_sha_xmit_dma(struct atmel_sha_dev *dd, dma_addr_t dma_addr1,
 	struct atmel_sha_reqctx *ctx = ahash_request_ctx(dd->req);
 	struct dma_async_tx_descriptor	*in_desc;
 	struct scatterlist sg[2];
+	dma_cookie_t cookie;
+	unsigned long flags;
+	int err;
 
 	dev_dbg(dd->dev, "xmit_dma: digcnt: 0x%llx 0x%llx, length: %zd, final: %d\n",
 		ctx->digcnt[1], ctx->digcnt[0], length1, final);
@@ -677,7 +732,18 @@ static int atmel_sha_xmit_dma(struct atmel_sha_dev *dd, dma_addr_t dma_addr1,
 	dd->flags |=  SHA_FLAGS_DMA_ACTIVE;
 
 	/* Start DMA transfer */
-	dmaengine_submit(in_desc);
+	spin_lock_irqsave(&dd->lock, flags);
+	dd->active++;
+	spin_unlock_irqrestore(&dd->lock, flags);
+
+	cookie = dmaengine_submit(in_desc);
+	err = dma_submit_error(cookie);
+	if (err) {
+		atmel_sha_put_active(dd);
+		dd->flags &= ~SHA_FLAGS_DMA_ACTIVE;
+		atmel_sha_update_dma_stop(dd);
+		return atmel_sha_complete(dd, err);
+	}
 	dma_async_issue_pending(dd->dma_lch_in.chan);
 
 	return -EINPROGRESS;
@@ -1014,6 +1080,7 @@ static int atmel_sha_hw_init(struct atmel_sha_dev *dd)
 	if (err)
 		return err;
 
+	dd->clk_enabled = true;
 	if (!(SHA_FLAGS_INIT & dd->flags)) {
 		atmel_sha_write(dd, SHA_CR, SHA_CR_SWRST);
 		dd->flags |= SHA_FLAGS_INIT;
@@ -1040,13 +1107,14 @@ static int atmel_sha_hw_version_init(struct atmel_sha_dev *dd)
 	dev_info(dd->dev,
 			"version: 0x%x\n", dd->hw_version);
 
-	clk_disable(dd->iclk);
+	atmel_sha_clk_disable(dd);
 
 	return 0;
 }
 
-static int atmel_sha_handle_queue(struct atmel_sha_dev *dd,
-				  struct ahash_request *req)
+static int __atmel_sha_handle_queue(struct atmel_sha_dev *dd,
+				    struct ahash_request *req,
+				    bool *rejected)
 {
 	struct crypto_async_request *async_req, *backlog;
 	struct atmel_sha_ctx *ctx;
@@ -1055,8 +1123,17 @@ static int atmel_sha_handle_queue(struct atmel_sha_dev *dd,
 	int err = 0, ret = 0;
 
 	spin_lock_irqsave(&dd->lock, flags);
-	if (req)
+	if (req) {
+		if (dd->stopping) {
+			spin_unlock_irqrestore(&dd->lock, flags);
+			if (rejected)
+				*rejected = true;
+			return -ESHUTDOWN;
+		}
 		ret = ahash_enqueue_request(&dd->queue, req);
+		if (ret == -ENOSPC && rejected)
+			*rejected = true;
+	}
 
 	if (SHA_FLAGS_BUSY & dd->flags) {
 		spin_unlock_irqrestore(&dd->lock, flags);
@@ -1065,8 +1142,10 @@ static int atmel_sha_handle_queue(struct atmel_sha_dev *dd,
 
 	backlog = crypto_get_backlog(&dd->queue);
 	async_req = crypto_dequeue_request(&dd->queue);
-	if (async_req)
+	if (async_req) {
 		dd->flags |= SHA_FLAGS_BUSY;
+		dd->active++;
+	}
 
 	spin_unlock_irqrestore(&dd->lock, flags);
 
@@ -1085,9 +1164,17 @@ static int atmel_sha_handle_queue(struct atmel_sha_dev *dd,
 
 	/* WARNING: ctx->start() MAY change dd->is_async. */
 	err = ctx->start(dd);
+	atmel_sha_put_active(dd);
+
 	return (start_async) ? ret : err;
 }
 
+static int atmel_sha_handle_queue(struct atmel_sha_dev *dd,
+				  struct ahash_request *req)
+{
+	return __atmel_sha_handle_queue(dd, req, NULL);
+}
+
 static int atmel_sha_done(struct atmel_sha_dev *dd);
 
 static int atmel_sha_start(struct atmel_sha_dev *dd)
@@ -1376,6 +1463,38 @@ static irqreturn_t atmel_sha_irq(int irq, void *dev_id)
 	return IRQ_NONE;
 }
 
+static void atmel_sha_quiesce(struct atmel_sha_dev *sha_dd)
+{
+	unsigned long flags;
+	bool idle;
+	int clk_err;
+
+	spin_lock_irqsave(&sha_dd->lock, flags);
+	sha_dd->stopping = true;
+	idle = atmel_sha_is_quiesced(sha_dd);
+	spin_unlock_irqrestore(&sha_dd->lock, flags);
+
+	if (!idle)
+		wait_for_completion(&sha_dd->quiesce_done);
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
+	tasklet_kill(&sha_dd->done_task);
+	tasklet_kill(&sha_dd->queue_task);
+}
+
 
 /* DMA transfer functions */
 
@@ -1430,6 +1549,7 @@ static void atmel_sha_dma_callback2(void *data)
 
 	dd->is_async = true;
 	(void)atmel_sha_wait_for_data_ready(dd, dd->resume);
+	atmel_sha_put_active(dd);
 }
 
 static int atmel_sha_dma_start(struct atmel_sha_dev *dd,
@@ -1442,6 +1562,7 @@ static int atmel_sha_dma_start(struct atmel_sha_dev *dd,
 	struct dma_chan *chan = dma->chan;
 	struct dma_async_tx_descriptor *desc;
 	dma_cookie_t cookie;
+	unsigned long flags;
 	unsigned int sg_len;
 	int err;
 
@@ -1472,10 +1593,17 @@ static int atmel_sha_dma_start(struct atmel_sha_dev *dd,
 	}
 
 	dmaengine_desc_set_callback(desc, atmel_sha_dma_callback2, NULL, dd);
+
+	spin_lock_irqsave(&dd->lock, flags);
+	dd->active++;
+	spin_unlock_irqrestore(&dd->lock, flags);
+
 	cookie = dmaengine_submit(desc);
 	err = dma_submit_error(cookie);
-	if (err)
+	if (err) {
+		atmel_sha_put_active(dd);
 		goto unmap_sg;
+	}
 
 	dma_async_issue_pending(chan);
 
@@ -2139,7 +2267,18 @@ static int atmel_sha_authenc_start(struct atmel_sha_dev *dd)
 	dd->force_complete = true;
 
 	err = atmel_sha_hw_init(dd);
-	return authctx->cb(authctx->aes_dev, err, dd->is_async);
+	if (err) {
+		atmel_aes_authenc_fn_t cb = authctx->cb;
+		struct atmel_aes_dev *aes_dev = authctx->aes_dev;
+		bool is_async = dd->is_async;
+
+		dd->is_async = false;
+		dd->force_complete = false;
+		(void)atmel_sha_complete(dd, err);
+		return cb(aes_dev, err, is_async);
+	}
+
+	return authctx->cb(authctx->aes_dev, 0, dd->is_async);
 }
 
 bool atmel_sha_authenc_is_ready(void)
@@ -2244,6 +2383,8 @@ int atmel_sha_authenc_schedule(struct ahash_request *req,
 	struct crypto_ahash *tfm = auth->tfm;
 	struct atmel_sha_ctx *tctx = crypto_ahash_ctx(tfm);
 	struct atmel_sha_dev *dd;
+	bool rejected = false;
+	int err;
 
 	/* Reset request context (MUST be done first). */
 	memset(authctx, 0, sizeof(*authctx));
@@ -2261,7 +2402,11 @@ int atmel_sha_authenc_schedule(struct ahash_request *req,
 	ahash_request_set_tfm(req, tfm);
 	ahash_request_set_callback(req, 0, atmel_sha_authenc_complete, req);
 
-	return atmel_sha_handle_queue(dd, req);
+	err = __atmel_sha_handle_queue(dd, req, &rejected);
+	if (rejected)
+		return cb(aes_dev, err, false);
+
+	return err;
 }
 EXPORT_SYMBOL_GPL(atmel_sha_authenc_schedule);
 
@@ -2595,6 +2740,7 @@ static int atmel_sha_probe(struct platform_device *pdev)
 
 	INIT_LIST_HEAD(&sha_dd->list);
 	spin_lock_init(&sha_dd->lock);
+	init_completion(&sha_dd->quiesce_done);
 
 	tasklet_init(&sha_dd->done_task, atmel_sha_done_task,
 					(unsigned long)sha_dd);
@@ -2617,11 +2763,6 @@ static int atmel_sha_probe(struct platform_device *pdev)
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
@@ -2645,6 +2786,11 @@ static int atmel_sha_probe(struct platform_device *pdev)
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
@@ -2663,11 +2809,13 @@ err_algs:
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
@@ -2681,9 +2829,7 @@ static void atmel_sha_remove(struct platform_device *pdev)
 	spin_unlock(&atmel_sha.lock);
 
 	atmel_sha_unregister_algs(sha_dd);
-
-	tasklet_kill(&sha_dd->queue_task);
-	tasklet_kill(&sha_dd->done_task);
+	atmel_sha_quiesce(sha_dd);
 
 	if (sha_dd->caps.has_dma)
 		atmel_sha_dma_cleanup(sha_dd);
diff --git a/drivers/crypto/atmel-tdes.c b/drivers/crypto/atmel-tdes.c
index 562bff7..f8aec6e 100644
--- a/drivers/crypto/atmel-tdes.c
+++ b/drivers/crypto/atmel-tdes.c
@@ -16,6 +16,7 @@
 #include <linux/slab.h>
 #include <linux/err.h>
 #include <linux/clk.h>
+#include <linux/completion.h>
 #include <linux/io.h>
 #include <linux/hw_random.h>
 #include <linux/platform_device.h>
@@ -124,6 +125,10 @@ struct atmel_tdes_dev {
 	struct atmel_tdes_caps	caps;
 
 	u32	hw_version;
+	struct completion	quiesce_done;
+	unsigned int		active;
+	bool			stopping;
+	bool			clk_enabled;
 };
 
 struct atmel_tdes_drv {
@@ -197,6 +202,37 @@ static struct atmel_tdes_dev *atmel_tdes_dev_alloc(void)
 	return tdes_dd;
 }
 
+static bool atmel_tdes_is_quiesced(struct atmel_tdes_dev *dd)
+{
+	lockdep_assert_held(&dd->lock);
+
+	return dd->stopping && !dd->active &&
+	       !(dd->flags & TDES_FLAGS_BUSY) &&
+	       !crypto_queue_len(&dd->queue);
+}
+
+static void atmel_tdes_put_active(struct atmel_tdes_dev *dd)
+{
+	unsigned long flags;
+	bool done;
+
+	spin_lock_irqsave(&dd->lock, flags);
+	dd->active--;
+	done = atmel_tdes_is_quiesced(dd);
+	spin_unlock_irqrestore(&dd->lock, flags);
+
+	if (done)
+		complete(&dd->quiesce_done);
+}
+
+static void atmel_tdes_clk_disable(struct atmel_tdes_dev *dd)
+{
+	if (dd->clk_enabled) {
+		dd->clk_enabled = false;
+		clk_disable_unprepare(dd->iclk);
+	}
+}
+
 static int atmel_tdes_hw_init(struct atmel_tdes_dev *dd)
 {
 	int err;
@@ -205,6 +241,7 @@ static int atmel_tdes_hw_init(struct atmel_tdes_dev *dd)
 	if (err)
 		return err;
 
+	dd->clk_enabled = true;
 	if (!(dd->flags & TDES_FLAGS_INIT)) {
 		atmel_tdes_write(dd, TDES_CR, TDES_CR_SWRST);
 		dd->flags |= TDES_FLAGS_INIT;
@@ -231,7 +268,7 @@ static int atmel_tdes_hw_version_init(struct atmel_tdes_dev *dd)
 	dev_info(dd->dev,
 			"version: 0x%x\n", dd->hw_version);
 
-	clk_disable_unprepare(dd->iclk);
+	atmel_tdes_clk_disable(dd);
 
 	return 0;
 }
@@ -242,6 +279,7 @@ static void atmel_tdes_dma_callback(void *data)
 
 	/* dma_lch_out - completed */
 	tasklet_schedule(&dd->done_task);
+	atmel_tdes_put_active(dd);
 }
 
 static int atmel_tdes_write_ctrl(struct atmel_tdes_dev *dd)
@@ -374,6 +412,9 @@ static int atmel_tdes_crypt_dma(struct atmel_tdes_dev *dd,
 {
 	struct scatterlist sg_in, sg_out;
 	struct dma_async_tx_descriptor *in_desc, *out_desc;
+	dma_cookie_t cookie;
+	unsigned long flags;
+	int err;
 
 	dd->dma_lch_in.dma_conf.dst_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
 	dd->dma_lch_out.dma_conf.src_addr_width = DMA_SLAVE_BUSWIDTH_4_BYTES;
@@ -403,10 +444,25 @@ static int atmel_tdes_crypt_dma(struct atmel_tdes_dev *dd,
 
 	dmaengine_desc_set_callback(out_desc, atmel_tdes_dma_callback, NULL, dd);
 
-	dmaengine_submit(out_desc);
+	spin_lock_irqsave(&dd->lock, flags);
+	dd->active++;
+	spin_unlock_irqrestore(&dd->lock, flags);
+
+	cookie = dmaengine_submit(out_desc);
+	err = dma_submit_error(cookie);
+	if (err) {
+		atmel_tdes_put_active(dd);
+		return err;
+	}
 	dma_async_issue_pending(dd->dma_lch_out.chan);
 
-	dmaengine_submit(in_desc);
+	cookie = dmaengine_submit(in_desc);
+	err = dma_submit_error(cookie);
+	if (err) {
+		dmaengine_terminate_async(dd->dma_lch_out.chan);
+		atmel_tdes_put_active(dd);
+		return err;
+	}
 	dma_async_issue_pending(dd->dma_lch_in.chan);
 
 	return 0;
@@ -499,22 +555,27 @@ atmel_tdes_set_iv_as_last_ciphertext_block(struct atmel_tdes_dev *dd)
 
 }
 
-static void atmel_tdes_finish_req(struct atmel_tdes_dev *dd, int err)
+static void atmel_tdes_finish_req(struct atmel_tdes_dev *dd, int err,
+				  bool sched_queue)
 {
 	struct skcipher_request *req = dd->req;
 	struct atmel_tdes_reqctx *rctx = skcipher_request_ctx(req);
 	unsigned long flags;
 
-	clk_disable_unprepare(dd->iclk);
+	atmel_tdes_clk_disable(dd);
 
 	if (!err && (rctx->mode & TDES_FLAGS_OPMODE_MASK) != TDES_FLAGS_ECB)
 		atmel_tdes_set_iv_as_last_ciphertext_block(dd);
 
 	spin_lock_irqsave(&dd->lock, flags);
 	dd->flags &= ~TDES_FLAGS_BUSY;
+	if (sched_queue && crypto_queue_len(&dd->queue))
+		tasklet_schedule(&dd->queue_task);
+	dd->active++;
 	spin_unlock_irqrestore(&dd->lock, flags);
 
 	skcipher_request_complete(req, err);
+	atmel_tdes_put_active(dd);
 }
 
 static int atmel_tdes_handle_queue(struct atmel_tdes_dev *dd,
@@ -527,16 +588,23 @@ static int atmel_tdes_handle_queue(struct atmel_tdes_dev *dd,
 	int err, ret = 0;
 
 	spin_lock_irqsave(&dd->lock, flags);
-	if (req)
+	if (req) {
+		if (dd->stopping) {
+			spin_unlock_irqrestore(&dd->lock, flags);
+			return -ESHUTDOWN;
+		}
 		ret = crypto_enqueue_request(&dd->queue, &req->base);
+	}
 	if (dd->flags & TDES_FLAGS_BUSY) {
 		spin_unlock_irqrestore(&dd->lock, flags);
 		return ret;
 	}
 	backlog = crypto_get_backlog(&dd->queue);
 	async_req = crypto_dequeue_request(&dd->queue);
-	if (async_req)
+	if (async_req) {
 		dd->flags |= TDES_FLAGS_BUSY;
+		dd->active++;
+	}
 	spin_unlock_irqrestore(&dd->lock, flags);
 
 	if (!async_req)
@@ -564,11 +632,11 @@ static int atmel_tdes_handle_queue(struct atmel_tdes_dev *dd,
 	err = atmel_tdes_write_ctrl(dd);
 	if (!err)
 		err = atmel_tdes_crypt_start(dd);
-	if (err) {
+	if (err)
 		/* des_task will not finish it, so do it here */
-		atmel_tdes_finish_req(dd, err);
-		tasklet_schedule(&dd->queue_task);
-	}
+		atmel_tdes_finish_req(dd, err, true);
+
+	atmel_tdes_put_active(dd);
 
 	return ret;
 }
@@ -836,7 +904,7 @@ static void atmel_tdes_done_task(unsigned long data)
 			return; /* DMA started. Not finishing. */
 	}
 
-	atmel_tdes_finish_req(dd, err);
+	atmel_tdes_finish_req(dd, err, false);
 	atmel_tdes_handle_queue(dd, NULL);
 }
 
@@ -858,6 +926,39 @@ static irqreturn_t atmel_tdes_irq(int irq, void *dev_id)
 	return IRQ_NONE;
 }
 
+static void atmel_tdes_quiesce(struct atmel_tdes_dev *tdes_dd)
+{
+	unsigned long flags;
+	bool idle;
+	int clk_err;
+
+	spin_lock_irqsave(&tdes_dd->lock, flags);
+	tdes_dd->stopping = true;
+	idle = atmel_tdes_is_quiesced(tdes_dd);
+	spin_unlock_irqrestore(&tdes_dd->lock, flags);
+
+	if (!idle)
+		wait_for_completion(&tdes_dd->quiesce_done);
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
+	tasklet_kill(&tdes_dd->done_task);
+	tasklet_kill(&tdes_dd->queue_task);
+}
+
 static int atmel_tdes_register_algs(struct atmel_tdes_dev *dd)
 {
 	int err, i;
@@ -917,6 +1018,7 @@ static int atmel_tdes_probe(struct platform_device *pdev)
 
 	INIT_LIST_HEAD(&tdes_dd->list);
 	spin_lock_init(&tdes_dd->lock);
+	init_completion(&tdes_dd->quiesce_done);
 
 	tasklet_init(&tdes_dd->done_task, atmel_tdes_done_task,
 					(unsigned long)tdes_dd);
@@ -939,11 +1041,6 @@ static int atmel_tdes_probe(struct platform_device *pdev)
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
@@ -972,6 +1069,11 @@ static int atmel_tdes_probe(struct platform_device *pdev)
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
@@ -988,6 +1090,8 @@ err_algs:
 	spin_lock(&atmel_tdes.lock);
 	list_del(&tdes_dd->list);
 	spin_unlock(&atmel_tdes.lock);
+	atmel_tdes_quiesce(tdes_dd);
+err_irq:
 	if (tdes_dd->caps.has_dma)
 		atmel_tdes_dma_cleanup(tdes_dd);
 err_buff_cleanup:
@@ -1008,9 +1112,7 @@ static void atmel_tdes_remove(struct platform_device *pdev)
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

