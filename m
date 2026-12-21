Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840570;
	b=Srv+XBHyqyBKqSiTDan8Gu4Krx9NdmUcYglGSWztpuF9KIginyT/MVXzudO0lg6I/EdE
	 dXrEe39TRP0MN0rzbTTAYNvMHrdt0EXLZQrUdL6okNfhwVdRfYxT/+qCm0U45cTLpjnhZ
	 Pwu6QiJt/hNMFMgCa8jr0BEHClbezxDGZ/wzU1emhPruwjgTkzeGPmK+2WuCGxDGpPYy3
	 hoK9iqOHSn7QOcQqHoAYR5aaAv6b+AoWtEDyiwepkNWItshbthWTLO3bURExy6C1XPV6T
	 CRustC+PZ29BY6ZJaM2N43X9guz+kKnrFBwcYYO6vVqkTgciHF8TfgbJNbfnsC3DurQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840570;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=cKSmZgXA+ZEVmFznPdTLBycPWJg0fK3Fl5ZV8ukLYgU=;
	b=JqHIDqiXwNEEhCaZsajtK4aO50ipmWVrm+y8WoJatn//sOLITJ5B5tw1QuvX8PTZAZr6
	 IzDRiiGWDfUxycBwT3ecVfCyksy9skn2SaERzTZXhDTNQbF8CHYByjisfFFNepugHgiMw
	 LNpF8C9v1MUPGoOkJiyZpnLbblketlZ3QMU6vnEvNqc8fhKgN0IZL5P20Pp3u7JMQQqRq
	 NvFE/JR8xqd2G4pzxID6B8uc7C+yzgmEoHdJeSi6Z9q2v8OqZo4UQc6A2uvBfQ6zbf1zL
	 x97D1140wfHuQX6ODRcnX7KuWQw+ugu21n03TWha7/3Cv69Yylzqekag34FEgV74WMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 781A8606A31A
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 08:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 781A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app2 (Coremail) with UTF8SMTP id IQEQrMDmrsi13ihrsRoNAA--.33934S2;
	Mon, 21 Dec 2026 16:09:25 +0800 (CST)
Received: from hust.edu.cn (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wBXQJq03ihrc+AVAA--.37062S2;
	Mon, 21 Dec 2026 16:09:24 +0800 (CST)
From: Lei Guo <M202572300@hust.edu.cn>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Lei Guo <M202572300@hust.edu.cn>
Subject: [PATCH v2] crypto: atmel-sha - snapshot async state before clearing SHA_FLAGS_BUSY
Date: Mon, 21 Dec 2026 16:09:24 +0800
Message-ID: <20261221080924.2229309-1-M202572300@hust.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:IQEQrMDmrsi13ihrsRoNAA--.33934S2
Authentication-Results: app2; spf=neutral smtp.mail=m202572300@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW3WrWxAr1xXF4UGF4rCryxuFg_yoWxuF4DpF
	WftFZIyrs5XF4vqrs7JF48ZFyfZ3ykAFy3Ar4ft3yfZr9xAr1ktrWFyryfXFWUZasayr9x
	KF4UJr4UuF18KFDanT9S1TB71UUUUb7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUH0b7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1q6r43M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj64x0Y40En7xvr7AKxV
	W8Jr0_Cr1UMcIj6x8ErcxFaVAv8VW8uFyUJr1UMcIj6xkF7I0En7xvr7AKxVW8Jr0_Cr1U
	McvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY1x0262kKe7AKxVWUtVW8Zw
	CY02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8uFyUJr1UMxC2
	0s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v26r126r1DMI8I3I0E5I8CrVAFwI0_Jr
	0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0E
	wIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJV
	W8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAI
	cVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IUYHnQ5UUUUU==
X-CM-SenderInfo: rpsqjkaxstiio6kx23oohg3hdfq/

atmel_sha_complete() clears SHA_FLAGS_BUSY and calls clk_disable()
without holding dd->lock, and only afterwards reads dd->is_async and
dd->force_complete to decide whether to invoke ahash_request_complete().

As soon as SHA_FLAGS_BUSY is cleared, another CPU running
atmel_sha_handle_queue() can acquire dd->lock, observe the device idle,
dequeue the next queued request, re-enable dd->iclk, and overwrite
dd->is_async = true (and reset dd->force_complete = false) before the
completing CPU reads them:

  CPU 0 (synchronous completion)       CPU 1 (queued request)
  ------------------------------       ----------------------
  atmel_sha_authenc_final_done()
    dd->force_complete = false;
    atmel_sha_complete(dd, 0)
      dd->flags &= ~(SHA_FLAGS_BUSY | ...);
      clk_disable(dd->iclk);
                                       atmel_sha_handle_queue()
                                         spin_lock_irqsave(&dd->lock)
                                         /* sees SHA_FLAGS_BUSY == 0 */
                                         crypto_dequeue_request()
                                         dd->flags |= SHA_FLAGS_BUSY
                                         spin_unlock_irqrestore(&dd->lock)
                                         dd->is_async = true;
      if (dd->is_async || ...)         /* now unexpectedly true */
        ahash_request_complete()
          -> atmel_sha_authenc_complete()
          -> atmel_aes_authenc_final() /* frees req, disables AES clk */
    cb(aes_dev, 0, false)
      -> atmel_aes_authenc_final()     /* second call on freed req */

On the synchronous path added by commit ccbd95b3efbc ("crypto: atmel -
handle authenc requests without plaintext"), this causes a double call
to atmel_aes_authenc_final(), leading to a slab-use-after-free, an
unbalanced clk_disable() warning, and a NULL pointer dereference in
esp6_input_done2():

  BUG: KASAN: slab-use-after-free in atmel_aes_authenc_final+0xa9a/0xd20
  Read of size 8 at addr ffff88810844c080 by task case_11190_poc/75
  CPU: 0 UID: 0 PID: 75 Comm: case_11190_poc Not tainted 7.4.0-rc5+ #1
  Call Trace:
   <IRQ>
   atmel_aes_authenc_final (drivers/crypto/atmel-aes.c:1877)
   ? atmel_sha_authenc_final_done (drivers/crypto/atmel-sha.c:2404)
   atmel_aes_authenc_transfer (drivers/crypto/atmel-aes.c:1830)
   atmel_sha_handle_queue (drivers/crypto/atmel-sha.c:1088)
   atmel_aes_handle_queue (drivers/crypto/atmel-aes.c:929)
   esp6_input (net/ipv6/esp6.c:976)

  Freed by task 75:
   esp6_input_done2 (net/ipv6/esp6.c:761)
   esp_input_done (net/ipv6/esp6.c:857)
   atmel_aes_authenc_final (drivers/crypto/atmel-aes.c:1898)
   atmel_sha_authenc_final_done (drivers/crypto/atmel-sha.c:2404)
   atmel_aes_authenc_transfer (drivers/crypto/atmel-aes.c:1830)
   atmel_sha_handle_queue (drivers/crypto/atmel-sha.c:1088)
   atmel_aes_handle_queue (drivers/crypto/atmel-aes.c:929)
   esp6_input (net/ipv6/esp6.c:976)

The same race also affects atmel_sha_authenc_abort(), which clears
dd->is_async and dd->force_complete to suppress the callback before
calling atmel_sha_complete(), and atmel_sha_authenc_complete(), which
reads authctx->base.dd->is_async inside ahash_request_complete().

Fix this by disabling dd->iclk and snapshotting dd->is_async and
dd->force_complete while SHA_FLAGS_BUSY is still set, storing the
per-request async state in ctx->flags via a new SHA_FLAGS_ASYNC flag
for atmel_sha_authenc_complete(), and then clearing SHA_FLAGS_BUSY and
the other per-request flags under dd->lock before invoking
ahash_request_complete() and scheduling queue_task.  No caller of
atmel_sha_complete() holds dd->lock, and releasing SHA_FLAGS_BUSY
before running the completion callback avoids stalling the SHA engine or
clobbering flags of a newly started request on re-entry.

Verified on 7.4.0-rc5+ with KASAN: the unpatched kernel reproduces the
use-after-free, clk warning, and esp6_input_done2() panic under
concurrent authenc and hmac(sha256) traffic; with this fix, extended
stress runs complete with zero errors and drivers/crypto/atmel-sha.o
builds cleanly with W=1.

Fixes: a29af939b24d ("crypto: atmel-sha - update request queue management to make it more generic")
Cc: stable@vger.kernel.org
Signed-off-by: Lei Guo <M202572300@hust.edu.cn>
---
v1: https://lore.kernel.org/linux-crypto/20261221072405.2210965-1-M202572300@hust.edu.cn/

Changes in v2:
- Snapshot dd->is_async and dd->force_complete (and store is_async in
  ctx->flags via SHA_FLAGS_ASYNC for atmel_sha_authenc_complete())
  before clearing SHA_FLAGS_BUSY under dd->lock, then invoke
  ahash_request_complete() after releasing SHA_FLAGS_BUSY.
  This addresses both Sashiko AI review findings (avoiding flag
  clobbering on re-entrant atmel_sha_complete() and avoiding holding
  SHA_FLAGS_BUSY across upper-layer completion callbacks).
- Dropped bounced address cyrille.pitchen@atmel.com from Cc.

 drivers/crypto/atmel-sha.c | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/drivers/crypto/atmel-sha.c b/drivers/crypto/atmel-sha.c
index d0216e3c5c76c..da2996463f521 100644
--- a/drivers/crypto/atmel-sha.c
+++ b/drivers/crypto/atmel-sha.c
@@ -60,6 +60,7 @@
 #define SHA_FLAGS_RESTORE	BIT(25)
 #define SHA_FLAGS_IDATAR0	BIT(26)
 #define SHA_FLAGS_WAIT_DATARDY	BIT(27)
+#define SHA_FLAGS_ASYNC		BIT(28)
 
 #define SHA_OP_INIT	0
 #define SHA_OP_UPDATE	1
@@ -283,14 +284,26 @@ static inline void atmel_sha_write(struct atmel_sha_dev *dd,
 static inline int atmel_sha_complete(struct atmel_sha_dev *dd, int err)
 {
 	struct ahash_request *req = dd->req;
+	struct atmel_sha_reqctx *ctx = ahash_request_ctx(req);
+	unsigned long flags;
+	bool is_async, force_complete;
+
+	clk_disable(dd->iclk);
+
+	is_async = dd->is_async;
+	force_complete = dd->force_complete;
+	if (is_async)
+		ctx->flags |= SHA_FLAGS_ASYNC;
+	else
+		ctx->flags &= ~SHA_FLAGS_ASYNC;
 
+	spin_lock_irqsave(&dd->lock, flags);
 	dd->flags &= ~(SHA_FLAGS_BUSY | SHA_FLAGS_FINAL | SHA_FLAGS_CPU |
 		       SHA_FLAGS_DMA_READY | SHA_FLAGS_OUTPUT_READY |
 		       SHA_FLAGS_DUMP_REG);
+	spin_unlock_irqrestore(&dd->lock, flags);
 
-	clk_disable(dd->iclk);
-
-	if ((dd->is_async || dd->force_complete) && req->base.complete)
+	if ((is_async || force_complete) && req->base.complete)
 		ahash_request_complete(req, err);
 
 	/* handle new request */
@@ -2123,9 +2136,10 @@ struct atmel_sha_authenc_reqctx {
 static void atmel_sha_authenc_complete(void *data, int err)
 {
 	struct ahash_request *req = data;
-	struct atmel_sha_authenc_reqctx *authctx  = ahash_request_ctx(req);
+	struct atmel_sha_authenc_reqctx *authctx = ahash_request_ctx(req);
+	bool is_async = authctx->base.flags & SHA_FLAGS_ASYNC;
 
-	authctx->cb(authctx->aes_dev, err, authctx->base.dd->is_async);
+	authctx->cb(authctx->aes_dev, err, is_async);
 }
 
 static int atmel_sha_authenc_start(struct atmel_sha_dev *dd)

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.43.0

